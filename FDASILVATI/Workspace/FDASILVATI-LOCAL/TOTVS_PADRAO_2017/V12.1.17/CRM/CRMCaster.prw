#INCLUDE "PROTHEUS.CH"
#INCLUDE "CRMCASTER.CH"

#DEFINE GROUP		1
#DEFINE LEVEL		2

#DEFINE MEMBER_TYPE	1
#DEFINE MEMBER		2
#DEFINE ACCOUNT		3
#DEFINE LIMIT		4
#DEFINE AVAILABLE	5

#DEFINE INFO_ID		1
#DEFINE INFO_TYPE	2
#DEFINE INFO_MEMBER	3
#DEFINE INFO_QUEUE	4

#DEFINE UNIT		"1"
#DEFINE CRM			"2"
#DEFINE TEAM		"3"

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMCaster
Classe responsável efetuar a distribuição da conta, gerar os logs do 
processo, atualizar contadores e informações sobre membros que estão recebendo contas. 

@example	
	oCaster:SetTerritory( oTerritory ) 
	
	aMember		:= oCaster:GetMember() 
	
	cUser		:= oCaster:GetInfo( 1, aMember ) 	
	cType 		:= oCaster:GetInfo( 2, aMember ) 
	cMember		:= oCaster:GetInfo( 3, aMember ) 
	aQueue		:= oCaster:GetInfo( 4, aMember )
	
	cQueue 		:= aQueue[1] 
	cSequence 	:= aQueue[2] 

	oCaster:Rate( aMember )
			
@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Class CRMCaster
	Data oMapKey
	Data oTerritory
	Data aMatch	
	Data aCandidate	
	Data aMember 	
	Data aError
	Data cQueue 
	Data cSequence
				
	Method New() CONSTRUCTOR
	Method SetTerritory( oTerritory )
	Method LoadQueue()
	Method LoadCandidate( cQueue )
	Method GetCaster() 
	Method GetQueue() 	
	Method GetMatch() 
	Method GetCandidate()
	Method GetMember() 
	Method GetSequence()
	Method GetInfo( nInfo, aMember ) 
	Method ManageSequence( cQueue )
	Method Rate( cMember )
	Method SetError( cID, cMessage )
	Method GetError()
	Method GetLog()
	Method Destroy()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} new
Método construtor da classe. 

@return Self, objeto, Instância da classe CRMCaster. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method New() Class CRMCaster
	Self:oTerritory	:= Nil 
	Self:aMatch		:= {}
	Self:aCandidate	:= {}	
	Self:aMember	:= {}
	Self:aError		:= {}
	Self:cQueue		:= ""
	Self:cSequence	:= ""
	Self:oMapKey 	:= THashMap():New()
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTerritory
Define o território vinculado ao rodízio. 

@param oTerritory, objeto, Objeto da classe CRMTerritory. 
@return oTerritory, objeto, Objeto da classe CRMTerritory. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method SetTerritory( oTerritory ) Class CRMCaster
	Self:oTerritory	:= oTerritory
Return Self:oTerritory

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCaster
Retorna o código do rodízio. 
 
@return cCaster, caracter, Código do rodízio.  

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method GetCaster() Class CRMCaster
Return Self:oTerritory:GetInfo( 1 )

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadQueue
Retorna a fila que atenda as regras do rodízio. 

@return cQueue, caracter, Identificador da fila. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method LoadQueue() Class CRMCaster
	Local aPool		:= {}
	Local aGroup	:= {}
	Local aKey		:= {}
	Local cGroup 	:= ""
	Local cLevel	:= ""
	Local cQueue	:= ""
	Local lFound	:= .T. 

	//-------------------------------------------------------------------
	// Localiza as filas do rodízio.  
	//-------------------------------------------------------------------
	AZ6->( DBSetOrder( 1 ) ) 

	If ( AZ6->( DBSeek( xFilial("AZ6") + Self:GetCaster() ) ) )	
		While ( AZ6->( ! Eof() ) .And. AZ6->AZ6_CODROD == Self:GetCaster() )
			Self:aMatch := {}
			
			//-------------------------------------------------------------------
			// Verifica se a fila está bloqueada.  
			//-------------------------------------------------------------------
			If ! ( AZ6->AZ6_MSBLQL == "1" )	
				//-------------------------------------------------------------------
				// Verifica se existe regra associada a fila.  
				//-------------------------------------------------------------------
				If ! ( Empty( AZ6->AZ6_CODRGR ) )
					//-------------------------------------------------------------------
					// Localiza a regra.
					//-------------------------------------------------------------------
					AZ8->( DBSetOrder( 1 ) ) 
				
					If ( AZ8->( DBSeek( xFilial("AZ8") + AZ6->AZ6_CODRGR ) ) )	
						//-------------------------------------------------------------------
						// Localiza os agrupadores da regra.
						//-------------------------------------------------------------------
						AZ9->( DBSetOrder( 1 ) ) 
					
						If ( AZ9->( DBSeek( xFilial("AZ9") + AZ8->AZ8_CODCON ) ) )	
							While ( AZ9->( ! Eof() ) .And. AZ9->AZ9_CODCON == AZ8->AZ8_CODCON )
								//-------------------------------------------------------------------
								// Avalia o agrupador.  
								//-------------------------------------------------------------------
								aPool 	:= CRMA580E( { AZ9->AZ9_CODAGR } )
								aKey	:= CRMA580Key( aPool, Self:oTerritory:GetEntity(), Self:oTerritory:GetProcess() )
								aGroup 	:= CRMA580Group( aPool, aKey,,, Self:oMapKey ) 
						
								If ! ( Empty( aGroup ) ) 
									//-------------------------------------------------------------------
									// Verifica se o nível encontrado é o nível procurado.  
									//-------------------------------------------------------------------
									lFound := ( aGroup[GROUP] == AZ9->AZ9_CODAGR .And. aGroup[LEVEL] == AZ9->AZ9_CODNIV )
									
									If ! ( lFound )
										//-------------------------------------------------------------------
										// Verifica se o nível na regra é filho do nível avaliado.  
										//-------------------------------------------------------------------
										lFound := CRMA580IsChild( AZ9->AZ9_CODAGR, AZ9->AZ9_CODNIV, aGroup[LEVEL] )
									EndIf 
									
									//-------------------------------------------------------------------
									// Adiciona os agrupadores avaliados.  
									//-------------------------------------------------------------------
									aAdd( Self:aMatch, aGroup )
								EndIf 

								//-------------------------------------------------------------------
								// Finaliza a verificação quando um nível falha.  
								//-------------------------------------------------------------------	
								If !( lFound )
									//-------------------------------------------------------------------
									// Identifica erros no processo.  	
									//-------------------------------------------------------------------						
									If ( Empty( aGroup ) )
										Self:SetError( "MATCH", STR0005 + AZ9->AZ9_CODAGR + STR0020 ) //"Agrupador "###" não encontrado."			
									Else		
										Self:SetError( "MATCH", STR0021 + cBIStr( aKey, .T. ) + STR0022 + aPool[1][GROUP] ) //"Nenhum nível encontrado para a chave "###" no agrupador "			
									EndIf 
									
									//-------------------------------------------------------------------
									// Finaliza a verificação.
									//-------------------------------------------------------------------									
									Exit
								EndIf 

								AZ9->( DBSkip() )
							EndDo							
						EndIf 	
					EndIf 			
				EndIf 

				If ( lFound )
					//-------------------------------------------------------------------
					// Retorna a fila encontrada.  
					//-------------------------------------------------------------------
					Self:cQueue 	:= AZ6->AZ6_CODFLA
					Self:cSequence	:= Self:ManageSequence( Self:cQueue  )
					
					//-------------------------------------------------------------------
					// Finaliza a verificação.
					//-------------------------------------------------------------------
					Exit 
				EndIf 
			EndIf 
		
			AZ6->( DBSkip() )
		EndDo
	EndIf 
	
	//-------------------------------------------------------------------
	// Identifica erros no processo.  
	//-------------------------------------------------------------------	
	If ( Empty( Self:cQueue ) ) 
		Self:SetError( "QUEUE", STR0023 + Self:GetCaster() ) //"Nenhuma fila encontada para o rodízio "
	EndIf	
Return Self:cQueue

//-------------------------------------------------------------------
/*/{Protheus.doc} GetQueue
Retorna a fila que atenda as regras do rodízio. 

@return cQueue, caracter, Identificador da fila. 

@author  Valdiney V GOMES 
@version P12
@since   25/06/2015 
/*/
//-------------------------------------------------------------------
Method GetQueue() Class CRMCaster
Return Self:cQueue

//-------------------------------------------------------------------
/*/{Protheus.doc} ManageSequence
Verifica fila do rodízio. Quando uma fila está cheia inicia uma nova 
sequência e reinicia os contadores da fila atual. 

@param cQueue, caracter, fila do rodízio. 
@return cSequence, caracter, Sequência da fila. 

@author  Valdiney V GOMES 
@version P12
@since   30/06/2015 
/*/
//-------------------------------------------------------------------
Method ManageSequence( cQueue ) Class CRMCaster
	Local lFull			:= .T. 
	Local lAvailable	:= .F. 
	
	Default cQueue 		:= ""

	//-------------------------------------------------------------------
	// Localiza a fila do rodízio.  
	//-------------------------------------------------------------------
	AZ6->( DBSetOrder( 1 ) ) 
		
	If ( AZ6->( DBSeek( xFilial("AZ6") + Self:GetCaster() + cQueue ) ) )
		//-------------------------------------------------------------------
		// Recupera a sequência da fila.   
		//-------------------------------------------------------------------
		Self:cSequence := AZ6->AZ6_SEQFLA
		
		//-------------------------------------------------------------------
		// Localiza os membros da fila.   
		//-------------------------------------------------------------------
		AZ7->( DBSetOrder( 1 ) ) 
	
		If ( AZ7->( DBSeek( xFilial("AZ7") + AZ6->AZ6_CODROD + AZ6->AZ6_CODFLA ) ) )	
			While ( AZ7->( ! Eof() ) .And. AZ7->AZ7_CODROD == AZ6->AZ6_CODROD .And. AZ7->AZ7_CODFLA == AZ6->AZ6_CODFLA )
				//-------------------------------------------------------------------
				// Localiza os membros do território.   
				//-------------------------------------------------------------------
				A09->( DBSetOrder( 1 ) ) 		
				
				If ( A09->( DBSeek( xFilial("A09") + AZ7->AZ7_CODROD + AZ7->AZ7_TPMEM + AZ7->AZ7_CODMEM ) ) )	
					//-------------------------------------------------------------------
					// Verifica se o membro do território está bloqueado.  
					//-------------------------------------------------------------------
					lAvailable :=  ! ( A09->A09_MSBLQL == "1" ) 
					
					//-------------------------------------------------------------------
					// Verifica se o membro do território está expirado.  
					//-------------------------------------------------------------------
					If ( lAvailable )
						lAvailable := ( A09->A09_DTINIC <= dDatabase ) .And. ( A09->A09_DTFIM >= dDatabase .Or. Empty( A09->A09_DTFIM ) )
					EndIf

					//-------------------------------------------------------------------
					// Verifica se a fila pode receber novas contas.    
					//-------------------------------------------------------------------
					If ( lAvailable )
						If ( AZ7->AZ7_CTCNT < AZ7->AZ7_PESOM  ) 
							lFull := .F. 
							Exit
						EndIf 
					EndIf 
				EndIf 			
	
				AZ7->( DBSkip() )
			EndDo 
		EndIf 

		If ( lFull )
			//-------------------------------------------------------------------
			// Define uma nova sequência para a fila.  
			//-------------------------------------------------------------------	
			Self:cSequence := Soma1( Self:cSequence )
			
			BEGIN TRANSACTION
				//-------------------------------------------------------------------
				// Inicia a nova sequência para a fila.  
				//-------------------------------------------------------------------	
				AZ6->( RecLock( "AZ6", .F. ) )
				AZ6->AZ6_SEQFLA	:= Self:cSequence
				AZ6->( MsUnlock() )
				
				//-------------------------------------------------------------------
				// Localiza os membros da fila.  
				//-------------------------------------------------------------------
				AZ7->( DBSetOrder( 1 ) ) 
			
				If ( AZ7->( DBSeek( xFilial("AZ7") + AZ6->AZ6_CODROD + AZ6->AZ6_CODFLA ) ) )	
					While ( AZ7->( ! Eof() ) .And. AZ7->AZ7_CODROD == AZ6->AZ6_CODROD .And. AZ7->AZ7_CODFLA == AZ6->AZ6_CODFLA )
						//-------------------------------------------------------------------
						// Reinicia o contador dos membros da fila.  
						//-------------------------------------------------------------------		
						AZ7->( RecLock( "AZ7", .F. ) )
						AZ7->AZ7_CTCNT	:= 0
						AZ7->( MsUnlock() )	
			
						AZ7->( DBSkip() )
					EndDo 
				EndIf 
			END TRANSACTION 
		EndIf 
	EndIf 	
Return Self:cSequence 

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSequence
Retorna a sequência da fila do rodízio. 

@return cSequence, caracter, Retorna a sequência da fila. 

@author  Valdiney V GOMES 
@version P12
@since   30/06/2015 
/*/
//-------------------------------------------------------------------
Method GetSequence() Class CRMCaster
Return Self:cSequence

//-------------------------------------------------------------------
/*/{Protheus.doc} GetMatch
Retorna todos os agrupadores que foram avaliador na fila. 

@return aMatch, array, Lista de agrupadores que foram avaliador na fila. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method GetMatch() Class CRMCaster
Return Self:aMatch

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadCandidate
Retorna todos os membros disponíveis para receber contas. 

@param cQueue, caracter, Fila do rodízio. 
@return aCandidate, array, Lista de membros no formato {{TIPO, CODIGO, DISPONÍVEL?}}. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method LoadCandidate( cQueue ) Class CRMCaster
	Local lAvailable	:= .F. 
	
	Default cQueue 		:= {}

	Self:aCandidate 	:= {}

	//-------------------------------------------------------------------
	// Localiza os membros da fila.   
	//-------------------------------------------------------------------
	AZ7->( DBSetOrder( 1 ) ) 

	If ( AZ7->( DBSeek( xFilial("AZ7") + Self:GetCaster() + cQueue ) ) )	
		While ( AZ7->( ! Eof() ) .And. AZ7->AZ7_CODROD == Self:GetCaster() .And. AZ7->AZ7_CODFLA == cQueue )
			//-------------------------------------------------------------------
			// Localiza os membros do território.   
			//-------------------------------------------------------------------
			A09->( DBSetOrder( 1 ) ) 		
			
			If ( A09->( DBSeek( xFilial("A09") + AZ7->AZ7_CODROD + AZ7->AZ7_TPMEM + AZ7->AZ7_CODMEM ) ) )	
				//-------------------------------------------------------------------
				// Verifica se o membro do território está bloqueado.  
				//-------------------------------------------------------------------
				lAvailable :=  ! ( A09->A09_MSBLQL == "1" ) 
				
				//-------------------------------------------------------------------
				// Verifica se o membro do território está expirado.  
				//-------------------------------------------------------------------
				If ! ( A09->A09_MSBLQL == "1" )
					lAvailable := ( A09->A09_DTINIC <= dDatabase ) .And. ( A09->A09_DTFIM >= dDatabase .Or. Empty( A09->A09_DTFIM ) )
				EndIf
				
				//-------------------------------------------------------------------
				// Lista todos os membros da fila.  
				//-------------------------------------------------------------------
				aAdd( Self:aCandidate, { AZ7->AZ7_TPMEM, AZ7->AZ7_CODMEM, AZ7->AZ7_CTCNT, AZ7->AZ7_PESOM, lAvailable } )	
			EndIf 
			
			AZ7->( DBSkip() )
		EndDo 
	EndIf 	
	
	//-------------------------------------------------------------------
	// Identifica erros no processo.  
	//-------------------------------------------------------------------		
	If ( Empty( Self:aCandidate ) ) 
		Self:SetError( "CANDIDATE", STR0024 + cQueue + STR0025 + Self:GetCaster()  ) //"Nenhum membro encontado na fila "###" do rodízio "
	EndIf		
Return Self:aCandidate

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCandidate
Retorna todos os membros candidatos à receber contas. 

@return aCandidate, array, Lista de membros candidatos. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method GetCandidate() Class CRMCaster
Return Self:aCandidate

//-------------------------------------------------------------------
/*/{Protheus.doc} GetMember
Retorna o membro para o qual a conta deve ser alocada. 

@return cMember, caracter, Membro que será alocado. 

@author  Valdiney V GOMES 
@version P12
@since   23/06/2015 
/*/
//-------------------------------------------------------------------
Method GetMember( ) Class CRMCaster
	Local aCandidate	:= {}
	Local aArea			:= GetArea()	
	Local cQueue		:= ""
	Local cType			:= ""
	Local cMember		:= ""
	Local cIndicated	:= ""	
	Local nCandidate	:= 0	
	Local nMember		:= 0

	Self:aMember 		:= {}

	//-------------------------------------------------------------------
	// Recupera a fila.   
	//-------------------------------------------------------------------				
	cQueue 		:= Self:LoadQueue()			
			
	//-------------------------------------------------------------------
	// Recupera os candidatos da fila.   
	//-------------------------------------------------------------------				
	aCandidate	:= Self:LoadCandidate( cQueue ) 

	//-------------------------------------------------------------------
	// Verifica se algum candidato foi encontado.   
	//-------------------------------------------------------------------
	If !( Empty( aCandidate ) )
		//-------------------------------------------------------------------
		// Localiza o rodízio.   
		//-------------------------------------------------------------------	
		AZ3->( DBSetOrder( 1 ) ) 
		
		If ( AZ3->( DBSeek( xFilial("AZ3") + Self:GetCaster() ) ) )	
			//-------------------------------------------------------------------
			// Verifica se o rodízio está bloqueado.  
			//-------------------------------------------------------------------
			If ! ( AZ3->AZ3_MSBLQL == "1" )	
				//-------------------------------------------------------------------
				// Recupera o membro indicado no território.  
				//-------------------------------------------------------------------		
				cType 		:= Self:oTerritory:GetInfo( 4 )
				cIndicated 	:= Self:oTerritory:GetInfo( 5 )
				
				//-------------------------------------------------------------------
				// Identifica se o membro indicado é um candidato.  
				//-------------------------------------------------------------------	
				If ( ! Empty( cType ) .And. ! Empty( cIndicated ) )
					nCandidate := aScan( aCandidate, {|x| x[MEMBER_TYPE] == cType .And. x[MEMBER] == cIndicated } ) 
				Else
					//-------------------------------------------------------------------
					// Localiza a fila do rodízio.  
					//-------------------------------------------------------------------
					AZ6->( DBSetOrder( 1 ) ) 
				
					If ( AZ6->( DBSeek( xFilial("AZ6") + AZ3->AZ3_CODROD + cQueue ) ) )	
						//-------------------------------------------------------------------
						// Identifica o último membro favorecido.  
						//-------------------------------------------------------------------		
						nMember	:= aScan( aCandidate, {|x| x[MEMBER_TYPE] + x[MEMBER] == AZ6->AZ6_ULTMEM } ) 
						
						//-------------------------------------------------------------------
						// Define o candidato que será avaliado.  
						//-------------------------------------------------------------------	
						nCandidate := nMember + 1
					EndIf	
				EndIf 

				//-------------------------------------------------------------------
				// Identifica o membro a ser favorecido.  
				//-------------------------------------------------------------------
				While ( .T. ) 
					If ( nCandidate > Len( aCandidate ) .Or. Empty( nCandidate ) ) 
						nCandidate := 1
					Else
						//-------------------------------------------------------------------
						// Verifica se o membro pode receber novas contas.  
						//-------------------------------------------------------------------
						If ( aCandidate[nCandidate][LIMIT] > aCandidate[nCandidate][ACCOUNT] ) .And. aCandidate[nCandidate][AVAILABLE]
							Exit 
						Else
							nCandidate ++	
						EndIf 						
					EndIf
				Enddo

				If ( aCandidate[nCandidate][MEMBER_TYPE] == UNIT )
					//-------------------------------------------------------------------
					// Localiza a unidade de negócio.  
					//-------------------------------------------------------------------
					ADK->( DBSetOrder( 1 ) ) 
				
					//-------------------------------------------------------------------
					// Recupera o usuário responsável.  
					//-------------------------------------------------------------------
					If ( ADK->( DBSeek( xFilial("ADK") +  aCandidate[nCandidate][MEMBER] ) ) )	
						cMember := ADK->ADK_USRESP
					EndIf  							
				ElseIf ( aCandidate[nCandidate][MEMBER_TYPE] == TEAM )
					//-------------------------------------------------------------------
					// Localiza a equipe de vendas.  
					//-------------------------------------------------------------------
					ACA->( DBSetOrder( 1 ) ) 
				
					//-------------------------------------------------------------------
					// Recupera o usuário responsável.  
					//-------------------------------------------------------------------
					If ( ACA->( DBSeek( xFilial("ACA") + aCandidate[nCandidate][MEMBER] ) ) )	
						cMember := ACA->ACA_USRESP
					EndIf 
				ElseIf ( aCandidate[nCandidate][MEMBER_TYPE] == CRM )
					//-------------------------------------------------------------------
					// Retorna o usuário do CRM.
					//-------------------------------------------------------------------
					cMember := aCandidate[nCandidate][MEMBER]
				EndIf  		
			
				aAdd( Self:aMember, { cMember, aCandidate[nCandidate][MEMBER_TYPE], aCandidate[nCandidate][MEMBER] } )
			EndIf 
		EndIf 
	Else		
		//-------------------------------------------------------------------
		// Identifica erros no processo.  
		//-------------------------------------------------------------------
		Self:SetError( "CASTER", STR0026 ) //"Nenhum membro selecionado para o rodízio"
	EndIf 
	
	RestArea( aArea	)
Return Self:aMember

//-------------------------------------------------------------------
/*/{Protheus.doc} GetInfo
Retorna uma informação solicitada do membro avaliado.  

@param nInfo, numérico, Informação que será recuperada.
@param aMember, numérico, Membro.
@return xInfo, indefinido, Informação recuperada. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Method GetInfo( nInfo, aMember ) Class CRMCaster
	Local xInfo 		:= Nil 
	
	Default nInfo 		:= 1
	Default aMember		:= Self:aMember

	If ! ( Empty( aMember ) )
		If ( nInfo <= Len( aMember[1] ) .Or. nInfo == INFO_QUEUE )
			If ( nInfo == INFO_QUEUE )
				xInfo := { Self:cQueue, Self:cSequence }	
			Else
				xInfo := aMember[1][nInfo]
			EndIf
		EndIf 	
	EndIf 
Return xInfo 

//-------------------------------------------------------------------
/*/{Protheus.doc} Rate
Atualiza o contador de contas do membro da fila 

@param aMember, array, Membro da fila. 
@return lRate, lógico, Indica se o membro foi taxado. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Method Rate( aMember ) Class CRMCaster
	Local cType 	:= "" 
	Local cMember 	:= ""
	Local lRate 	:= .F. 
	
	Default aMember	:= {}

	If !( Empty( aMember ) )
		cType 		:= Self:GetInfo( INFO_TYPE, aMember ) 
		cMember 	:= Self:GetInfo( INFO_MEMBER, aMember )
	
		//-------------------------------------------------------------------
		// Localiza os membros da fila.  
		//-------------------------------------------------------------------
		AZ7->( DBSetOrder( 1 ) ) 
	
		If ( AZ7->( DBSeek( xFilial("AZ7") + Self:GetCaster() + Self:GetQueue() + cType + cMember ) ) )	
			lRate := .T. 
			
			BEGIN TRANSACTION
				//-------------------------------------------------------------------
				// Atualiza o contador de contas do membro.  
				//-------------------------------------------------------------------				
				AZ7->( RecLock( "AZ7", .F. ) )
				AZ7->AZ7_CTCNT := AZ7->AZ7_CTCNT + 1
				AZ7->( MsUnlock() )	
				
				//-------------------------------------------------------------------
				// Localiza a fila do rodízio.  
				//-------------------------------------------------------------------
				AZ6->( DBSetOrder( 1 ) ) 
			
				If ( AZ6->( DBSeek( xFilial("AZ6") + Self:GetCaster() + Self:GetQueue() ) ) )	
					//-------------------------------------------------------------------
					// Inicia uma nova sequência para a fila.  
					//-------------------------------------------------------------------	
					AZ6->( RecLock( "AZ6", .F. ) )
					AZ6->AZ6_ULTMEM	:= ( Self:GetInfo( INFO_TYPE, aMember ) + Self:GetInfo( INFO_MEMBER, aMember ) )
					AZ6->( MsUnlock() )
				EndIf 			
			END TRANSACTION 
		EndIf 
	EndIf 
Return lRate 

//-------------------------------------------------------------------
/*/{Protheus.doc} SetError
Inclui uma mensagem de erro no processo de avaliação de território. 

@param cID, caracter, Identificador do processo.
@param cMessage, caracter,  Mensagem de erro. 
@return aError, array, Lista de erros no formato {{ID, MENSAGEM}, ...}

@author  Valdiney V GOMES 
@version P12
@since   02/07/2015  
/*/
//-------------------------------------------------------------------
Method SetError( cID, cMessage ) Class CRMCaster	
	Default cID			:= ""
	Default cMessage	:= ""
	
	aAdd( Self:aError, { cID, cMessage } )		
Return Self:aError

//-------------------------------------------------------------------
/*/{Protheus.doc} GetError
Retorna as mensagem de erro no processo de avaliação de território. 

@return aError, array, Lista de erros no formato {{ID, MENSAGEM}, ...}

@author  Valdiney V GOMES 
@version P12
@since   02/07/2015   
/*/
//-------------------------------------------------------------------
Method GetError() Class CRMCaster		
Return Self:aError

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLog
Retorna o log completo da avaliação do rodízio. 

@return cLog, caracter, log do processo de avaliação do rodízio. 

@author  Valdiney V GOMES 
@version P12
@since   23/06/2015  
/*/
//-------------------------------------------------------------------
Method GetLog() Class CRMCaster	
	Local aMatch		:= {}
	Local aCandidate	:= {}
	Local cQueue		:= ""
	Local cLog 			:= ""
	Local cType			:= ""
	Local cMember		:= ""
	Local cLine			:= Replicate( "-", 80 )
	Local nMatch		:= 0
	Local nCandidate	:= 0
	
	//-------------------------------------------------------------------
	// Recupera o log do território.  
	//-------------------------------------------------------------------	
	cLog 	:= Self:oTerritory:GetLog()	
	
	//-------------------------------------------------------------------
	// Recupera a fila.
	//-------------------------------------------------------------------	
	cQueue	:= Self:GetQueue()

	//-------------------------------------------------------------------
	// Monta o cabeçalho para o rodízio. 
	//-------------------------------------------------------------------
	cLog += cLine + CRLF
	cLog += STR0001 + CRLF //"Rodízio"

	If ! ( Empty( cQueue ) )
		//-------------------------------------------------------------------
		// Monta o cabeçalho para a fila. 
		//-------------------------------------------------------------------
		cLog += cLine + CRLF
		cLog += STR0003 + CRLF //"Fila"
		cLog += cLine + CRLF
		cLog += Padr( STR0003, 10 ) //"Fila"	
		cLog += "|" 
		cLog += Padr( STR0027, 30 ) //"Descrição"
		cLog += CRLF
		cLog += cLine + CRLF
		
		//-------------------------------------------------------------------
		// Loga a fila   
		//-------------------------------------------------------------------	
		cLog += Padr( cQueue, 10 )  
		cLog += "|" 
		cLog += Padr( Posicione( "AZ6", 1, xFilial( "AZ6" ) + Self:GetCaster() + cQueue, "AZ6_DESCRI" ) , 30 ) 
		cLog += CRLF
		
		//-------------------------------------------------------------------
		// Recupera os agrupadores avaliados. 
		//-------------------------------------------------------------------		
		aMatch := Self:GetMatch() 
		
		If ! Empty( aMatch )
			//-------------------------------------------------------------------
			// Monta o cabeçalho para os níveis encontrados.  
			//-------------------------------------------------------------------
			cLog += cLine + CRLF
			cLog += STR0004 + CRLF //"Regra"
			cLog += cLine + CRLF
			cLog += Padr( STR0005, 10 ) //"Agrupador"
			cLog += "|" 
			cLog += Padr( STR0027, 30 ) //"Descrição"
			cLog += "|" 
			cLog += Padr( STR0006, 10 ) //"Nível"
			cLog += "|" 
			cLog += Padr( STR0027, 30 ) //"Descrição"
			cLog += CRLF
			cLog += cLine + CRLF	
		
			//-------------------------------------------------------------------
			// Loga cada nível que foi encontrado.  
			//-------------------------------------------------------------------	
			For nMatch := 1 To Len ( aMatch )
				cLog += Padr( aMatch[nMatch][1], 10 )
				cLog += "|" 
				
				If ! Empty( aMatch[nMatch][1] )
					cLog += Padr( AllTrim( Posicione( "AOL", 1, xFilial( "AOL" ) + aMatch[nMatch][1], "AOL_RESUMO" ) ), 30 )
				Else
					cLog += Padr( STR0007, 30 ) //"Indefinido"	
				EndIf 
				
				cLog += "|" 
				cLog += Padr( aMatch[nMatch][2], 10 )
				cLog += "|" 
				cLog += Padr( aMatch[nMatch][4], 30 )
				cLog += CRLF
			Next nMatch 	
		EndIf 
		
		//-------------------------------------------------------------------
		// Recupera os membros da fila. 
		//-------------------------------------------------------------------		
		aCandidate := Self:LoadCandidate( cQueue )  
		
		If ! Empty( aCandidate )
			//-------------------------------------------------------------------
			// Monta o cabeçalho para os membros da fila.  
			//-------------------------------------------------------------------
			cLog += cLine + CRLF
			cLog += STR0008 + CRLF //"Membros da fila"
			cLog += cLine + CRLF
			cLog += Padr( STR0009, 20 ) //"Tipo"
			cLog += "|" 
			cLog += Padr( STR0010, 10 ) //"Membro"
			cLog += "|" 
			cLog += Padr( STR0027, 20 ) //"Descrição"
			cLog += "|" 
			cLog += Padr( STR0011, 10 ) //"Contas"
			cLog += "|" 
			cLog += Padr( STR0012, 10 ) //"Limite"
			cLog += "|" 
			cLog += Padr( "Disp.", 10 ) //"Disponível"
			cLog += CRLF
			cLog += cLine + CRLF	
		
			//-------------------------------------------------------------------
			// Loga cada nível que foi encontrado.  
			//-------------------------------------------------------------------	
			For nCandidate := 1 To Len ( aCandidate )
				cType 	:= aCandidate[nCandidate][MEMBER_TYPE]
				cMember := aCandidate[nCandidate][MEMBER]
			
				If ( cType == UNIT )
					cLog += Padr( STR0013, 20 ) //"Unidade de negócio"
				ElseIf ( cType == CRM )
					cLog += Padr( STR0014, 20 ) //"Usuário CRM"
				ElseIf ( cType == TEAM )
					cLog += Padr( STR0015, 20 ) //"Time de vendas"
				EndIf 

				cLog += "|" 
				cLog += Padr( cMember, 10 )
				cLog += "|"
				cLog += Padr( CRMA640Gat( cType, cMember ) , 20 ) 
				cLog += "|" 
				cLog += Padr( cBIStr( aCandidate[nCandidate][ACCOUNT] ), 10 )
				cLog += "|" 
				cLog += Padr( cBIStr( aCandidate[nCandidate][LIMIT] ), 10 )
				cLog += "|" 
				cLog += Padr( cBIStr( aCandidate[nCandidate][AVAILABLE] ), 10 )
				cLog += CRLF
			Next nMatch 	
		EndIf
		
		//-------------------------------------------------------------------
		// Recupera o membro sugerido.  
		//-------------------------------------------------------------------
		cType 	:= Self:oTerritory:GetInfo( 4 )
		cMember := Self:oTerritory:GetInfo( 5 )
		
		//-------------------------------------------------------------------
		// Verifica se algum membro foi sugerido.  
		//-------------------------------------------------------------------
		If ! Empty( cType ) .And. ! Empty( cMember ) 
			//-------------------------------------------------------------------
			// Monta o cabeçalho para o membro sugerido.  
			//-------------------------------------------------------------------	
			cLog += cLine + CRLF
			cLog += STR0019 + CRLF //"Membro sugerido"
			cLog += cLine + CRLF			
			cLog += Padr( STR0009, 20 ) //"Tipo"
			cLog += "|" 
			cLog += Padr( STR0010, 10 ) //"Membro"
			cLog += "|" 
			cLog += Padr( STR0027, 30 ) //"Descrição"
			cLog += CRLF
			cLog += cLine + CRLF
			
			//-------------------------------------------------------------------
			// Loga o membro sugerido. 
			//-------------------------------------------------------------------			
			If ( cType == UNIT )
				cLog += Padr( STR0013, 20 ) //"Unidade de negócio"
			ElseIf ( cType == CRM )
				cLog += Padr( STR0014, 20 ) //"Usuário CRM"
			ElseIf ( cType == TEAM )
				cLog += Padr( STR0015, 20 ) //"Time de vendas"
			EndIf 
			
			cLog += "|"	
			cLog += Padr( cMember, 10 ) 
			cLog += "|"
			cLog += Padr( CRMA640Gat( cType, cMember ) , 30 )
			cLog += CRLF		
		EndIf 

		//-------------------------------------------------------------------
		// Monta o cabeçalho para o membro.  
		//-------------------------------------------------------------------	
		cLog += cLine + CRLF
		cLog += STR0017 + CRLF //"Membro escolhido"
		cLog += cLine + CRLF			
		cLog += Padr( STR0009, 20 ) //"Tipo"
		cLog += "|" 
		cLog += Padr( STR0010, 10 ) //"Membro"
		cLog += "|" 
		cLog += Padr( STR0027, 30 ) //"Descrição"
		cLog += "|" 
		cLog += Padr( STR0016, 15 ) //"Responsável"
		cLog += CRLF
		cLog += cLine + CRLF

		//-------------------------------------------------------------------
		// Loga o membro.  
		//-------------------------------------------------------------------		
		cType 	:= Self:GetInfo( INFO_TYPE )
		cMember := Self:GetInfo( INFO_MEMBER )

		If ( cType == UNIT )
			cLog += Padr( STR0013, 20 ) //"Unidade de negócio"
		ElseIf ( cType == CRM )
			cLog += Padr( STR0014, 20 ) //"Usuário CRM"
		ElseIf ( cType == TEAM )
			cLog += Padr( STR0015, 20 ) //"Time de vendas"
		EndIf 
		
		cLog += "|"	
		cLog += Padr( cMember, 10 ) 
		cLog += "|"
		cLog += Padr( CRMA640Gat( cType, cMember ) , 30 )
		cLog += "|"				
		cLog += Padr( Self:GetInfo( INFO_ID ), 10 )
		cLog += CRLF		
 	Else
		cLog += cLine + CRLF
		cLog += STR0018 + CRLF //"Nenhuma fila configurada"
		cLog += cLine + CRLF 	
 	EndIf 
 	
 	cLog := Upper( cLog )
Return cLog

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Libera a memória alocada para o objeto. 

@author  Valdiney V GOMES 
@version P12
@since   23/06/2015  
/*/
//-------------------------------------------------------------------
Method Destroy() Class CRMCaster	
	Self:oTerritory	:= Nil 
	Self:aCandidate	:= aSize( Self:aCandidate, 0 )	
	Self:aMember	:= aSize( Self:aMember, 0 )
	Self:aMatch		:= aSize( Self:aMatch, 0 )
	Self:aError		:= aSize( Self:aError, 0 )
	Self:cQueue		:= ""
	Self:cSequence	:= ""
	
	Self:oMapKey:Clean()	
Return