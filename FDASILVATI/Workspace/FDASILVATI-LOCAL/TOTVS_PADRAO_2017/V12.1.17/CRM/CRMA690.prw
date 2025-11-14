#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA690.CH"

Static oTerritory  := Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA690EvalTerritory

Faz a avaliação do(s) melhor(es) territorio(s) para atender uma conta.

@sample		CRMA690EvalTerritory(cProcess, cEntity, lInterface)

@param		cProcess 	- Codigo do processo (MATA030,TMKA260,TMKA341)
			cEntity 	- Entidade (SA1,SUS,ACH)
			lInterface	- Identifica se o território avaliado será exibido ao usuário. 
			lForce		- Identifica se deve exibir interface
			
@return		oTerritory - Objeto com os territorios.

@author		Anderson Silva
@since		30/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA690EvalTerritory(cProcess, cEntity, lInterface, lForce)
	Local lRetorno	:= .T.
	Local lCRMTerr	:= SuperGetMV("MV_CRMTERR",.F.,.F.)
	
	If lCRMTerr
		FWMsgRun(/*oComponent*/,{|| lRetorno := RunTerritory(cProcess, cEntity, lInterface, lForce)  },,STR0001) //"Avaliando os territórios..."
	EndIf
	
Return(lRetorno)

//------------------------------------------------------------------------------
/*/ {Protheus.doc} RunTerritory

Executa a avaliação do(s) melhor(es) territorio(s) para atender uma conta.

@sample		RunTerritory(cProcess, cEntity, lInterface)

@param		cProcess 	- Codigo do processo (MATA030,TMKA260,TMKA341)
			cEntity 	- Entidade (SA1,SUS,ACH)
			lInterface	- Identifica se o território avaliado será exibido ao usuário. 
			lForce		- Identifica se deve exibir interface
			
@return		oTerritory - Objeto com os territorios.

@author		Anderson Silva
@since		30/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function RunTerritory(cProcess, cEntity, lInterface, lForce)
	Local oScript		:= Nil 
	Local lIsBlind		:= IsBlind()
	Local lRetorno		:= .T.
	Local cMsgError		:= ""
	Local aError		:= {}
	Local nX			:= 0
	
	Default cProcess 	:= "" 
	Default cEntity  	:= ""
	Default lInterface	:= .T.
	Default lForce		:= .F.
	
	//Caso a rotina seja chamada de execauto não apresenta a interface.
	If lIsBlind
		lInterface	:= .F.
		lForce		:= .F.
	EndIf
	
	If ( !Empty( cProcess ) .And. cProcess $ "MATA030|TMKA260|TMKA341" .And.;
		!Empty( cEntity ) .And. cEntity $ "SA1|SUS|ACH" )
		
		// Classe responsável pelo processamento e gestão dos dados do processo de avaliação de território
		oTerritory := CRMTerritory( ):New( )
		oTerritory:SetProcess( cProcess )
		oTerritory:SetEntity( cEntity )
		oTerritory:GetTerritory( lInterface, lForce )
		
		//Se encontrar algum territorio executar o script.
		If ( ! Empty( oTerritory:GetInfo(1) ) )
			oScript := CRMScript():New()
			oScript:SetProcess( cProcess )
			lRetorno := oScript:EvalScript( 1, oTerritory )
			oScript:Destroy()
		Else
			lRetorno	:= .F. 
			cMsgError	:= STR0004 //"Não encontramos territórios que atendam esta entidade!"	
		EndIf
			
	Else
		lRetorno	:= .F.
		cMsgError	:= STR0002 //"Não foi possivel avaliar o território!"
	EndIf
		If !lRetorno
			If !Empty(aError)
				For nX := 1 To Len(aError)
					AutoGrLog(aError[ nX ][ 1 ]	 + ' [' + AllToChar( aError[ nX ][ 2 ]) + ']' ) //"Id"
				Next nX	
				MostraErro()
		ElseIf !Empty(cMsgError)
			Help("",1,"CRMA690",,cMsgError,1)
		EndIf
	EndIf
Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA690CasterTerritory

Faz a distribuicao da conta + rodizio para o territorio vencedor.

@sample		CRM690CasterTerritory(oTerritory)

@param		oTerritory - Objeto com os territorios.

@return		aInfo - Array com as seguintes informacoes:
			{lRetorno, cIdTerritory, cTypeMember, cMember}

@author		Anderson Silva
@since		30/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA690CasterTerritory()
	Local aInfo		:= {.F.,"","",""}
	Local lCRMTerr	:= SuperGetMV("MV_CRMTERR",.F.,.F.)
	
	If lCRMTerr 
		FWMsgRun(/*oComponent*/,{|| aInfo := RunCasterTerritory( ) },,STR0003)	//"Aplicado as regras de rodizio para o território..."
	EndIf 
	
Return(aInfo)

//------------------------------------------------------------------------------
/*/{Protheus.doc} RunCasterTerritory

Executa a distribuicao da conta + rodizio para o territorio vencedor.

@sample		RunCasterTerritory(oTerritory)

@param		oTerritory - Objeto com os territorios.

@return		aInfo - Array com as seguintes informacoes:
			{lRetorno, cIdTerritory, cTypeMember, cMember}

@author		Anderson Silva
@since		30/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function RunCasterTerritory()
	Local oScript		:= Nil
	Local aArea			:= GetArea()
	Local aQueue		:= {}
	Local aMatch		:= {}
	Local aMember		:= {}
	Local aAutoAZ4		:= {}
	Local aAutoAO4 		:= {}
	Local aError		:= {}
	Local oCaster		:= Nil
	Local cIdTerritory	:= oTerritory:GetInfo(1)
	Local cEntity		:= oTerritory:GetEntity()
	Local cUserResp		:= ""
	Local cTypeMember 	:= ""
	Local cMember		:= ""
	Local cChave		:= ""
	Local cCodUnd		:= ""
	Local cCodEqp		:= ""
	Local cMsgError		:= ""
	Local lRetorno		:= .T.
	Local lIsBlind		:= IsBlind()
	Local nOperation	:= MODEL_OPERATION_INSERT
	Local nX			:= 0

	If !Empty(cIdTerritory)
		oScript := CRMScript():New()
		oScript:SetProcess( oTerritory:GetProcess() )
		lRetorno := oScript:EvalScript( 2, oTerritory )
		oScript:Destroy()
		
		If lRetorno			
			//Classe responsável efetuar a distribuição da conta
			oCaster := CRMCaster( ):New( )
			oCaster:SetTerritory( oTerritory )
		
			aMember := oCaster:GetMember()
			
			If !Empty(aMember)
			
				cUserResp	:= oCaster:GetInfo( 1, aMember )
				cTypeMember := oCaster:GetInfo( 2, aMember )
				cMember		:= oCaster:GetInfo( 3, aMember )
				aQueue		:= oCaster:GetInfo( 4, aMember )
			
				lRetorno := oCaster:Rate( aMember )
				
				//Atualiza o contador de contas do membro da fila 
				If lRetorno
					
					cChave := ( (cEntity)->&(CRMXGetSX2(cEntity)[1]) )
					
					aAdd( aAutoAZ4, { "AZ4_CODROD"    , oCaster:GetCaster()	, Nil } )
					aAdd( aAutoAZ4, { "AZ4_CODFLA"    , aQueue[1]			, Nil } )
					aAdd( aAutoAZ4, { "AZ4_SEQFLA"    , aQueue[2]			, Nil } )
					aAdd( aAutoAZ4, { "AZ4_CODMEM"    , cMember				, Nil } )
					aAdd( aAutoAZ4, { "AZ4_TPMEM"     , cTypeMember			, Nil } )
					aAdd( aAutoAZ4, { "AZ4_CNTENT"    , cEntity				, Nil } )
					aAdd( aAutoAZ4, { "AZ4_CODENT"    , cChave				, Nil } )
					aAdd( aAutoAZ4, { "AZ4_DTRCB"     , MsDate()			, Nil } )
					aAdd( aAutoAZ4, { "AZ4_LGPROC"    , oCaster:GetLog()	, Nil } )
								
					lRetorno := CRMA950(aAutoAZ4,MODEL_OPERATION_INSERT)
					
				
					//Adiciona no privilegio do registro o membro que recebeu a conta.
					If lRetorno
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Monta a chave do privilegios do registro.  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cChave := PadR(xFilial(cEntity)+cChave,TAMSX3("AO4_CHVREG")[1])
						
						DbSelectArea("AO4")
						
						//Usuarios do CRM ou Usuarios do CRM responsavel pela Unidade de Negocio ou Equipe;
						If !Empty(cUserResp) 
							
							AO4->(DbSetOrder(1))		// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR
							
							If AO4->(DbSeek(xFilial("AO4")+cEntity+cChave+cUserResp))
								nOperation	:= MODEL_OPERATION_UPDATE
							EndIf
							
							aAutoAO4 := CRMA200PAut(nOperation,cEntity,cChave,cUserResp,/*aPermissoes*/,/*aNvlEstrut*/,RetCodUsr(),/*dDataVld*/)
						
						ElseIf Empty(cUserResp) .And. cTypeMember $ "1|3"	
						
							// Unidade de Negocio
							If cTypeMember == "1"
								AO4->(DbSetOrder(3)) //AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODEQP
								cCodUnd := cMember
							//Equipe	
							Else
								AO4->(DbSetOrder(4)) //AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUND 
								cCodEqp := cMember
							EndIf
	
							If AO4->(DbSeek(xFilial("AO4")+cEntity+cChave))
								nOperation	:= MODEL_OPERATION_UPDATE
							EndIf
										
							aAutoAO4 := CRMA200PAut(nOperation,cEntity,cChave,/*cCodUser*/,/*aPermissoes*/,/*aNvlEstrut*/,RetCodUsr(),/*dDataVld*/,cCodEqp,cCodUnd)
						
						EndIf
						
						If Len(aAutoAO4) > 0
							lRetorno := CRMA200Auto(aAutoAO4[1],aAutoAO4[2],nOperation)
							If lRetorno
								oTerritory:Destroy()
								oCaster:Destroy()
							EndIf
						EndIf
									
					EndIf
					
				Else
					aError 	 := oCaster:GetError()
					lRetorno := .F.
				EndIf
			
			Else
				aError	 := oCaster:GetError()
				lRetorno := .F.
			EndIf
			
			oCaster:Destroy()	
		Else
			aError	 := oTerritory:GetError()
			lRetorno := .F.
		EndIf
	Else
		cMsgError :=  STR0004 //"Não encontramos territórios que atendam esta entidade!" 
		lRetorno  := .F.
	EndIf

	If !lRetorno
		If !Empty(aError)
			For nX := 1 To Len(aError)
				AutoGrLog(aError[nX][1]	 + ' [' + AllToChar(aError[nX][2]) + ']') //"Id"
			Next nX	
			MostraErro()
		ElseIf !Empty(cMsgError)
			Help("",1,"CRMA690",,cMsgError,1)
		EndIf	
	EndIf

	
	RestArea(aArea)
	
Return({lRetorno, cIdTerritory, cTypeMember, cMember})