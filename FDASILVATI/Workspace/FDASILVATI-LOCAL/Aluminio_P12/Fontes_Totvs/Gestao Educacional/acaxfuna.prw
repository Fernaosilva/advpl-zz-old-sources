#Include "Protheus.ch"
#Include "AP5Mail.ch"
#INCLUDE "TBIConn.CH"   
#Include "MSOLE.ch"
#Include "FILEIO.ch"
#Include "ACADEF.ch"  
#Include "acaxfuna.ch"
#DEFINE _IMAGEDEF	"SEMFOTO" 
#DEFINE _TIPONORMAL 1  // tipo curso mensalidade
#DEFINE _TIPODISPEN 2	// tipo dispensa                                                              			

Static oGreen    	:= LoadBitmap( GetResources(), "BR_VERDE" )    
Static oRed     	:= LoadBitmap( GetResources(), "BR_VERMELHO" )  
Static oBlue     	:= LoadBitmap( GetResources(), "BR_AZUL" )    
Static cCombC       := ""
Static nDescComu 	:= 0	// Valor comulativo de desconto que ainda deve ser abatido sobre a mensalidade do aluno

/*/                                                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACSendMailณ Autor ณ Gustavo Henrique     ณ Data ณ 22/01/02   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Rotina para o envio de emails                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 : Conta para conexao com servidor SMTP                 ณฑฑ
ฑฑณ          | ExpC2 : Password da conta para conexao com o servidor SMTP   ณฑฑ
ฑฑณ          ณ ExpC3 : Servidor de SMTP                                     ณฑฑ
ฑฑณ          ณ ExpC4 : Conta de origem do e-mail. O padrao eh a mesma conta ณฑฑ
ฑฑณ          ณ         de conexao com o servidor SMTP.                      ณฑฑ
ฑฑณ          ณ ExpC5 : Conta de destino do e-mail.                          ณฑฑ
ฑฑณ          ณ ExpC6 : Assunto do e-mail.                                   ณฑฑ
ฑฑณ          ณ ExpC7 : Corpo da mensagem a ser enviada.               	    |ฑฑ
ฑฑณ          | ExpC8 : Patch com o arquivo que serah enviado                |ฑฑ
ฑฑณ          | ExpC9 : .T. Exibir mensagem de erro, .f. nใo exibir msg      |ฑฑ
ฑฑณ          | ExpC10 : Parโmetro por refer๊ncia, armazena o erro de envio  |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGAC                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ

ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ                 

฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACSendMail(cAccount,cPassword,cServer,cFrom,cEmail,cAssunto,cMensagem,cAttach,lMsg,cLog)

Local cEmailTo := ""
Local cEmailCc := ""
Local lResult  := .F.
Local cError   := ""
Local cUser
Local nAt
Local cFromGe  := GetNewPar("MV_ACEMAIL", "")	

Default lMsg := .T.                                                                                      
Default cLog := ""

// Verifica se serao utilizados os valores padrao.
cAccount	:= Iif( cAccount  == NIL, GetMV( "MV_RELACNT" ), cAccount  )
cPassword	:= Iif( cPassword == NIL, GetMV( "MV_RELPSW"  ), cPassword )
cServer		:= Iif( cServer   == NIL, GetMV( "MV_RELSERV" ), cServer   )
cAttach 	:= Iif( cAttach == NIL, "", cAttach )
cFrom		:= Iif( cFrom == NIL, Iif( Empty(GetMV( "MV_RELFROM" )), GetMV( "MV_RELACNT" ), GetMV( "MV_RELFROM" ) ), cFrom )  

If  !EMPTY(cFromGe)  
	If Alltrim(cFrom) == Alltrim( GetMV( "MV_RELACNT" ) ) .or. Alltrim(cFrom) == Alltrim( GetMV( "MV_RELFROM" ) ) // verifica se estแ utilizando o email do parametro global
		cFrom := cFromGe
	EndIf	
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEnvia o e-mail para a lista selecionada. Envia como CC                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEmailTo := SubStr(cEmail,1,At(Chr(59),cEmail)-1)
cEmailCc := SubStr(cEmail,At(Chr(59),cEmail)+1,Len(cEmail))

CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o Servidor de EMAIL necessita de Autenticacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lResult .and. GetMv("MV_RELAUTH")
	//Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	lResult := MailAuth(cAccount, cPassword)
	//Se nao conseguiu fazer a Autenticacao usando o E-mail completo, tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
	if !lResult
		nAt 	:= At("@",cAccount)
		cUser 	:= If(nAt>0,Subs(cAccount,1,nAt-1),cAccount)
		lResult := MailAuth(cUser, cPassword)
	endif  
endif   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTraduz a mensagem para HTMLณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cMensagem := iif(GetNewPar("MV_ACEMLAC","1") $ "12",ACTxt2Htm(cMensagem),cMensagem)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta o ponto de entrada que permite ao usuario customizar a mensagem HTML a ser enviadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("AcaMail")
	cMensagem := ExecBlock("AcaMail",.F.,.F.,{FunName(),cFrom,cEmailTo,cAssunto,cMensagem,cAttach})
EndIf

If lResult
	SEND MAIL FROM cFrom ;
	TO      	cEmailTo;
	CC     		cEmailCc;
	SUBJECT 	if( GetNewPar("MV_ACEMLAC", "1")$"1", ACTxt2Htm( cAssunto ), cAssunto );
	BODY    	cMensagem;
	ATTACHMENT  cAttach  ;
	RESULT lResult 
	
	If !lResult
		//Erro no envio do email
		GET MAIL ERROR cError
		If lMsg
			Help(" ",1,"ATENCAO",,STR0286 + cEmailTo +" ."+ STR0289,4,5)
		EndIf
		cLog := STR0286 + cEmailTo 	
	EndIf
	
	DISCONNECT SMTP SERVER
	
Else
	//Erro na conexao com o SMTP Server
	GET MAIL ERROR cError
	If lMsg		
		Help(" ",1,"ATENCAO",,STR0288 +" "+ STR0287+cError,4,5)
	EndIf
	cLog := STR0288 +" "+ STR0287+cError	
EndIf

Return(lResult)   

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAcStatusReqณ Autor ณGustavo Henrique      ณ Data ณ 31/01/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณVerifica e atualiza os status dos Requerimentos.            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณAcademico.                                               	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcStatusReq( xPar1, xPar2 )

Local cHoras		:= ""
Local dVenc			:= CtoD( "  /  /  " )
Local lRet			:= .T.
Local aReq			:= {}
Local aArea			:= {}
Local aListSol		:= {}
Local aPrefixo		:= {}
Local nOrdSE1		:= 0
Local nOrdJBH		:= 0
Local nOrdJBF		:= 0
Local nOrdJBI		:= 0
Local nOrdJBG		:= 0
Local nRegSE1		:= 0
Local nRegJBH		:= 0
Local nRegJBF		:= 0
Local nRegJBI		:= 0
Local nRegJBG		:= 0
Local nDias			:= 0 
Local nAcrsDias		:= 0
Local nInd			:= 0
Local nLenList		:= 0
Local nSecIni		:= 0 // Guarda os segundos a partir do inicio do JOB
Local nHrVagas		:= 0
Local nIntervalo	:= 0 // Intervalo para execussao do JOB de atualizacao do Status do Requerimento
Local nExec			:= 0
Local nHora			:= 0
Local nACRVenc		:= 0 // Numero de dias para calculo do vencimento do boleto gerado na solicitacao 
Local cEmp, cFilTrab  

If Valtype(xPar1) == "A"
	cEmp := xPar1[1]
	cFilTrab := xPar1[2]
Else
	cEmp := xPar1
	cFilTrab := xPar2
EndIf

ConOut( STR0001 )	// Monitor de Requerimentos iniciado...

RPCSetType(3)  // Nao utilizar licensa
PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFilTrab TABLES "JBH", "JBI", "JBF", "JBG"

if aPrefixo == nil .OR. EMPTY(aPrefixo)
	aPrefixo   := ACPrefixo()
endif
nSecIni    := Seconds()
nIntervalo := GetMV( "MV_ACJOBRE" )
nExec      := nIntervalo * 60
nACRVenc   := GetMV( "MV_ACRVENC" )

// Faz enquanto nao pressionou Ctrl+Break
While ! KillApp()		
	// Zera o intervalo padrao e contador de segundos para executar
	// a primeira vez ao mudar o dia	
	If Seconds() < nSecIni                                                                      
		nSecIni := 0
		nExec   := 0
	EndIf
	
	// Soh executa se for igual ao intervalo parametrizado ou se for chamado pelo Scheduler
	If Int( ( Seconds() - nSecIni ) ) >= Int( nExec ) .or. Valtype(xPar1) == "A"
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ  Salva ambiente ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู          
		aArea   := GetArea()
		
		nOrdSE1 := SE1->( IndexOrd() )
		nOrdJBF := JBF->( IndexOrd() )
		nOrdJBH := JBH->( IndexOrd() )
		nOrdJBI := JBI->( IndexOrd() )
		nOrdJBG := JBG->( IndexOrd() )
		nRegSE1 := SE1->( Recno() )
		nRegJBF := JBF->( Recno() )
		nRegJBH := JBH->( Recno() )
		nRegJBI := JBI->( Recno() )
		nRegJBG := JBG->( Recno() )   
		Begin Transaction
		
		// Se o no intervalo padrao estiver zero, mudou o dia,
		// entao inicializa com o tempo padrao.
		If nExec == 0
			nExec := nIntervalo * 60
		EndIf
		
		// Inicializa vetor de Requerimentos atrasados
		aReq := {}
		
		// Processa apenas Requerimentos Pendentes
		JBH->( dbSetOrder( 3 ) )	//	JBH_FILIAL + JBH_STATUS
		JBH->( dbSeek( xFilial( "JBH" ) + "3" ) )
		
		Do While JBH->( xFilial( "JBH" ) == JBH_FILIAL .and. JBH_STATUS == "3" )			
			// Se a analise do Requerimento jah foi iniciada
			If ! Empty( JBH->JBH_DTINIC )
							
				JBF->( dbSetOrder( 1 ) )
				JBF->( dbSeek( xFilial( "JBF" ) + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )
				
				JBI->( dbSetOrder( 1 ) )	// JBI_FILIAL + JBI_NUM + JBI_ORDEM
				JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM ) )
				
				Do While JBI->( ! EoF() .and. JBI_FILIAL == xFilial( "JBI" ) .and. JBI_NUM == JBH->JBH_NUM  )
					
					If JBI->JBI_STATUS == "3"		// Pendente
						
						// Apura total de horas
						cHoras := ACTotHora( JBI->JBI_DTENT, JBI->JBI_HRENT, MsDate(), Time(), .T., "99999:99" )
						
						// Apura total de horas (vagas) de domingos e feriados se o campo JBF_DUTEIS
						// (considera apenas dias uteis) foi informado
						If JBF->JBF_DUTEIS == "1"
							nHrVagas := ACHrVagas( JBI->JBI_DTENT, MsDate() )							
						Else
							nHrVagas := 0
						EndIf
						
						JBG->( dbSetOrder( 1 ) )	// JBI_FILIAL + JBI_COD + JBI_VERSAO + JBI_ORDEM
						JBG->( dbSeek( xFilial( "JBG" ) + JBH->JBH_TIPO + JBH->JBH_VERSAO + JBI->JBI_ORDEM ) )
						
						// Caso esteja atrasado gera linha no vetor para atualizar a base como atrasado
						If ACVerTempo( cHoras, JBG->JBG_TEMPO, nHrVagas )							
							AAdd( aReq, { JBH->JBH_NUM, JBI->JBI_ORDEM } )
						EndIf
						
						// Verifica os proximos Requerimentos
						Exit
						
					EndIf
					
					JBI->( dbSkip() )
					
				EndDo
				
			EndIf
			
			JBH->( dbSkip() )
			
		EndDo
		
		// Atualiza status dos Requerimentos atrasados
		JBH->( dbSetOrder( 1 ) )
		JBI->( dbSetOrder( 1 ) )
		
		For nInd := 1 to Len( aReq )
			conout("Atualiza็ใo de Requerimento "+aReq[ nInd,1 ])
			// Atualiza o status do Requerimento
			JBH->( dbSeek( xFilial( "JBH" ) + aReq[ nInd,1 ] ) )
			
			RecLock( "JBH", .F. )
			JBH->JBH_STATUS := "4"		// Atrasado  
			MsUnlock()
			
			If ! Empty( aReq[ nInd, 2 ] )
				
				JBI->( dbSeek( xFilial( "JBI" ) + aReq[ nInd, 1 ] + aReq[ nInd, 2 ] ) )
				
				// Modifica o status do departamento do fluxo para atrasado
				RecLock( "JBI", .F. )
				JBI->JBI_STATUS := "4" // Atrasado
				MsUnlock()
				
				ACMsgFunc( JBI->JBI_ORDEM )
				
			EndIf
			
		Next nInd
		         
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica as solicitacoes que estao pendentes de pagamento. Caso estoure o prazo ณ
		//ณ da solicitacao sem pagamento, apaga a solicita็ใo da base.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aListSol := {}
		
		SE1->( dbSetOrder( 9 ) ) 	// NumDoc + Prefixo + Cliente + Loja
		        
		JBF->( dbSetOrder( 1 ) )
		
		JBH->( dbSetOrder( 3 ) )	//	JBH_FILIAL + JBH_STATUS
		JBH->( dbSeek( xFilial( "JBH" ) + "7" ) )

		Do While JBH->( ! EoF() .And. JBH_FILIAL + JBH_STATUS == xFilial( "JBH" ) + "7" )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Se o titulo existir e ainda nao foi baixado, verifica se deve excluir a solicitacao ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

			If	! SE1->( dbSeek(xFilial("SE1") + PadR( JBH->JBH_NUM, TamSX3("E1_NRDOC")[1] ) + aPrefixo[__REQ] ) ) .Or.;
				( SE1->( dbSeek(xFilial("SE1") + PadR( JBH->JBH_NUM, TamSX3("E1_NRDOC")[1] ) + aPrefixo[__REQ] ) ) .And. SE1->E1_SALDO # 0)

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Calcula um dia util a partir da data de solicitacao, acrescida do parametro MV_ACRVENC e cinco dias. ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   				dVenc := DataValida( JBH->JBH_DATA + nACRVenc + 5 )
                     
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Agora acresce a data o total de horas do tipo de requerimento, de acordo com o ณ
				//ณ campo: "Considera apenas dias uteis" (JBF_DUTEIS).                             ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
       			JBF->( dbSeek( xFilial( "JBF" ) + JBH->( JBH_TIPO + JBH_VERSAO ) ) )
                   
				nHora := Val( SubStr( JBF->JBF_TEMPO, 1, 3 ) )
				
				If ( nHora / 24 ) - Int( nHora / 24 ) > 0.5
					nDias := Int( nHora / 24 ) + 1
				Else
					nDias := Int( nHora / 24 )
				EndIf	
    			
    			if JBF->( FieldPos("JBF_MESES") ) > 0
    				nDias += JBF->JBF_MESES * 30
    			endif
    			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Se considera apenas dias uteis, calcula dias vagos: sabado (de acordo com o parametro)ณ
				//ณ domingo e feriado.                                                                    ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    			If JBF->JBF_DUTEIS == "1"
	    			
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Verifica horas vagas entre a data inicial e final do prazo do requerimento, ณ
					//ณ utilizando a funcao que trata o parametro MV_ACSABU.                        ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    			nHrVagas := ACHrVagas( dVenc, dVenc + nDias )
	    			
					If ( nHrVagas / 24 ) - Int( nHrVagas / 24 ) > 0.5
						nAcrsDias := Int( nHrVagas / 24 ) + 1
					Else
						nAcrsDias := Int( nHrVagas / 24 )
					EndIf	                             
					
					dVenc := dVenc + ( nDias + nAcrsDias )
					dVenc := DataValida( dVenc )
	    			
	    		Else	                        
	    		
	    			dVenc := dVenc + nDias
	    			
				EndIf                                                                                                                  
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Caso a data calculada ultrapasse a data atual, inclui a solicitacao ณ
				//ณ na lista das solicitacoes que serao excluidas.                      ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If dVenc < MsDate()
					AAdd( aListSol, JBH->JBH_NUM )
				EndIf

			EndIf		
		    
			JBH->( dbSkip() )
		
		EndDo
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Percorre o vetor das solicitacoes a serem apagadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Len( aListSol ) > 0
		
			JBI->( dbSetOrder( 1 ) )
			JBH->( dbSetOrder( 1 ) )
						            
			nLenList := Len( aListSol )
						                                                       
			For nInd := 1 To nLenList
			    
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Apaga o fluxo dos departamentos ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				JBI->( dbSeek( xFilial( "JBI" ) + aListSol[ nInd ] ) )
		                                                               
				Do While JBI->( ! EoF() .And. JBI_NUM == aListSol[ nInd ] )
		
					RecLock( "JBI", .F. )
					JBI->( dbDelete() )
					JBI->( MsUnlock() )
		             
					JBI->( dbSkip() )
		
		    	EndDo
		    	                     
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Apaga o titulo no financeiro ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If SE1->( dbSeek( xFilial("SE1") + PadR( aListSol[ nInd ], TamSX3("E1_NRDOC")[1] ) + aPrefixo[__REQ] ) )
				
					RecLock( "SE1", .F. )
					SE1->( dbDelete() )
					SE1->( MsUnlock() )
				EndIf

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Apaga o header da solicitacao do requerimento ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		    	JBH->( dbSeek( xFilial( "JBH" ) + aListSol[ nInd ] ) )
		    	
		    	RecLock( "JBH", .F. )
		    	JBH->( dbDelete() )
		    	JBH->( MsUnlock() )
			
			Next nInd                   
			
		EndIf
		
		// Apos o termino do processo atualiza os segundos de inicio do JOB.
		nSecIni := Seconds()
		
		End Transaction

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ  Restaura ambiente ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู          
		RestArea( aArea )
		
		SE1->( dbSetOrder( nOrdSE1 ) )
		JBF->( dbSetOrder( nOrdJBF ) )
		JBH->( dbSetOrder( nOrdJBH ) )
		JBI->( dbSetOrder( nOrdJBI ) )
		JBG->( dbSetOrder( nOrdJBG ) )
		SE1->( dbGoto( nRegSE1 ) )
		JBF->( dbGoto( nRegJBF ) )
		JBH->( dbGoto( nRegJBH ) )
		JBI->( dbGoto( nRegJBI ) )
		JBG->( dbGoto( nRegJBG ) )
		
		// Se foi executado pelo Scheduler sai do loop
		If Valtype(xPar1) == "A"
			Exit
		EndIf

	EndIf
	
	// Tempo para atualizar processamento.
	Sleep( 500 )
	
End

ConOut( STR0002 ) // Monitor de Requerimentos encerrado...

RESET ENVIRONMENT

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ ACImpDoc  ณ Autor ณ Gustavo Henrique      ณ Data ณ 12/03/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Imprime um documento preenchendo com as variaveis do sistemaณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Academico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACImpDoc( cArqDot, aDados, cProtege )

Local hWord
Local cPathDot
Local nInd

Private cPathEst := Alltrim(GetMv("MV_DIREST")) // PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO

Default cProtege := ""

// Soh executa a rotina se informou o arquivo na configuracao do requerimento.
If ! Empty( cArqDot )
	
	While At( "\", cArqDot ) # 0
		cArqDot := SubStr( cArqDot, At( "\", cArqDot ) + 1, Len( cArqDot ) )
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Arquivo a ser impresso ou visualizado ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cPathDot := Alltrim(GetMv("MV_DIRACA")) + Alltrim( cArqDot ) // PATH DO ARQUIVO MODELO WORD
	
	If ! File(cPathDot) // Verifica a existencia do DOT no ROOTPATH Protheus / Servidor
		
		// O arquivo XXXX nใo foi encontrado no Servidor.
		MsgStop( STR0003 + AllTrim( cArqDot ) + STR0004 )
		
	Else
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criando link de comunicacao com o word                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		hWord := OLE_CreateLink()
		OLE_SetProperty( hWord, oleWdVisible, .T. )
		
		//Local HandleWord
		MontaDir(cPathEst)
		
		// Caso encontre arquivo ja gerado na estacao
		//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
		If File( Alltrim( cPathEst + cArqDot ) )
			Ferase( Alltrim( cPathEst + cArqDot ) )
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Copia do Server para o Remote, eh necessario para que o wordview e o   ณ
		//ณ proprio word possam preparar o arquivo para impressao e ou visualizacaoณ
		//ณ Copia o DOT que esta no ROOTPATH Protheus para o PATH da estacao,      ณ
		//ณ por exemplo C:\WORDTMP                                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		CpyS2T( Alltrim( cPathDot ), Alltrim( cPathEst ), .T. )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Gerando novo documento do Word na estacao                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		OLE_NewFile( hWord, Alltrim( cPathEst + cArqDot ) )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Gerando variaveis do documento                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nInd := 1 to Len( aDados )
			OLE_SetDocumentVar(hWord, aDados[nInd,1], aDados[nInd,2] )
		Next nInd
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualizando variaveis do documento                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		OLE_UpdateFields(hWord)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Roda macro de protecao do documento                                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If ! Empty( cProtege )
			OLE_ExecuteMacro( hWord, cProtege )
		EndIf
		
			If ExistBlock ("ACXPROT")
				U_ACXPROT(hWord,cPathEst)
			endif
		
		OLE_CloseLink( hWord, .F. )
	EndIf
	
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaLog    บAutor  ณAndre Veiga         บ Data ณ  27/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera arquivo de Log para informar se alguma coisa nao       บฑฑ
ฑฑบ          ณfuncionou corretamente no processamento.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAcaLog ( ExpC1, ExpC2 )                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Path e nome do arquivo para gerar o log             บฑฑ
ฑฑบ          ณExpC2 - Texto a ser gravado no arquivo de log.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Academico                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcaLog( cArquivo, cTexto )
Local nHdl 		:= 0

If !File(cArquivo)
	nHdl := FCreate(cArquivo)
Else
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
cTexto += Chr(13)+Chr(10)
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return
      
*************************************************************************************************************************************
Function AcaLogTab( cArquivo, cFuncao, cTexto1, cTexto2, dData, cHora )
*************************************************************************************************************************************
Local cTexto 	:= ""
Local cTexto3	:= ""

Default dData	:= Date()
Default cHora	:= Time()

cFuncao := PADR(cFuncao, 15)
cTexto1 := PADR(cTexto1, 20)
cTexto2 := PADR(cTexto2, 20)
cTexto3 := SM0->M0_CODIGO + SM0->M0_CODFIL

cTexto := DToC( dData ) + "," +  cHora  + "," +  cFuncao + "," + cTexto1 + "," + cTexto2 + "," + cTexto3

Acalog(cArquivo, cTexto)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCalcMed บAutor  ณRafael Rodrigues    บ Data ณ 21/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณEfetua o calculo da media dos alunos.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1: Array com os dados para processamento das m้dias     บฑฑ
ฑฑบ          ณ- ExpA1[n,1]: RA do aluno                                   บฑฑ
ฑฑบ          ณ- ExpA1[n,2]: Array de disciplinas                          บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,1]: Curso Vigente do apontamento            บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,2]: Periodo Letivo do apontamento           บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,4]: Habilitacao do apontamento              บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,5]: Turma do apontamento                    บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,6]: Codigo da disciplina                    บฑฑ
ฑฑบ          ณ  - ExpA1[n,2,n,7]: Flag de aluno de outra turma            บฑฑ
ฑฑบ          ณ                    .T. = Outra turma; .F. = Regular        บฑฑ
ฑฑบ          ณ- ExpA1[n,3]: Flag se deve forcar o recalculo da AMG (.T.)  บฑฑ
ฑฑบ          ณ              ou se deve processa-la apenas quando houver   บฑฑ
ฑฑบ          ณ              alteracao de nota de alguma disciplina com    บฑฑ
ฑฑบ          ณ              AMG (.F.)                                     บฑฑ
ฑฑบ          ณEXPL2: Flag opcional para indicar se deve exibir o gauge,   บฑฑ
ฑฑบ          ณquando a chamada desta funcao for feita a partir da funcao  บฑฑ
ฑฑบ          ณProcessa() (.T.). Ou nao deve exibir no caso de chamada a   บฑฑ
ฑฑบ          ณpartir da Web (.F.).                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACCalcMed( aDados, lWeb )
Local cAlias		:= Alias()		// Guarda a area de trabalho atual
Local n1,n2							// Controladores de laco
Local cNumRA						// RA do aluno, utilizado para facilitar a leitura e manutencao do fonte
Local cCodCur						// Curso vigente, utilizado para facilitar a leitura e manutencao do fonte
Local cPerLet						// Periodo letivo, utilizado para facilitar a leitura e manutencao do fonte
Local cTurma						// Turma, utilizado para facilitar a leitura e manutencao do fonte
Local cDiscip						// Disciplina, utilizado para facilitar a leitura e manutencao do fonte
Local lOutraT						// Aluno de outra turma? Utilizado para facilitar a leitura e manutencao do fonte
Local lAlter						// Flag para controlar se houve alguma alteracao de nota do aluno.
Local nPosReg						// Posicao de uma disciplina regular para calculo da AMG
Local cQuery						// Expressao das queries
Local aNotas						// Array das notas do aluno, utilizado para simular as substituicoes de nota pelo exame
Local aMedia						// Array para obtencao da media e situacao final da disciplina
Local cCodAva						// Controlador do codigo da avaliacao no laco de alimentacao do array aNotas
Local cAvaEx 						// Codigo da avaliacao de exame do curso e periodo letivo
Local lExaSub						// Flag para indicar se existe alguma avaliacao/atividade passivel de substituicao
Local lExame						// Flag para indicar se existe exame apontado
Local lCompEx						// Flag para indicar se o aluno compareceu no exame
Local lSubAva		:= .F.			// Flag para indicar se a rotina ACDefSub substituiu alguma avaliacao pela nota do exame
Local nExame						// Nota do Exame
Local cArqTrb		:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Local cArqTrb1		:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Local aCfgCur		:= {}			// Array para buffer de configuracao de cursos
Local aCfgDis		:= {}			// Array para buffer de configuracao de disciplinas
Local nCfgCur						// Marcador para o array de configuracao de cursos
Local nCfgDis						// Marcador para o array de configuracao de disciplinas
Local aNumAulas		:= {}			// Array para buffer dos numeros de aulas das disciplinas
Local cSituac						// Situacao final da disciplina
Local nMediaExa		:= 0 			// Media de aprovacao no exame caso tenha comparecido no exame, caso contrario - media de aprovacao.
Local nTotAlu  		:= 0			// Total de alunos que deverao ser processados				
Local cTotAlu		:= ""			// String com o total de alunos que deverao ser processados para exibicao no gauge
Local lConceito		:= .F.			// Flag para indicar se o criterio de avaliacao eh por conceito
Local nTamAtv		:= TamSX3("JDC_ATIVID")[1]		// Tamanho do campo de codigo da atividade
Local nTamPeso		:= TamSX3("JDA_PESO")[1]		// Tamanho do campo peso
Local nDecPeso		:= TamSX3("JDA_PESO")[2]		// Decimais do campo peso
Local nTamNota		:= TamSX3("JDC_NOTA")[1]		// Tamanho do campo nota
Local nDecNota		:= TamSX3("JDC_NOTA")[2]		// Decimais do campo nota
Local nTamComp		:= TamSX3("JDC_COMPAR")[1]		// Tamanho do flag de compareceu?
Local lExistJDA		:= JDA->( FieldPos( "JDA_EXASUB" ) # 0 )			// Flag para indicar se existe o campo Exame Substitui na atividade
Local nTamExSub   	:= if( lExistJDA, TamSX3("JDA_EXASUB")[1], 0 )		// Tamanho do campo Exame Substitui
Local lTodosApos    := .F.
Local lTemFalta	    := .F.
LOCAL aArea         := GetArea()

Default lWeb    := .F.

nTotAlu := len( aDados )

if ! lWeb               
	ProcRegua( nTotAlu )
endif	

cTotAlu := AllTrim(Str(nTotAlu))

// Loop principal de alunos
for n1 := 1 to nTotAlu

	if ! lWeb
		// Calculando media do aluno
		IncProc( STR0005 + AllTrim(Str(n1)) + "/" + cTotAlu )
	endif	

	cNumRA		:= aDados[n1,1]		// Deixa o RA numa variavel mnemonica porque acessar do array dificulta a compreensao do fonte
	lForceAMG	:= if( len( aDados[n1] ) > 2, aDados[n1,3], .F. )
	nPosReg		:= 0
	lAlter		:= .F.
	lExame		:= .F.
	lExaSub		:= .F.
	nExame		:= 0
	aMedia		:= {}
	nTotDis		:= len( aDados[n1,2] )
	cAvaEx		:= ""
	
	// Loop das disciplinas do aluno
	for n2 := 1 to nTotDis
		
		aNotas := {}
				
		// Deixa os dados em variaveis mnemonicas porque acessar do array dificulta a compreensao do fonte
		cCodCur		 := aDados[n1,2,n2,1]
		cPerLet		 := aDados[n1,2,n2,2]
		cHabilitacao := aDados[n1,2,n2,3]
		cTurma 	 	 := aDados[n1,2,n2,4]
		cDiscip		 := aDados[n1,2,n2,5]
		lOutraT		 := aDados[n1,2,n2,6]

		// Verifica se Houve Transferencia de Curso
		cQuery := "SELECT JCS_NUMREQ, JCS_CURPAD, JCS_CURSO, JCS_SERIE "
		cQuery += "FROM "+ RetSQLName("JBH")+" JBH, "+ RetSQLName("JCS")+" JCS "
		cQuery += "WHERE JBH_FILIAL = '"+xFilial("JBH")+"' "
		cQuery += "  AND JCS_FILIAL = '"+xFilial("JCS")+"' "
		cQuery += "  AND JBH_CODIDE = '"+cNumRA+"' "
		cQuery += "  AND JBH_TIPO   = '000016' "
		cQuery += "  AND JBH_NUM    = JCS_NUMREQ "
		cQuery += "  AND JCS_CURSO  = '"+cCodCur+"' "
		cQuery += "  AND JCS_SERIE  = '"+cPerLet+"' "
		cQuery += "  AND JBH.D_E_L_E_T_ = ' ' "
		cQuery += "  AND JCS.D_E_L_E_T_ = ' ' "
		
			
		dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb1, .F., .F. )
		If (cArqTrb1)->(!EOF())
			(cArqTrb1)->(DbClosearea())
			RestArea(aArea)
			loop
		EndIf
		
		// Localiza ou atualiza buffer de configuracao dos cursos e disciplinas
		// Os dados em buffer sao utilizados em outras funcoes que participam do calculo da media.
		if ( nCfgCur := aScan( aCfgCur, {|x| x[1]+x[2]+x[3] == cCodCur+cPerLet+cHabilitacao } ) ) == 0
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabilitacao ) )
			aAdd( aCfgCur, { cCodCur, cPerLet, cHabilitacao, JAR->JAR_EXAME, JAR->JAR_FALTAS, JAR->JAR_FRQMIN, JAR->JAR_MEDEXA, JAR->JAR_MEDAPR, JAR->JAR_NOTMIN } )
			nCfgCur := len( aCfgCur )
		endif
		
		if ( nCfgDis := aScan( aCfgDis, {|x| x[1]+x[2]+x[3]+x[4] == cCodCur+cPerLet+cHabilitacao+cDiscip } ) ) == 0
			JAS->( dbSetOrder(2) )
			JAS->( dbSeek( xFilial("JAS")+cCodCur+cPerLet+cHabilitacao+cDiscip ) )
			aAdd( aCfgDis, { cCodCur, cPerLet, cHabilitacao, cDiscip, JAS->JAS_FRQMIN, JAS->JAS_TIPNOT, JAS->JAS_AMG_ } )
			nCfgDis := len( aCfgDis )
		endif
	
		// Ponto de entrada para substituir o cแlculo padrao da media
		if ExistBlock( "A290CMED" )
			ExecBlock( "A290CMED", .F., .F. ,{ cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, {cNumRA, if(lOutraT, "2","1" )}, if( aCfgDis[nCfgDis,6] == "1", "4","1" ), IsBlind(), 3, aCfgCur[nCfgCur,5] == "2" } )
			loop
		endif

		// AC290CMA verifica se possui todas as notas para calcular a media
		lTemFalta  := AcTemFalt(cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip)
		lTodosApos := ACIsMed(cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, aCfgDis[nCfgDis,6])
		
		if !lTodosApos .and. !lTemFalta
			// Se nao possui todas as notas, atualiza a JC7 com media antes do exame = 0, media final = 0 e situa็ใo = cursando.
			// A funcao ACSetMed retorna .T. se promoveu alteracao na base e .F. se as medias e situacao ja estavam com os valores desejados
			// assim, o calculo da AMG so precisara ser refeito caso alguma media de disciplina com AMG tenha sido alterada.
			// ACSetMed( cNumRA, cCodCur, cPerLet, cTurma, cDiscip, lOutraT, nMedAnt, nMedFim, cSituac, cMedCon )
			lAlter := ( ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, 0, 0, "1", "" ) .and. aCfgDis[nCfgDis,7] == "1" ) .or. lAlter
		else
			               
			// Verifica se o periodo letivo atual estah configurado como criterio de avaliacao igual a conceito (JAR_CRIAVA) 
			lConceito := AcaIsConce( cCodCur, cPerLet, cHabilitacao )				
			
			cQuery := "select JBS_CODAVA, JBQ_PESO, JBS_NOTA, JBS_COMPAR, JDC_ATIVID, JDA_PESO, JDC_NOTA, JDC_COMPAR, JBQ_TIPO, JBQ_EXASUB, "+if( JDA->( FieldPos( "JDA_EXASUB" ) ) == 0, "'2' JDA_EXASUB ", "JDA_EXASUB " )
			cQuery += "  from "
			cQuery +=         RetSQLName("JBQ")+" JBQ, "
			cQuery +=         RetSQLName("JBS")+" JBS left join ("
			cQuery += "       select JDC_CODAVA, JDC_ATIVID, JDA_PESO, JDC_NOTA, JDC_COMPAR, "+if( JDA->( FieldPos( "JDA_EXASUB" ) ) == 0, "'2' JDA_EXASUB ", "JDA_EXASUB " )
			cQuery += "         from "
			cQuery +=                RetSQLName("JDA")+" JDA, "
			cQuery +=                RetSQLName("JDC")+" JDC "
			cQuery += "        where JDA_FILIAL = '"+xFilial("JDA")+"' "
			cQuery += "          and JDC_FILIAL = '"+xFilial("JDC")+"' "
			cQuery += "          and JDC_NUMRA  = '"+cNumRA +"' "
			cQuery += "          and JDA_CODCUR = '"+cCodCur+"' "
			cQuery += "          and JDC_CODCUR = '"+cCodCur+"' "
			cQuery += "          and JDA_PERLET = '"+cPerLet+"' "
			cQuery += "          and JDC_PERLET = '"+cPerLet+"' "
			cQuery += "			 and JDA_HABILI = '"+cHabilitacao+"' "
			cQuery += "			 and JDC_HABILI = '"+cHabilitacao+"' "
			cQuery += "          and JDA_TURMA  = '"+cTurma +"' "
			cQuery += "          and JDC_TURMA  = '"+cTurma +"' "
			cQuery += "          and JDA_CODDIS = '"+cDiscip+"' "
			cQuery += "          and JDC_CODDIS = '"+cDiscip+"' "
			cQuery += "          and JDA_CODCUR = JDC_CODCUR "
			cQuery += "          and JDA_PERLET = JDC_PERLET "
			cQuery += "          and JDA_TURMA  = JDC_TURMA  "
			cQuery += "          and JDA_CODDIS = JDC_CODDIS "
			cQuery += "          and JDA_CODAVA = JDC_CODAVA "
			cQuery += "          and JDA_ATIVID = JDC_ATIVID "
			cQuery += "          and JDA.D_E_L_E_T_ = ' ' "
			cQuery += "          and JDC.D_E_L_E_T_ = ' ' ) JDC on "
			cQuery += "       JBS_CODAVA = JDC_CODAVA "
			cQuery += " where JBQ_FILIAL = '"+xFilial("JBQ")+"' "
			cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' "
			cQuery += "   and JBS_NUMRA  = '"+cNumRA +"' "
			cQuery += "   and JBQ_CODCUR = '"+cCodCur+"' "
			cQuery += "   and JBS_CODCUR = '"+cCodCur+"' "
			cQuery += "   and JBQ_PERLET = '"+cPerLet+"' "
			cQuery += "   and JBS_PERLET = '"+cPerLet+"' "
			cQuery += "   and JBQ_HABILI = '"+cHabilitacao+"' "
			cQuery += "   and JBS_HABILI = '"+cHabilitacao+"' "
			cQuery += "   and JBS_TURMA  = '"+cTurma +"' "
			cQuery += "   and JBS_CODDIS = '"+cDiscip+"' "
			cQuery += "   and JBQ_CODCUR = JBS_CODCUR "
			cQuery += "   and JBQ_PERLET = JBS_PERLET "
			cQuery += "   and JBQ_CODAVA = JBS_CODAVA "
			cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
			cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
			cQuery += " order by JBS_CODAVA, JDC_ATIVID "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			// Setta os tamanhos dos campos que podem retornar valor nulo
			TCSetField( cArqTrb, "JDC_ATIVID", "C", nTamAtv , 0        )
			TCSetField( cArqTrb, "JDA_PESO"  , "N", nTamPeso, nDecPeso )
			TCSetField( cArqTrb, "JDC_NOTA"  , "N", nTamNota,          )
			TCSetField( cArqTrb, "JDC_COMPAR", "C", nTamComp, 0        )
			If lExistJDA
				TCSetField( cArqTrb, "JDA_EXASUB", "C", nTamExSub, 0 )
			EndIf	
            
			// Acumula as notas e pesos no array aNotas
			do while (cArqTrb)->( !eof() )

				lExame	:= ( (cArqTrb)->JBQ_TIPO == "2" )
				lCompEx	:= lExame .And. (cArqTrb)->JBS_COMPAR <> "2"
				lExaSub	:= lExaSub .or. (cArqTrb)->JBQ_EXASUB == "1"		
								
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Quando eh exame e o aluno compareceu, apenas guarda as informacoes em variaveis e nao gera o array aNotas ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if lExame .and. lCompEx
					nExame := (cArqTrb)->JBS_NOTA
					(cArqTrb)->( dbSkip() )
					loop           
				elseif lExame		// Se o aluno nao compareceu, guarda o codigo da avaliacao de exame
					cAvaEx := (cArqTrb)->JBS_CODAVA
				endif

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Se nao for uma avaliacao exame entao adiciona a avaliacao, peso, nota, compareceu? e exame substitui? no array de notas. ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if !lExame
					cCodAva	:= (cArqTrb)->JBS_CODAVA				
					(cArqTrb)->( aAdd( aNotas, { JBS_CODAVA, JBQ_PESO, JBS_NOTA, JBS_COMPAR, JBQ_EXASUB, {} } ) )
					while (cArqTrb)->( !eof()  .and. JBS_CODAVA == cCodAva )
						if !Empty( (cArqTrb)->JDC_ATIVID  )
							lExaSub	:= lExaSub .or. (cArqTrb)->JDA_EXASUB == "1"
							(cArqTrb)->( aAdd( aNotas[len(aNotas),6], { JDC_ATIVID, JDA_PESO, JDC_NOTA, JDC_COMPAR, JDA_EXASUB } ) )
						endif
						(cArqTrb)->( dbSkip() )
					end                         
				else                  
					(cArqTrb)->( dbSkip() )
				endif

			enddo          

			// Se deve tratar substituicao de nota
			if lExaSub .and. lExame
				// Define a substituicao de notas pelo exame
				// ACDefSub( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, cTipoExa, lSubAva, lCompEx, lConceito )
				// ExpA1[1] : Media antes do exame
				// ExpA1[2] : Media final
				aMedia := ACDefSub( cCodCur, cPerLet, cHabilitacao, aNotas, @lExame, @nExame, aCfgCur[nCfgCur,4], @lSubAva, lCompEx, lConceito )
			else
				// Define a media e situacao final
				// ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, lCompEx, lConceito )
				// ExpA1[1] : Media antes do exame
				// ExpA1[2] : Media final
				aMedia := ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, lCompEx, lConceito )
			endif
		
			// Obtem o percentual de frequencia do aluno na disciplina                    	
			// ACGetFreq( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, lDiscip, nFrqMin, aAulas )
			// aRet[1] - Quantidade de aulas
			// aRet[2] - Frequencia minima exigida
			// aRet[3] - Quantidade de faltas do aluno
			// aRet[4] - Percentual de frequencia do aluno
			aFreq := ACGetFreq( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, aCfgCur[nCfgCur,5] == "1", if( aCfgCur[nCfgCur,5] == "1", aCfgDis[nCfgDis,5], aCfgCur[nCfgCur,6] ), @aNumAulas )
                            
			// Obtem a situacao final do aluno, a partir da media e frequencia calculados, independente da avaliacao de exame
			// ACDefSitD( nMedia, nFreq, nFrqMin, lExame, nMedApr, nMedExa, nNotaMin, cTipAva, cTipExa, lSubAva )     
			cSituac := ACDefSitD( aMedia[1], aFreq[4], aFreq[2], .F., aCfgCur[nCfgCur,8], aCfgCur[nCfgCur,8], aCfgCur[nCfgCur,9], aCfgDis[nCfgDis,6], aCfgCur[nCfgCur,4], .F., lTodosApos )
		             
			// Se for avaliacao de exame ou se o exame substituiu alguma avaliacao regular e o aluno estah aprovado sem considerar 
			// a avaliacao de exame, entao exclui a avaliacao de exame 
			if (lExame .or. lSubAva) .and. cSituac == "2"
			            
				// Exclui a avaliacao de exame da disciplina do aluno atual, caso o mesmo esteja aprovado (situacao = 2) na disciplina.
				ACDelExa( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, cAvaEx, @lExame, @nExame )
			
			else

				// Se compareceu no exame utiliza media de aprovacao no exame (JAR_MEDEXA), caso contrario usa 
				// media de aprovacao no periodo letivo (JAR_MEDAPR)
				nMediaExa := iif( lExame .and. lCompEx, aCfgCur[nCfgCur,7], aCfgCur[nCfgCur,8] )
	
				// Obtem a situacao final do aluno, a partir da media e frequencia calculados
				// ACDefSitD( nMedia, nFreq, nFrqMin, lExame, nMedApr, nMedExa, nNotaMin, cTipAva, cTipExa, lSubAva )     
				cSituac := ACDefSitD( aMedia[if(lExame,2,1)], aFreq[4], aFreq[2], lExame, aCfgCur[nCfgCur,8], nMediaExa, aCfgCur[nCfgCur,9], aCfgDis[nCfgDis,6], aCfgCur[nCfgCur,4], lSubAva, lTodosApos )

			endif
			
			// Atualiza media antes do exame, media final e situacao na JC7.
			// ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, nMedAnt, nMedFim, cSituac, cMedCon )
			lAlter := ( ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, aMedia[1], aMedia[2], cSituac, aMedia[3], lTodosApos ) .and. aCfgDis[nCfgDis,7] == "1" ) .or. lAlter
	   	
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea( cAlias )
		endif
		
		// Verifica se eh uma disciplina regular e, caso seja, guarda a posicao do array para calculo da AMG
		if nPosReg == 0 .and. ACGetSitDi( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT ) == "010"
			nPosReg := n2
		endif
		(cArqTrb1)->( dbCloseArea() )		
	next n2
	
	// So executa o calculo da AMG se o aluno possui alguma disciplina regular no recalculo pois a AMG so aplica-se
	// a disciplinas regulares. E tambem so ira calcular caso alguma disciplina participante da AMG tenha sido afetada.
	if ( lAlter .or. lForceAMG ) .and. nPosReg > 0
		nCfgCur := aScan( aCfgCur, {|x| x[1]+x[2]+x[3] == aDados[n1,2,nPosReg,1]+aDados[n1,2,nPosReg,2]+aDados[n1,2,nPosReg,3] } )
		// ACDefAMG( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, nMedApr, nMedExa )
		ACDefAMG( cNumRA, aDados[n1,2,nPosReg,1], aDados[n1,2,nPosReg,2], aDados[n1,2,nPosReg,3], aDados[n1,2,nPosReg,4], aCfgCur[nCfgCur,9], aCfgCur[nCfgCur,8] )
	endif        
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCalcula media para componentesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if TCCanOpen( RetSqlName('JI6') ) // verificar se a tabela existe no banco [-componentes curriculares-]		
    	ACMedPai( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, "", "", "", "" ) 
    endif
next n1

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDefAMG  บAutor  ณRafael Rodrigues    บ Data ณ 27/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua o calculo da AMG.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: RA do aluno                                          บฑฑ
ฑฑบ          ณExpC2: Curso Vigente                                        บฑฑ
ฑฑบ          ณExpC3: Periodo Letivo                                       บฑฑ
ฑฑบ          ณExpC4: Habilitacao                                          บฑฑ
ฑฑบ          ณExpC5: Turma                                                บฑฑ
ฑฑบ          ณExpN6: Media de aprovacao direta                            บฑฑ
ฑฑบ          ณExpN7: Media de aprovacao no exame                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณVoid                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDefAMG( cNumRA, cCodCur, cPerlet, cHabilitacao, cTurma, nMedApr, nMedExa )
Local cAlias	:= Alias()				// Guarda a area de trabalho atual
Local cQuery							// Expressao da query
Local cArqTrb	:= CriaTrab(,.F.)		// Nome de arquivo de trabalho para a query
Local lCalcAMG	:= .T.					// Flag se deve ser calculada a AMG
Local nAMG		:= 0					// Controlador da somatoria para calculo da AMG
Local nQtd		:= 0					// Contador de disciplinas par ao calculo da AMG
Local aDiscBen	:= {}					// Array das disciplinas beneficiadas pela AMG
Local nDisBen  	:= 0					// Total de disciplinas beneficiadas
Local lACAA290a 	:= ExistBlock("ACAA290a")
Local lACDefAMG 	:= ExistBlock("ACDefAMG")

if lACDefAMG
	ExecBlock( "ACDefAMG", .F., .F., { cNumRA, cCodCur, cPerlet, cHabilitacao, cTurma } )
	Return
endif

// Verifica se todas as disciplinas com AMG estao com as medias apontadas
// A forma mais facil eh conferir se existe alguma disciplina com JC7_SITUAC = 1 (cursando),
// pois quando todas as notas regulares foram apontadas, a situacao fica como aprovado, reprovado ou exame.
cQuery := "select distinct JC7_DISCIP, JC7_MEDANT, JC7_MEDFIM, JC7_SITUAC, JC7_MEDCON, '2' JC7_OUTRAT "
cQuery += "  from "
cQuery += RetSQLName( "JC7" )+" JC7, "
cQuery += RetSQLName( "JAS" )+" JAS "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA +"' "
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_PERLET = '"+cPerLet+"' "                               
cQuery += "   and JC7_HABILI = '"+cHabilitacao+"' "
cQuery += "   and JC7_TURMA  = '"+cTurma +"' "
cQuery += "   and JC7_SITDIS = '010' "
cQuery += "   and JC7_CODCUR = JAS_CODCUR "
cQuery += "   and JC7_PERLET = JAS_PERLET "
cQuery += "   and JC7_DISCIP = JAS_CODDIS "
cQuery += "   and JC7_SITUAC between '1' and '6' "
cQuery += "   and JC7_OUTCUR = ' ' "
cQuery += "   and JAS_AMG_   = '1' "
cQuery += "   and JAS.D_E_L_E_T_ = ' ' "
cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
cQuery += " union "
cQuery += "select distinct JC7_DISCIP, JC7_MEDANT, JC7_MEDFIM, JC7_SITUAC, JC7_MEDCON,  '1' JC7_OUTRAT "
cQuery += "  from "
cQuery += RetSQLName( "JC7" )+" JC7, "
cQuery += RetSQLName( "JAS" )+" JAS "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA +"' "
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
cQuery += "   and JC7_HABILI = '"+cHabilitacao+"' "
cQuery += "   and JC7_TURMA  = '"+cTurma +"' "
cQuery += "   and JC7_SITDIS = '010' "
cQuery += "   and JC7_OUTCUR = JAS_CODCUR "
cQuery += "   and JC7_OUTPER = JAS_PERLET "
cQuery += "   and JC7_DISCIP = JAS_CODDIS "
cQuery += "   and JC7_SITUAC between '1' and '6' "
cQuery += "   and JC7_OUTCUR <> ' ' "
cQuery += "   and JAS_AMG_   = '1' "
cQuery += "   and JAS.D_E_L_E_T_ = ' ' "
cQuery += "   and JC7.D_E_L_E_T_ = ' ' "

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
while lCalcAMG .and. (cArqTrb)->( !eof() )
	lCalcAMG := lCalcAMG .and. (cArqTrb)->JC7_SITUAC <> "1"
	
	nAMG += (cArqTrb)->JC7_MEDANT
	nQtd++
	
	// Se a media antes do exame eh insuficiente para aprovacao direta, mas eh maior que a media de aprovacao no exame,
	// entao esta disciplina eh passivel de receber o beneficio da AMG.
	if (cArqTrb)->JC7_MEDANT < nMedApr .and. (cArqTrb)->JC7_MEDANT >= nMedExa .and. (cArqTrb)->JC7_SITUAC$"2356"	//2-Aprovado;3-Repr.Nota;5-Repr.Exame;6-Exame
		(cArqTrb)->( aAdd( aDiscBen, { JC7_DISCIP, JC7_OUTRAT == "1", JC7_MEDANT, JC7_MEDFIM, JC7_MEDCON } ) )
	endif
	
	(cArqTrb)->( dbSkip() )
end

if !lCalcAMG
	nAMG := 0
else
	nAMG := nAMG / nQtd
	if lACAA290a	// Ponto de entrada de arredondamento
		nAMG := U_ACAA290A( nAMG, cCodCur, cPerLet, .T. ) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media (.T.) ou de nota (.F.).
	endif
endif

// Atualiza a AMG como 0 nas disciplinas que NAO fazem parte da AMG.
// isto eh necessario para atender a mudancas na configuracao do curso, onde as disciplinas que possuem AMG
// podem passar a nao ter mais AMG.
ACSetAMG( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, 0, .F. )

// Atualiza a AMG nas disciplinas que FAZEM parte da AMG
ACSetAMG( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, nAMG, .T. )

// Se a AMG supera a media de aprovacao, aplica o beneficio ao aluno
if nAMG >= nMedApr          
	nDisBen := len(aDiscBen)
	for nQtd := 1 to nDisBen
		// ACSetMed( cNumRA, cCodCur, cPerLet, cTurma, cDiscip, lOutraT, nMedAnt, nMedFim, cSituac, cMedCon )
		ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, aDiscBen[nQtd,1], aDiscBen[nQtd,2], aDiscBen[nQtd,3], aDiscBen[nQtd,4], '2', aDiscBen[nQtd,5] )
	next nQtd

	// Elimina os apontamentos de exame eventualmente existenstes para as disciplinas beneficiadas.
	if nDisBen > 0
		ACExcExame( cNumRA, cCodCur, cHabilitacao, cPerLet, cTurma, aDiscBen )
	endif	
endif

(cArqTrb)->( dbCloseArea() )
dbSelectArea( cAlias )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACIsMed   บAutor  ณRafael Rodrigues    บ Data ณ 21/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se ja existem todos os apontamentos para este alunoบฑฑ
ฑฑบ          ณna disciplina informada. Se existe, ja pode calcular a mediaบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: RA do aluno                                          บฑฑ
ฑฑบ          ณExpC2: Curso Vigente                                        บฑฑ
ฑฑบ          ณExpC3: Periodo Letivo                                       บฑฑ
ฑฑบ          ณExpC4: Habilitacao                                          บฑฑ
ฑฑบ          ณExpC5: Turma                                                บฑฑ
ฑฑบ          ณExpC6: Disciplina                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1: Indica se existem todos os apontamentos (.T.) ou nao บฑฑ
ฑฑบ          ณ       (.F.) para o aluno na disciplina indicada            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACIsMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, cTipo )
Local cAlias	:= Alias()			// Guarda a area de trabalho atual
Local lRet		:= .F.				// Variavel de retorno
Local cArqTrb	:= CriaTrab(,.F.)	// Nome para arquivo de trabalho
Local cQuery						// Expressao da query
Local nTotAva 	:= 0
Local cDtMatr	:= ""
Local lRedDivisor := .F. 	//Permite a utilizacao do conceito "Redutor de Divisor".
							//O "Redutor de Divisor" eh aplicado para que nao sejam consideradas no calculo da media
							//final da disciplina, as avaliacoes concluidas antes da transferencia do aluno.

//Verifica se para este aluno e disciplina permite aplicar o conceito "Redutor de Divisor" 
if JA2->(FieldPos("JA2_REDDIV") ) > 0 .and. JAS->(FieldPos("JAS_REDDIV") ) > 0
	lRedDivisor := Posicione("JAS", 2, xFilial("JAS")+cCodCur+cPerLet+cHabilitacao+cDiscip, "JAS_REDDIV") == "1"
	lRedDivisor := lRedDivisor .and. Posicione("JA2", 1, xFilial("JA2")+cNumRA, "JA2_REDDIV") == "1"
endif

cQuery := "select JBQ.JBQ_CODAVA, JBQ.JBQ_DATA2 "
cQuery += "  from "+RetSQLName("JBQ")+" JBQ "
cQuery += " where JBQ_FILIAL = '"+xFilial("JBQ")+"' "
cQuery += "   and JBQ_CODCUR = '"+cCodCur+"' "
cQuery += "   and JBQ_PERLET = '"+cPerLet+"' "
cQuery += "   and JBQ_HABILI = '"+cHabilitacao+"' "
if cTipo == "1"
	cQuery += "   and JBQ_TIPO = '4' "
else
	cQuery += "   and JBQ_TIPO in ('1','3') "
endif
cQuery += "   and JBQ_CODAVA not in "
cQuery += "     ( select JBS_CODAVA "
cQuery += "         from "+RetSQLName("JBS")+" JBS "
cQuery += "        where JBS_FILIAL = '"+xFilial("JBS")+"' "
cQuery += "          and JBS_NUMRA  = '"+cNumRA+"' "
cQuery += "          and JBS_CODCUR = JBQ_CODCUR "
cQuery += "          and JBS_PERLET = JBQ_PERLET "
cQuery += "          and JBS_HABILI = JBQ_HABILI "
cQuery += "          and JBS_TURMA  = '"+cTurma+"' "
cQuery += "          and JBS_CODDIS = '"+cDiscip+"' "
cQuery += "          and JBS_CODAVA = JBQ_CODAVA "
cQuery += "          and D_E_L_E_T_ != '*' ) "
cQuery += "   and D_E_L_E_T_ != '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

(cArqTrb)->( dbGoTop() )
count to nTotAva

if nTotAva > 0
	if lRedDivisor //Aplicar o conceito "Redutor de Divisor"
		cDtMatr := AcDtMatr(cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma)
		while (cArqTrb)->( !EoF() )
			if cDtMatr > (cArqTrb)->JBQ_DATA2
				lRet := .T.
			else
				lRet := .F.
				Exit
			endif
			(cArqTrb)->( dbSkip() )
		end
	else
		lRet := .F.
	endif
else
	lRet := .T. //Apontado nota para todas as avaliacoes
endif

(cArqTrb)->( dbCloseArea() )
dbSelectArea( cAlias )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACSetMed  บAutor  ณRafael Rodrigues    บ Data ณ 21/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza a JC7 com a media e situacao indicadas             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 : RA do aluno                                         บฑฑ
ฑฑบ          ณExpC2 : Curso Vigente                                       บฑฑ
ฑฑบ          ณExpC3 : Periodo Letivo                                      บฑฑ
ฑฑบ          ณExpC4 : Habilitacao                                         บฑฑ
ฑฑบ          ณExpC5 : Turma                                               บฑฑ
ฑฑบ          ณExpC6 : Disciplina                                          บฑฑ
ฑฑบ          ณExpL7 : Flag de aluno de outra turma                        บฑฑ
ฑฑบ          ณ       .T. = Outra turma; .F. = Regular                     บฑฑ
ฑฑบ          ณExpN8 : Media Antes do Exame                                บฑฑ
ฑฑบ          ณExpN9 : Media Final                                         บฑฑ
ฑฑบ          ณExpC10: Situacao Final                                      บฑฑ
ฑฑบ          ณExpC11: Media em conceito                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณVoid                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, nMedAnt, nMedFim, cSituac, cMedCon, lGravaMed )
Local cAlias	:= Alias()
Local cQuery
Local cArqTrb	:= CriaTrab(,.F.)
Local lRet

Default lGravaMed := .T.

// Primeiro verifica se serแ necessario alterar alguma informacao.
cQuery := "select count(JC7.R_E_C_N_O_) QUANT "
cQuery += "  from "+RetSQLName("JC7")+" JC7 "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
cQuery += "   and JC7_SITUAC not in ('7','9','A','B') "
cQuery += "   and JC7_"+if( lOutraT, "OUTCUR", "CODCUR" )+" = '"+cCodCur+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTPER", "PERLET" )+" = '"+cPerLet+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTHAB", "HABILI" )+" = '"+cHabilitacao+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTTUR", "TURMA " )+" = '"+cTurma+"' "
cQuery += if( !lOutraT, "   and JC7_OUTCUR = ' ' ", "" )
cQuery += "   and ( JC7_MEDANT <> "+Alltrim(Str(nMedAnt))
cQuery += "      or JC7_MEDFIM <> "+Alltrim(Str(nMedFim))
cQuery += "      or JC7_MEDCON <> '"+cMedCon+"' "
cQuery += "      or JC7_SITUAC <> '"+cSituac+"' ) "
cQuery += "   and D_E_L_E_T_ = ' '"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
lRet := (cArqTrb)->QUANT > 0

(cArqTrb)->( dbCloseArea() )

// Se for necessแria alguma atualizacao, entao efetua a gravacao.
// Esta tatica foi adotada para que so seja feita interacao de gravacao na base quando necessario
// Alem disso, o calculo da AMG so sera necessario quando ocorrer alteracao em alguma disciplina
if lRet
	cQuery := "update "+RetSQLName("JC7")
	cQuery += "   set "
	if lGravaMed 
		cQuery += "		  JC7_MEDANT = "+Alltrim(Str(nMedAnt))+", "
		cQuery += "       JC7_MEDFIM = "+Alltrim(Str(nMedFim))+", "
		cQuery += "       JC7_MEDCON = '"+cMedCon+"', "
	endif
	cQuery += "       JC7_SITUAC = '"+cSituac+"' "
	cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
	cQuery += "   and JC7_SITUAC not in ('7','9','A','B') "
	cQuery += "   and JC7_"+if( lOutraT, "OUTCUR", "CODCUR" )+" = '"+cCodCur+"' "
	cQuery += "   and JC7_"+if( lOutraT, "OUTPER", "PERLET" )+" = '"+cPerLet+"' "
	cQuery += "   and JC7_"+if( lOutraT, "OUTHAB", "HABILI" )+" = '"+cHabilitacao+"' "
	cQuery += "   and JC7_"+if( lOutraT, "OUTTUR", "TURMA " )+" = '"+cTurma+"' "
	cQuery += if( !lOutraT, "   and JC7_OUTCUR = ' ' ", "" )
	cQuery += "   and D_E_L_E_T_ = ' '"

	TCSQLExec( cQuery )
endif

// Reestabelece o alias anterior
dbSelectArea( cAlias )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACSetAMG  บAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza a JC7 com a AMG indicada                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: RA do aluno                                          บฑฑ
ฑฑบ          ณExpC2: Curso Vigente                                        บฑฑ
ฑฑบ          ณExpC3: Periodo Letivo                                       บฑฑ
ฑฑบ          ณExpC4: Habilitacao                                          บฑฑ
ฑฑบ          ณExpC5: Turma                                                บฑฑ
ฑฑบ          ณExpN6: AMG do aluno                                         บฑฑ
ฑฑบ          ณExpL7: Flag se eh disciplinas com AMG ou sem AMG            บฑฑ
ฑฑบ          ณ       .T. = Disciplinas que compoe a AMG                   บฑฑ
ฑฑบ          ณ       .F. = Disciplinas que nao compoe a AMG               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณVoid                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACSetAMG( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, nAMG, lDisAMG )
Local cQuery

cQuery := "update "+RetSQLName("JC7")
cQuery += "   set JC7_AMG    = "+Alltrim(Str(nAMG))+" "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JC7_DISCIP in ( select JAS_CODDIS "
cQuery += "                         from "+RetSQLName("JAS")+" JAS "
cQuery += "                        where JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "                          and JAS_CODCUR = '"+cCodCur+"' "
cQuery += "                          and JAS_PERLET = '"+cPerLet+"' "
cQuery += "                          and JAS_HABILI = '"+cHabilitacao+"' "
if lDisAMG
	cQuery += "                      and JAS_AMG_ = '1' "
else
	cQuery += "                      and JAS_AMG_ <> '1' "
endif
cQuery += "                          and JAS.D_E_L_E_T_ = ' ' )"
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
cQuery += "   and JC7_HABILI = '"+cHabilitacao+"' "
cQuery += "   and JC7_TURMA  = '"+cTurma+"' "
cQuery += "   and JC7_SITDIS = '010' "
cQuery += "   and D_E_L_E_T_ = ' '"

TCSQLExec( cQuery )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGetSitDiบAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica na JC7 a situacao de matricula do aluno na disci-  บฑฑ
ฑฑบ          ณplina. Retorna o valor de JC7_SITDIS.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณA funcao foi criada pois uma disciplina que eh cursada em   บฑฑ
ฑฑบ          ณoutra turma pode ser ainda assim uma disciplina regular, e  บฑฑ
ฑฑบ          ณdeve ser considerada no calculo da AMG do aluno.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: RA do aluno                                          บฑฑ
ฑฑบ          ณExpC2: Curso Vigente   (JC7_OUTCUR, caso ExpL7 seja .T.)    บฑฑ
ฑฑบ          ณExpC3: Periodo Letivo  (JC7_OUTPER, caso ExpL7 seja .T.)    บฑฑ
ฑฑบ          ณExpC4: Habilitacao     (JC7_OUTHAB, caso ExpL7 seja .T.)    บฑฑ
ฑฑบ          ณExpC5: Turma           (JC7_OUTTUR, caso ExpL7 seja .T.)    บฑฑ
ฑฑบ          ณExpC6: Disciplina                                           บฑฑ
ฑฑบ          ณExpL7: Flag de aluno de outra turma                         บฑฑ
ฑฑบ          ณ       .T. = Outra turma; .F. = Regular                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณCaractere, com o codigo de situacao da disciplina JC7_SITDISบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da Media e AMG                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGetSitDi( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT )
Local cRet		:= ""						// Variavel de retorno
Local cQuery								// Expressao da query
Local cArqTrb	:= CriaTrab(,.F.)			// Alias temporario para a query
Local cAlias    := Alias()					// Alias antes da chamada da rotina

cQuery := "select distinct JC7_SITDIS, JC7.R_E_C_N_O_ "
cQuery += "  from "
cQuery += RetSQLName( "JC7" )+" JC7 "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTCUR", "CODCUR" )+" = '"+cCodCur+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTPER", "PERLET" )+" = '"+cPerLet+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTHAB", "HABILI" )+" = '"+cHabilitacao+"' "
cQuery += "   and JC7_"+if( lOutraT, "OUTTUR", "TURMA " )+" = '"+cTurma+"' "
cQuery += if( !lOutraT, "   and JC7_OUTCUR = ' ' ", "" )
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery += " order by R_E_C_N_O_ "

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
(cArqTrb)->( dbEval( {|| cRet := if( JC7_SITDIS $ "010/001/002/006" .and. !(cRet $ "010/001/002/006"), JC7_SITDIS, cRet ) } ) )

(cArqTrb)->( dbCloseArea() )

dbSelectArea( cAlias )

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDefSub  บAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDefine a nota a ser substituida pelo exame.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 : Curso vigente de apontamento                        บฑฑ
ฑฑบ          ณExpC2 : Periodo letivo de apontamento                       บฑฑ
ฑฑบ          ณExpC3 : Habilitacao de apontamento                          บฑฑ
ฑฑบ          ณExpL4 : Flag se houve apontamento de exame                  บฑฑ
ฑฑบ          ณExpA5 : Array com todas as notas do aluno na disciplina     บฑฑ
ฑฑบ          ณExpN6 : Nota do aluno no Exame                              บฑฑ
ฑฑบ          ณExpN7 : Tipo de exame do curso                              บฑฑ
ฑฑบ          ณ        1 - Exame                                           บฑฑ
ฑฑบ          ณ        2 - Nenhum                                          บฑฑ
ฑฑบ          ณ        3 - Substitutiva                                    บฑฑ
ฑฑบ          ณExpL8 : Flag para indicar se teve alguma avaliacao ou       บฑฑ
ฑฑบ          ณ        atividade que foi substituida pela nota do exame.   บฑฑ
ฑฑบ          ณExpL9 : Flag para indicar se o aluno compareceu na avaliacaoบฑฑ
ฑฑบ          ณ        de exame.                                           บฑฑ
ฑฑบ          ณExpL10: Flag para indicar se o criterio de avaliacao eh por บฑฑ
ฑฑบ          ณ        conceito.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray, informando a media e situacao final do aluno         บฑฑ
ฑฑบ          ณExpA1[1] : Media antes do exame                             บฑฑ
ฑฑบ          ณExpA1[2] : Media final                                      บฑฑ
ฑฑบ          ณExpA1[3] : Media conceito                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da media                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDefSub( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, cTipoExa, lSubAva, lCompEx, lConceito )
Local aRet		 := {}		// Controlador de retorno
Local n1,n2 				// Controladores de laco
Local aSimula	 := {}		// Array com todas as simulacoes feitas
Local aNotasTmp				// Array temporario para simulacoes de notas
Local nAvaMin	 := 0		// Controla a menor nota de avaliacao para substituicao
Local nAtvMin1	 := 0		// Controla a menor nota de atividade para substituicao, nivel 1 do array
Local nAtvMin2	 := 0		// Controla a menor nota de atividade para substituicao, nuvel 2 do array
Local nTipoSub   := GetNewPar( "MV_ACEXSUB", 1 )
Local nTotNotas  := 0		// Total de notas para simulacoes
Local nNotasTmp  := 0		// Total de notas do array temporario

Default lSubAva  := .F.

if cTipoExa == "3"		// Substitutiva
	
	if nTipoSub == 2	// Substituicao com a aplicacao de pesos, requer simulacoes
		
		// Grava como primeira simulacao a media com as notas atuais
		aAdd( aSimula, ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, lCompEx, lConceito ) )
	
		// Faz um laco para simular todas as substituicoes possiveis
		nTotNot := len(aNotas)
		for n1 := 1 to nTotNot
		
			// Se possui atividades, simula substituicao das atividades
			if !Empty( aNotas[n1,6] )
			
				// Faz um laco para simular todas as substituicoes de atividades desta avaliacao
				for n2 := 1 to len( aNotas[n1,6] )
				
					if aNotas[n1,6,n2,5] == "1" // Exame substitui = Sim
					
						// Cria um array de notas temporario para substituir a nota
						aNotasTmp := aClone( aNotas )
						aNotasTmp[n1,6,n2,3] := nExame
						
						// Define a media com este conjunto de notas
						// Como o exame esta substituindo (JAR_EXAME == 3), sempre chama com flag de exame desativado
						aAdd( aSimula, ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotasTmp, .F., 0, lCompEx, lConceito ) )
					endif
				next n2
			endif
			
			// Simula substituicao da avaliacao.
			// NOTA: Se as atividades de uma avaliacao estiver com EXASUB = Sim e a propria avaliacao tambem estiver, simula ambas as substituicoes
			if aNotas[n1,5] == "1" // Exame substitui = Sim
			
				// Cria um array de notas temporario para substituir a nota
				aNotasTmp := aClone( aNotas )
				aNotasTmp[n1,3] := nExame
				
				// Define a media com este conjunto de notas
				// Como o exame esta substituindo (JAR_EXAME == 3), sempre chama com flag de exame desativado
				aAdd( aSimula, ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotasTmp, .F., 0, lCompEx, lConceito ) )
			endif
		next n1
			
		// Finalmente, elege a simulacao que traz a melhor media
		aSort( aSimula,,, {|x,y| x[2] > y[2]} )
		aRet := aSimula[1] // A melhor media final ficou em primeiro lugar no array

	else	// Substituicao sem pesos, basta achar a menor nota

		// Cria um array de notas temporario para substituir a nota
		aNotasTmp := aClone( aNotas )
		
		// Laco para identificar a menor nota de avaliacao passivel de substituicao
		nNotasTmp := len( aNotasTmp )
		for n1 := 1 to nNotasTmp
			if aNotasTmp[n1,5] == "1" .and. ( nAvaMin == 0 .or. aNotasTmp[n1,3] < aNotasTmp[nAvaMin,3] )	// Exame substitui = Sim
				nAvaMin := n1
			endif
		next n1
				
		n3 := 0
		// Laco para identificar a menor nota de atividade passivel de substituicao
		for n1 := 1 to nNotasTmp
			if !Empty( aNotasTmp[n1,6] )             
				nNotasTmp := len( aNotasTmp[n1,6] )
				for n2 := 1 to nNotasTmp
					if aNotasTmp[n1,6,n2,5] == "1" .and. ( nAtvMin1 == 0 .or. aNotasTmp[n1,6,n2,3] < aNotasTmp[nAtvMin1,6,nAtvMin2,3] )
						nAtvMin1 := n1
						nAtvMin2 := n2
					endif
				next n2
			endif
		next n1
		
		// Se possui avaliacao passivel de substituicao, a menor nota eh uma avaliacao 
		// ou se nao tem atividade passivel de substituicao, substitui a avaliacao eleita
		if ( ( nAvaMin > 0 .and. nAtvMin1 > 0 .and. aNotasTmp[nAvaMin,3] < aNotasTmp[nAtvMin1,6,nAtvMin2,3] ) .or. ( nAvaMin > 0 .and. nAtvMin1 == 0 ) ) .and. nExame > aNotasTmp[nAvaMin,3]
			aNotasTmp[nAvaMin,3] := nExame
		
		// Se possui atividade passivel de avaliacao, a menor nota eh uma atividade
		// ou se nao tem avaliacao passivel de substituicao, substitui a atividade eleita
		elseif ( ( nAvaMin > 0 .and. nAtvMin1 > 0 .and. aNotasTmp[nAvaMin,3] > aNotasTmp[nAtvMin1,6,nAtvMin2,3] ) .or. ( nAvaMin == 0 .and. nAtvMin1 > 0 ) ) .and. nExame > aNotasTmp[nAtvMin1,6,nAtvMin2,3]
			aNotasTmp[nAtvMin1,6,nAtvMin2,3] := nExame
			
		endif
		
		// Define a media com o array ja alterado, lembrando que pode nao ter sido alterado se a nota do exame nao superou as demais
		// Como o exame esta substituindo (JAR_EXAME == 3), sempre chama com flag de exame desativado
		aRet := ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotasTmp, .F., 0, lCompEx, lConceito )
		           
	endif
    
    // Independente de ter substituido a nota de alguma avaliacao, nao considera o apontamento de substitutiva como nota de exame 
    lExame  := .F.
	nExame  := 0                         
	lSubAva := !lExame
	
// Aqui, faz a substituicao apenas se o aluno nao compareceu aa avaliacao regular, pois nao eh avaliacao substitutiva
elseif cTipoExa <> "2"	// 2 = Sem Exame

	// Cria um array de notas temporario para substituir a nota
	aNotasTmp := aClone( aNotas )
	nAvaMin   := aScan( aNotasTmp, {|x| x[4] == "2" } )
	
	nNotasTmp := len( aNotasTmp )
	
	for n1 := 1 to nNotasTmp

		// Verifica se existe alguma atividade com N/C passivel de substituicao. Prioriza as atividades aa sua avaliacao.
		if !Empty( aNotasTmp[n1,6] )
			nAtvMin2 := aScan( aNotasTmp[n1,6], {|x| x[4] == "2" .and. x[5] == "1" } )	// x[4] = 2 -> N/C ### x[5] = 1 -> ExaSub = Sim
			if nAtvMin2 > 0
				nAtvMin1 := n1
				exit
			endif
		endif
		
		// Se nao identificou atividade passivel de substituicao, verifica a propria avaliacao
		if aNotasTmp[n1,4] == "2" .and. aNotasTmp[n1,5] == "1"		// x[4] = 2 -> N/C ### x[5] = 1 -> ExaSub = Sim
			nAvaMin := n1
			exit
		endif
	next n1
	                                              
	// Elege qual substituicao fazer, caso faca
	if nAvaMin > 0	// Substitui uma avaliacao
		aNotasTmp[nAvaMin,3] := nExame                               
		nExame := 0
		lExame := .F.
	elseif nAtvMin1 > 0
		aNotasTmp[nAtvMin1,6,nAtvMin2,3] := nExame
		nExame := 0
		lExame := .F.
	endif
	
	lSubAva := !lExame

	// Define a media com o conjunto de notas alterado.
	// Caso tenha substituido nao trata o calculo da media como exame, mas como avaliacao regular. (lExame = .F. e nExame = 0)
	// Porem quando nao substituir, trata o exame como exame mesmo.
	aRet := ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotasTmp, lExame, nExame, lCompEx, lConceito )
endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDefMed  บAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDefine a media e situacao final do aluno na disciplina      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 : Curso vigente de apontamento                        บฑฑ
ฑฑบ          ณExpC2 : Periodo letivo de apontamento                       บฑฑ
ฑฑบ          ณExpC3 : Habilitacao de apontamento                          บฑฑ
ฑฑบ          ณExpA4 : Array com todas as notas do aluno na disciplina     บฑฑ
ฑฑบ          ณExpL5 : Flag de existencia de Exame                         บฑฑ
ฑฑบ          ณExpN6 : Nota do aluno no Exame                              บฑฑ
ฑฑบ          ณExpL7 : Compareceu na avaliacao de exame                    บฑฑ
ฑฑบ          ณExpL8 : Flag para indicar se o criterio de avaliacao eh por บฑฑ
ฑฑบ          ณ        conceito.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray, informando a media e situacao final do aluno         บฑฑ
ฑฑบ          ณExpA1[1] : Media antes do exame                             บฑฑ
ฑฑบ          ณExpA1[2] : Media final                                      บฑฑ
ฑฑบ          ณExpA1[3] : Media conceito                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da media                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDefMed( cCodCur, cPerLet, cHabilitacao, aNotas, lExame, nExame, lCompEx, lConceito )
Local n1, n2 				// Controladores de laco
Local aMedia	:= {}		// Array para a media e situacao final da disciplina
Local nMedAtv   := 0		// Acumulador das notas de atividades para calculo da media da avaliacao
Local nPesoAtv	:= 0		// Acumulador dos pesos de atividades para calculo da media da avaliacao
Local nMedAva	:= 0		// Acumulador das notas de avaliacoes para calculo da media
Local nPesoAva	:= 0		// Acumulador dos pesos de avaliacoes para calculo da media
Local nTotNotas := 0		// Total de notas do aluno na disciplina
Local cMedCon   := ""		// Media final em conceito
Local lACAA290a 	:= ExistBlock("ACAA290a")

nTotNotas := len( aNotas )

for n1 := 1 to nTotNotas
	// Se possui atividades, calcula a media da avaliacao
	// Embora a JBS ja possua a media gravada, uma substituicao de atividade pode requerer recalculo
	if !Empty( aNotas[n1,6] )
		nMedAtv		:= 0
		nPesoAtv	:= 0
		for n2 := 1 to len( aNotas[n1,6] )
			nMedAtv  += (aNotas[n1,6,n2,3] * aNotas[n1,6,n2,2])
			nPesoAtv += aNotas[n1,6,n2,2]
		next n2
		
		nMedAtv := nMedAtv / nPesoAtv
		if lACAA290a	// Ponto de entrada de arredondamento
			nMedAtv := U_ACAA290A( nMedAtv, cCodCur, cPerLet, .F. ) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media (.T.) ou de nota (.F.).
		endif
		
		// Atualiza a media da avaliacao no array de notas, para que o restante do calculo possa seguir normalmente
		aNotas[n1,3] := nMedAtv
		
		// Se o criterio de avaliacao for por conceito, retorna a media em conceito equivalente a media das atividadese
		if lConceito
			aNotas[n1,3] := AcaNot2Apo( nMedAtv, cCodCur, cPerLet, cHabilitacao )
		endif

	endif                                
	nMedAva  += aNotas[n1,3] * aNotas[n1,2]
	nPesoAva += aNotas[n1,2]
next n1

nMedAva := nMedAva / nPesoAva
if lACAA290a	// Ponto de entrada de arredondamento
	nMedAva := U_ACAA290A( nMedAva, cCodCur, cPerLet, .T. ) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media (.T.) ou de nota (.F.).
endif

// Adiciona a media antes do exame no array de retorno
aAdd( aMedia, nMedAva )

if lExame .And. lCompEx
	nMedAva := ( nMedAva + nExame ) / 2
	if lACAA290a	// Ponto de entrada de arredondamento
		nMedAva := U_ACAA290A( nMedAva, cCodCur, cPerLet, .T. ) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media (.T.) ou de nota (.F.).
	endif
endif

// Adiciona a media depois do exame no array de retorno
aAdd( aMedia, nMedAva  )

// Se o criterio de avaliacao for por conceito, retorna a media em conceito equivalente a media final apurada e
// atualiza o valor da media de acordo com o conceito obtido acima em cMedCon
if lConceito
	cMedCon := AcaNot2Con( nMedAva, cCodCur, cPerLet, cHabilitacao )          	
endif

// Adiciona a media em conceito no array de retorno das medias
aAdd( aMedia, cMedCon )
                                    
Return aMedia


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGetFreq บAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณTotaliza a frequencia do aluno na disciplina.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณExistem duas forma de totalizar frequencia no sistema, de   บฑฑ
ฑฑบ          ณacordo com o parametro MV_ACNUMAU:                          บฑฑ
ฑฑบ          ณ - MV_ACNUMAU = 1 --> Calcula a partir da carga horaria da  บฑฑ
ฑฑบ          ณ                      disciplina do curso vigente (JAS)     บฑฑ
ฑฑบ          ณ - MV_ACNUMAU = 2 --> Calcula a partir da carga horaria alo-บฑฑ
ฑฑบ          ณ                      cada na grade de aulas do curso vig,  บฑฑ
ฑฑบ          ณ                      descontando os feriados e considerandoบฑฑ
ฑฑบ          ณ                      tambem as datas especificas de aula.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 : RA do aluno                                         บฑฑ
ฑฑบ          ณExpC2 : Curso Vigente   (JC7_OUTCUR, caso ExpL7 seja .T.)   บฑฑ
ฑฑบ          ณExpC3 : Periodo Letivo  (JC7_OUTPER, caso ExpL7 seja .T.)   บฑฑ
ฑฑบ          ณExpC4 : Habilitacao     (JC7_OUTHAB, caso ExpL7 seja .T.)   บฑฑ
ฑฑบ          ณExpC5 : Turma           (JC7_OUTTUR, caso ExpL7 seja .T.)   บฑฑ
ฑฑบ          ณExpC6 : Disciplina                                          บฑฑ
ฑฑบ          ณExpL7 : Flag de aluno de outra turma                        บฑฑ
ฑฑบ          ณ       .T. = Outra turma; .F. = Regular                     บฑฑ
ฑฑบ          ณExpL8 : Flag de tipo de apontamento do curso                บฑฑ
ฑฑบ          ณ       .T. = Por disciplina; .F. = Por curso                บฑฑ
ฑฑบ          ณExpN9 : Percentual de frequencia minima                     บฑฑ
ฑฑบ          ณExpA10: Array com buffer de numero de aulas                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNumerico, com o percentual de frequencia do aluno na discip.บฑฑ
ฑฑบ          ณaRet[1] - Quantidade de aulas                               บฑฑ
ฑฑบ          ณaRet[2] - Frequencia minima exigida                         บฑฑ
ฑฑบ          ณaRet[3] - Quantidade de faltas do aluno                     บฑฑ
ฑฑบ          ณaRet[4] - Percentual de frequencia do aluno                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da Media                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGetFreq( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, lDiscip, nFrqMin, aAulas )
Local aRet		:= {}				// Array de retorno com a frequencia, faltas e numero de aulas
Local nPosAulas						// Marcador do array de controle de aulas
Local nAulas						// Controlador do numero de aulas
Local cCurAlu	:= cCodCur			// Curso vigente da matricula do aluno, para quando lOutraT for .T.
Local cPerAlu	:= cPerLet			// Periodo letivo da matricula do aluno, para quando lOutraT for .T.
Local cTurAlu	:= cTurma  			// Periodo letivo da matricula do aluno, para quando lOutraT for .T.
Local cHabAlu	:= cHabilitacao     // Periodo letivo da matricula do aluno, para quando lOutraT for .T.
Local cQuery						// Expressao da query
Local aAuxAulas	:= {}				// Array auxiliar na contagem de aulas
Local cArqTrb	:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Local cAlias	:= Alias()
Local cPorq		:= ''
Default aAulas := {}

// Se o aluno eh de outra turma, busca na JC7 o curso e periodo letivo originais do aluno
/* Retirado busca pelo curso origem, pois quando aluno estแ cursando a disciplina em outras grades, deve respeitar as regras do curso destino
if lOutraT
	cQuery := "select distinct R_E_C_N_O_, JC7_CODCUR, JC7_PERLET, JC7_TURMA, JC7_HABILI "
	cQuery += "  from "
	cQuery += RetSQLName( "JC7" )+" JC7 "
	cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "   and JC7_OUTCUR = '"+cCodCur+"' "
	cQuery += "   and JC7_OUTPER = '"+cPerLet+"' "
	cQuery += "   and JC7_OUTHAB = '"+cHabilitacao+"' "	
	cQuery += "   and JC7_OUTTUR = '"+cTurma+"' "
	cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
	cQuery += "   and D_E_L_E_T_ = ' ' "
	cQuery += " order by R_E_C_N_O_ "
	
	dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
	cCurAlu := (cArqTrb)->( JC7_CODCUR )
	cPerAlu := (cArqTrb)->( JC7_PERLET )
	cTurAlu := (cArqTrb)->( JC7_TURMA  )	
	cHabAlu := (cArqTrb)->( JC7_HABILI )
	(cArqTrb)->( dbCloseArea() )
endif
*/
// Obtem o numero de aulas do curso de apontamento. Grava buffer
if ( nPosAulas := aScan( aAulas, {|x| x[1]+x[2]+x[3]+x[4]+x[5] == cCurAlu+cPerAlu+cHabAlu+cTurAlu+cDiscip } ) ) == 0
	aAdd( aAulas, { cCurAlu, cPerAlu, cHabAlu, cTurAlu, cDiscip, 0 } )
	nPosAulas := len( aAulas )
	AcaNumAula( @aAuxAulas, GetMV("MV_ACFERIA"), cCurAlu, cPerAlu, cHabAlu, cTurAlu, cDiscip, "", lDiscip, cNumRA )
	aAulas[nPosAulas,6] := aAuxAulas[1,4]
endif                       

nAulas := aAulas[nPosAulas,6]		// Quantidade de aulas

cQuery := "select sum( JCH_QTD ) QUANT "
cQuery += "  from "
cQuery += RetSQLName("JCH") +" JCH "
cQuery += " where JCH_FILIAL = '"+xFilial("JCH")+"' "
cQuery += "   and JCH_NUMRA  = '"+cNumRA +"' "
cQuery += "   and JCH_CODCUR = '"+cCurAlu+"' "
cQuery += "   and JCH_PERLET = '"+cPerAlu+"' "
cQuery += "   and JCH_HABILI = '"+cHabAlu+"' "
cQuery += "   and JCH_TURMA  = '"+cTurAlu +"' "
if lDiscip
	cQuery += "   and JCH_DISCIP = '"+cDiscip+"' "
endif
cQuery += "   and D_E_L_E_T_ = ' ' "

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
nFaltas := (cArqTrb)->QUANT
(cArqTrb)->( dbCloseArea() )

//	aRet[1] - Quantidade de aulas
//	aRet[2] - Frequencia minima exigida
//	aRet[3] - Quantidade de faltas do aluno
//	aRet[4] - Percentual de frequencia do aluno
aAdd( aRet, nAulas  )
aAdd( aRet, nFrqMin )
aAdd( aRet, nFaltas )
//aAdd( aRet, Round( ( 1 - ( nFaltas / nAulas ) ) * 100, TamSX3(if(lDiscip,"JAS_FRQMIN","JAR_FRQMIN"))[2] ) )
cPorq := ALLTRIM(STR( (( 1 - ( nFaltas / nAulas ) ) * 100)))
cPorq := iif(at('.',cPorq)>0,substr(cPorq,1,at('.',cPorq)+2),cPorq)
aAdd( aRet, VAL(cPorq))
dbSelectArea( cAlias )

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDefSitD บAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRetorna a situacao do aluno na disciplina.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1 : Media final                                         บฑฑ
ฑฑบ          ณExpN2 : Frequencia                                          บฑฑ
ฑฑบ          ณExpN3 : Frequencia minima                                   บฑฑ
ฑฑบ          ณExpL4 : Avaliacao de exame                                  บฑฑ
ฑฑบ          ณExpN5 : Media de aprovacao no periodo letivo sem exame      บฑฑ
ฑฑบ          ณExpN6 : Media de aprovacao no exame                         บฑฑ
ฑฑบ          ณExpN7 : Nota minima para aprovacao                          บฑฑ
ฑฑบ          ณEXPC8 : Tipo da avaliacao                                   บฑฑ
ฑฑบ          ณEXPC9 : Tipo exame                                          บฑฑ
ฑฑบ          ณEXPL10: Substituiu alguma avaliacao quando lExaSub = .T.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณEXPC1 : Situacao do aluno na disciplina                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da Media                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDefSitD( nMedia, nFreq, nFrqMin, lExame, nMedApr, nMedExa, nNotaMin, cTipAva, cTipExa, lSubAva, lConsMed )
Local cSituacao		// Variavel de retorno 

Default lConsMed := .T. // por definicao esta rotina deve considerar a media para setar a situacao do aluno

if !lExame  // Avaliacao normal
	
	if nFreq < nFrqMin
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Reprovado por falta.                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "4"
		
	elseif nMedia >= nMedApr
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Aprovado por nota e frequencia.                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "2"
		                                                                    
	// Deve tratar tipo do exame (cTipExa) igual a "1-Exame" e "3-Substitui", pois em ambos existe apontamento 
	// da avaliacao de exame
	elseif cTipExa $ "13" .and. cTipAva <> "4" .and. nMedia >= nNotaMin .and. !lSubAva
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Em exame.                                               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "6"
		
	else
		if lConsMed 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Reprovado por nota.                                     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cSituacao := "3"
		else
			// continua cursando quando o recalculo for chamado atraves do apo. de faltas
			// e ainda nao foram lancadas todas as notas
			cSituacao := "1" 
		endif
	endif
else  // Avaliacao de exame
	if nFreq < nFrqMin
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Reprovado por falta.                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "4"

	elseif nMedia >= nMedExa
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Aprovado por nota no exame.                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "2"
		
	else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Reprovado por nota no exame.                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSituacao := "5"
	endif
endif

Return cSituacao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACExcExameบAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณElimina apontamentos de exame existentes para disciplinas   บฑฑ
ฑฑบ          ณbeneficiadas pela AMG.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 : RA do aluno                                         บฑฑ
ฑฑบ          ณExpC2 : Curso vigente do aluno                              บฑฑ
ฑฑบ          ณExpC3 : Periodo letivo do aluno                             บฑฑ
ฑฑบ          ณExpC4 : Habilitacao do aluno                                บฑฑ
ฑฑบ          ณExpC5 : Turma do aluno                                      บฑฑ
ฑฑบ          ณExpA6 : Array com as disciplinas beneficiadas               บฑฑ
ฑฑบ          ณ  ExpA6[n,1] : Codigo da disciplina                         บฑฑ
ฑฑบ          ณ  ExpA6[n,2] : Flag de aluno de outra turma                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณVoid                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCalculo da AMG                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACExcExame( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, aDiscBen )
Local cIn1			:= ""				// String para compor a clausula JC7_DISCIP IN da query
Local cIn2 			:= ""				// String para compor a clausula JC7_DISCIP IN da query
Local n1			:= 0 				// Numerador de laco
Local cQuery		:= ""				// Expressao de query
Local nDisBen		:= len(aDiscBen)	// Total de disciplinas beneficiadas

// Cria as strings das clausulas JC7_DISCIP IN... utilizadas na query
for n1 := 1 to nDisBen
	if aDiscBen[n1,2]
		cIn2 := cIn2 + "'"+aDiscBen[n1,1]+"', "
	else
		cIn1 := cIn1 + "'"+aDiscBen[n1,1]+"', " 
	endif
next n1

// Retira a ultima virgula das strings IN
cIn1 := Left( cIn1, (Len( cIn1 ) - 2) )
cIn2 := Left( cIn2, (Len( cIn2 ) - 2) )

// Monta update para eliminar os apontamentos
// Se soh existem disciplinas da mesma turma do aluno, cria query soh para estas disciplinas
// Se soh existem disciplinas de outra turma, cria query soh para estas disciplinas
// Se existem ambos os tipos, cria query com UNION para buscar os apontamentos de todas as disciplinas.
cQuery := "update "+RetSQLName( "JBS" )+" set D_E_L_E_T_ = '*' "
cQuery += " where R_E_C_N_O_ in ( "

if !Empty( cIn1 )
	cQuery += "select JBS.R_E_C_N_O_ RECNO"
	cQuery += "  from "
	cQuery += RetSQLName( "JC7" )+" JC7, "
	cQuery += RetSQLName( "JBS" )+" JBS, "
	cQuery += RetSQLName( "JBQ" )+" JBQ "
	cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' "
	cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
	cQuery += "   and JC7_NUMRA  = '"+cNumRA +"' "
	cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
	cQuery += "   and JC7_HABILI = '"+cHabilitacao+"' "	
	cQuery += "   and JC7_TURMA  = '"+cTurma +"' "
	cQuery += "   and JC7_SITDIS = '010' "
	cQuery += "   and JC7_NUMRA  = JBS_NUMRA "
	cQuery += "   and JC7_CODCUR = JBS_CODCUR "
	cQuery += "   and JC7_PERLET = JBS_PERLET "
	cQuery += "   and JC7_HABILI = JBS_HABILI "	
	cQuery += "   and JC7_TURMA  = JBS_TURMA "
	cQuery += "   and JC7_DISCIP = JBS_CODDIS "
	cQuery += "   and JBS_CODCUR = JBQ_CODCUR "
	cQuery += "   and JBS_PERLET = JBQ_PERLET "
	cQuery += "   and JBS_HABILI = JBQ_HABILI "	
	cQuery += "   and JBS_CODAVA = JBQ_CODAVA "
	cQuery += "   and JC7_DISCIP in ("+cIn1+") "
	cQuery += "   and JBQ_TIPO   = '2' "
	cQuery += "   and JC7_OUTCUR = ' ' "
	cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
	cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
	cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
endif
if !Empty( cIn1 ) .and. !Empty( cIn2 )
	cQuery += " union "
endif
if !Empty( cIn2 )
	cQuery += "select JBS.R_E_C_N_O_ RECNO"
	cQuery += "  from "
	cQuery += RetSQLName( "JC7" )+" JC7, "
	cQuery += RetSQLName( "JBS" )+" JBS, "
	cQuery += RetSQLName( "JBQ" )+" JBQ "
	cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' "
	cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
	cQuery += "   and JC7_NUMRA  = '"+cNumRA +"' "
	cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
	cQuery += "   and JC7_HABILI = '"+cHabilitacao+"' "	
	cQuery += "   and JC7_TURMA  = '"+cTurma +"' "
	cQuery += "   and JC7_SITDIS = '010' "
	cQuery += "   and JC7_NUMRA  = JBS_NUMRA "
	cQuery += "   and JC7_OUTCUR = JBS_CODCUR "
	cQuery += "   and JC7_OUTPER = JBS_PERLET "
	cQuery += "   and JC7_OUTHAB = JBS_HABILI "	
	cQuery += "   and JC7_OUTTUR = JBS_TURMA "
	cQuery += "   and JC7_DISCIP = JBS_CODDIS "
	cQuery += "   and JBS_CODCUR = JBQ_CODCUR "
	cQuery += "   and JBS_PERLET = JBQ_PERLET "
	cQuery += "   and JBS_HABILI = JBQ_HABILI "
	cQuery += "   and JBS_CODAVA = JBQ_CODAVA "
	cQuery += "   and JC7_DISCIP in ("+cIn2+") "
	cQuery += "   and JBQ_TIPO   = '2' "
	cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
	cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
	cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
endif

cQuery += " )"

TCSQLExec( cQuery )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACDelExa บAutor  ณ Gustavo Henrique   บ Data ณ  20/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exclui avaliacao de exame no caso do aluno ficar com       บฑฑ
ฑฑบ          ณ situacao aprovado na disciplina antes de considerar a nota บฑฑ
ฑฑบ          ณ de exame.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ EXPC1 - Numero do RA do aluno                              บฑฑ
ฑฑบ          ณ EXPC2 - Curso vigente do aluno                             บฑฑ
ฑฑบ          ณ EXPC3 - Periodo letivo do curso                            บฑฑ
ฑฑบ          ณ EXPC4 - Habilitacao do curso                               บฑฑ
ฑฑบ          ณ EXPC5 - Turma em que o aluno estah matriculado             บฑฑ
ฑฑบ          ณ EXPC6 - Disciplina em que a media estah sendo calculada    บฑฑ
ฑฑบ          ณ EXPC7 - Codigo da avaliacao de exame                       บฑฑ
ฑฑบ          ณ EXPL8 - Flag para indicar se deve considerar avaliacao de  บฑฑ
ฑฑบ          ณ         exame. Passado como referencia.                    บฑฑ
ฑฑบ          ณ EXPN9 - Nota obtida na avaliacao de exame. Passada como    บฑฑ
ฑฑบ          ณ         referencia.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Calculo da media - ACCalcMed                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDelExa( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, cAvaEx, lExame, nExame )
      
// Exclui o apontamento de exame para a avaliacao e disciplina que o aluno estah aprovado antes de considerar o exame
JBS->( dbSetOrder( 2 ) )

if JBS->( dbSeek( xFilial("JBS") + cNumRA + cCodCur + cPerLet + cHabilitacao + cTurma + cDiscip + cAvaEx ) )
	RecLock( "JBS", .F. )
	JBS->( dbDelete() )
	JBS->( MsUnlock() )
	// Se apagou o exame, zera a nota de exame para calculo da media.
	nExame := 0
	lExame := .F.
endif

// Caso nao exista apontamento para nenhum aluno, exclui o header do apontamento tambem 
JBS->( dbSetOrder( 1 ) )

if ! JBS->( dbSeek( xFilial("JBS") + cCodCur + cPerLet + cHabilitacao + cTurma + cDiscip + cAvaEx) )
	JBR->( dbSetOrder( 1 ) )
	if JBR->( dbSeek( xFilial("JBR") + cCodCur + cPerLet + cHabilitacao + cTurma + cDiscip + cAvaEx ) )
		RecLock( "JBR", .F. )
		JBR->( dbDelete() )
		JBR->( MsUnlock() )
	endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACEncNota บ Autor ณ Gustavo Henrique   บ Data ณ  27/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Calcula a situacao final do aluno, caso o mesmo esteja      บฑฑ
ฑฑบ          ณ matriculado em um curso cadastrado para encerramento de     บฑฑ
ฑฑบ          ณ notas (JHA) e tenha situacao cursando ou exame na disciplinaบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Numero do RA do aluno                               บฑฑ
ฑฑบ          ณ EXPC2 - Codigo do curso vigente                             บฑฑ
ฑฑบ          ณ EXPC3 - Periodo letivo                                      บฑฑ
ฑฑบ          ณ EXPC5 - Turma                                               บฑฑ
ฑฑบ          ณ EXPC6 - Codigo da disciplina para encerramento              บฑฑ
ฑฑบ          ณ EXPC7 - Media final do aluno na disciplina                  บฑฑ
ฑฑบ          ณ EXPC8 - Media conceito final do aluno na disciplina         บฑฑ
ฑฑบ          ณ EXPC9 - Situacao atual da disciplina                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Array com a situacao final do aluno na disciplina e com a   บฑฑ
ฑฑบ          ณ media final.                                                บฑฑ
ฑฑบ          ณ aRet[1] - Media Final                                       บฑฑ
ฑฑบ          ณ aRet[2] - Media Conceito                                    บฑฑ
ฑฑบ          ณ aRet[3] - Situacao Final                                    บฑฑ
ฑฑบ          ณ aRet[4] - Disciplina que foi encerrada                      บฑฑ
ฑฑบ          ณ aRet[5] - Avaliacoes que foram gerados apontamentos de N/C  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACEncNota( cNumRA, cCodCur, cPerlet, cTurma, cDiscip, nMedFim, cMedCon, cSituac )

local lNovoCM	:= .F.	// Flag para indicar se o sistema estah configurado para utilizar o novo calculo de media
local cQuery	:= ""
local aArea		:= GetArea()           
local aEncAva 	:= {}	// Array que identifica as avaliacoes encerradas
local aRet		:= { { nMedFim, cMedCon, cSituac, cDiscip, {} } }
Local lExistJHA := TCCanOpen(RetSqlName("JHA"))

default cDiscip := ""

lNovoCM := GetNewPar( "MV_ACCALCM", .F. )     

if lNovoCM

	if lExistJHA .And. JHA->( FieldPos( "JHA_CODCUR" ) # 0 )

		// Verifica se existe a tabela de cursos para encerramento de notas
		dbSelectArea( "JHA" )

		// Procura na JHA (Cursos para Encerramento) se o curso do aluno estah cadastrado para encerramento
		JHA->( dbSetOrder( 1 ) )           

        if JHA->( dbSeek( xFilial("JHA") + cCodCur + cPerLet ) )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica na JC7 se o aluno estah cursando ou em exame na disciplina ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cQuery := " SELECT DISTINCT JC7.JC7_TURMA, JC7.JC7_HABILI, JAH.JAH_CURSO, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAH.JAH_UNIDAD, JAF.JAF_AREA "
			cQuery += " FROM " + RetSQLName( "JC7" ) + " JC7, " + RetSQLName( "JAH" ) + " JAH, " 
			cQuery +=            RetSQLName( "JAR" ) + " JAR, " + RetSQLName( "JAF" ) + " JAF "
			cQuery += " WHERE "
			cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND "
			cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
			cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
			cQuery += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND "	
			cQuery += " JC7.JC7_NUMRA = '" + cNumRA + "' AND "
			cQuery += " JC7.JC7_CODCUR = '" + cCodCur + "' AND "
			cQuery += " JAH.JAH_CODIGO = '" + cCodCur + "' AND "
			cQuery += " JC7.JC7_PERLET = '" + cPerlet + "' AND "
			cQuery += " JC7.JC7_TURMA = '" + cTurma + "' AND "
			if ! empty( cDiscip )
				cQuery += " JC7.JC7_DISCIP = '" + cDiscip + "' AND "
			endif	
			cQuery += " JC7.JC7_SITUAC IN ('1','6') AND "
			cQuery += " JAR.JAR_CODCUR = JC7.JC7_CODCUR AND "
			cQuery += " JAR.JAR_PERLET = JC7.JC7_PERLET AND "
			cQuery += " JAR.JAR_HABILI = JC7.JC7_HABILI AND "
			cQuery += " JAH.JAH_CODIGO = JC7.JC7_CODCUR AND "
			cQuery += " JAF.JAF_COD    = JAH.JAH_CURSO  AND "
			cQuery += " JAF.JAF_VERSAO = JAH.JAH_VERSAO AND "
			cQuery += " JC7.D_E_L_E_T_ = ' ' AND "
			cQuery += " JAH.D_E_L_E_T_ = ' ' AND "			
			cQuery += " JAF.D_E_L_E_T_ = ' ' AND "
			cQuery += " JAR.D_E_L_E_T_ = ' ' "			
			
			cQuery := ChangeQuery( cQuery )
			
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRYENOT", .F., .F. )
			
			if QRYENOT->( ! eof() )

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Prepara o grupo de perguntas antes da chamada do encerramento de notas ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				mv_par01 := QRYENOT->JAH_CURSO
				mv_par02 := QRYENOT->JAH_CURSO
				mv_par03 := QRYENOT->JAR_ANOLET
				mv_par04 :=	QRYENOT->JAR_ANOLET
				mv_par05 := QRYENOT->JAR_PERIOD
				mv_par06 := QRYENOT->JAR_PERIOD
				mv_par07 := cPerLet
				mv_par08 := cPerLet
				mv_par09 := cTurma
				mv_par10 := cTurma
				mv_par11 := cDiscip
				if ! empty( cDiscip )
					mv_par12 :=	cDiscip										
				else
					mv_par12 := Replicate( "Z", TamSX3( "JC7_DISCIP" )[1] )
				endif	
				mv_par13 :=	cNumRA
				mv_par14 :=	cNumRA
				mv_par15 :=	QRYENOT->JAH_UNIDAD
				mv_par16 :=	QRYENOT->JAH_UNIDAD										
				mv_par17 :=	QRYENOT->JAF_AREA
				mv_par18 :=	QRYENOT->JAF_AREA

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Executa o encerramento de notas com o grupo de perguntas preenchido com os dados do aluno ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				Aca820GerTRB( , lNovoCM, .F., @aEncAva )
				
			endif

			aRet := AcaLeMedia( cNumRA, cCodCur, cPerLet, QRYENOT->JC7_HABILI, cTurma, cDiscip )

			QRYENOT->( dbCloseArea() )
			        
			// Seleciona uma area qualquer apos fechar a Query
			dbSelectArea( "JAF" )
	
			// Adiciona as avaliacoes com apontamentos gerados na posicao 5 do array aRet
			AAdd( aRet[1], aEncAva )
			
		endif

	endif

endif

RestArea( aArea )

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcaLeMedia บ Autor ณ Gustavo Henrique   บ Data ณ  27/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a media ou a situacao apos o encerramento de notas   บฑฑ
ฑฑบ          ณ executado pela rotina ACEncNota                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Numero do RA do aluno                                บฑฑ
ฑฑบ          ณ EXPC2 - Codigo do curso                                      บฑฑ
ฑฑบ          ณ EXPC3 - Periodo letivo                                       บฑฑ
ฑฑบ          ณ EXPC4 - Habilitacao                                          บฑฑ
ฑฑบ          ณ EXPC5 - Turma                                                บฑฑ
ฑฑบ          ณ EXPC6 - Disciplina com a situacao e media final              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ aRet  - Vetor com a media final em nota e conceito e a       บฑฑ
ฑฑบ          ณ         situacao final do aluno.                             บฑฑ
ฑฑบ          ณ         aRet[n,1] - Media final do aluno em nota             บฑฑ
ฑฑบ          ณ         aRet[n,2] - Media final em conceito                  บฑฑ
ฑฑบ          ณ         aRet[n,3] - Situacao final do aluno na disciplina    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Encerramento de Notas                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcaLeMedia( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip )

local aRet     := {}
local cQuery   := ""
local aArea    := GetArea()

cQuery := "SELECT DISTINCT JC7_DISCIP, JC7_MEDFIM, JC7_MEDCON, JC7_SITUAC "
cQuery += "FROM " + RetSQLName( "JC7" ) + " JC7 "
cQuery += "WHERE "
cQuery += "JC7_FILIAL = '" + xFilial("JC7") + "' AND "
cQuery += "JC7_NUMRA  = '" + cNumRA         + "' AND "
cQuery += "JC7_CODCUR = '" + cCodCur        + "' AND "
cQuery += "JC7_PERLET = '" + cPerLet        + "' AND "
cQuery += "JC7_HABILI = '" + cHabilitacao   + "' AND "
cQuery += "JC7_TURMA  = '" + cTurma         + "' AND "

// Seleciona uma ou todas as disciplinas que o aluno estah cursando
if ! empty( cDiscip )
	cQuery += "JC7_DISCIP = '" + cDiscip + "' AND "
endif

cQuery += "JC7_SITUAC IN ('1','2','3','4','5','6') AND "
cQuery += "D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRYLMED", .F., .F. )

do while QRYLMED->( ! EoF() )
	AAdd( aRet, { QRYLMED->JC7_MEDFIM, QRYLMED->JC7_MEDCON, QRYLMED->JC7_SITUAC, QRYLMED->JC7_DISCIP } )
	QRYLMED->( dbSkip() )
enddo

QRYLMED->( dbCloseArea() )

// Restaura area anterior
RestArea( aArea )

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcaIsConce บ Autor ณ Microsiga        บ Data ณ  01/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna se a avaliacao do periodo letivo do curso eh       บฑฑ
ฑฑบ          ณ por nota ou conceito                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Codigo do curso vigente do aluno                   บฑฑ
ฑฑบ          ณ EXPC2 - Periodo letivo do curso do aluno                   บฑฑ
ฑฑบ          ณ EXPC3 - Habilitacao do curso do aluno                      บฑฑ
ฑฑบ          ณ EXPC4 - Codigo da equivalencia de conceitos do periodo     บฑฑ
ฑฑบ          ณ letivo. Deve ser passado por referencia (@cEqvCon)         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ EXPL1 - Flag indicando se o criterio de avaliacao do       บฑฑ
ฑฑบ          ณ curso e periodo letivo passados eh por conceito.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcaIsConce(cCodCur, cPerlet, cHabilitacao, cEqvCon)

local lRet   := .F.
local cQuery := ""
local aArea  := GetArea()

Default cHabilitacao := ""
Default cCodCur := ""
Default cPerlet := ""

cQuery := " SELECT JAR_EQVCON, JAR_CRIAVA FROM " + RetSqlName("JAR")
cQuery += " WHERE JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurIsConce", .F., .F. )

If !CurIsConce->(Eof())
	If CurIsConce->JAR_CRIAVA == "2"
		lRet    := .T.
		cEqvCon := CurIsConce->JAR_EQVCON
	Endif
Endif

CurIsConce->( dbCloseArea() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ AcaIsFreq บ Autor ณ Bruno Lopes Malafaia บ Data ณ 01/06/05 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Retorna se o criterio de avaliacao e por frequencia.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Codigo do curso vigente do aluno                   บฑฑ
ฑฑบ          ณ EXPC2 - Periodo letivo do curso do aluno                   บฑฑ
ฑฑบ          ณ EXPC3 - Habilitacao do curso do aluno                      บฑฑ
ฑฑบ          ณ EXPC4 - Codigo da equivalencia de conceitos do periodo     บฑฑ
ฑฑบ          ณ letivo. Deve ser passado por referencia (@cEqvCon)         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ EXPL1 - Flag indicando se o criterio de avaliacao do       บฑฑ
ฑฑบ          ณ curso e periodo letivo passados eh por frequencia.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcaIsFreq(cCodCur, cPerlet, cHabilitacao, cEqvCon)

local lRet   := .F.
local cQuery := ""
local aArea  := GetArea()

Default cHabilitacao := ""

cQuery := " SELECT JAR_EQVCON, JAR_CRIAVA FROM " + RetSqlName("JAR")
cQuery += " WHERE JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurIsFreq", .F., .F. )

If !CurIsFreq->(Eof())
	If CurIsFreq->JAR_CRIAVA == "3"
		lRet    := .T.
//		cEqvCon := CurIsConce->JAR_EQVCON
	Endif
Endif

CurIsFreq->( dbCloseArea() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcaRetConce บ Autor ณ Microsiga       บ Data ณ  01/06/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna os conceitos referentes ao curso e periodo letivo  บฑฑ
ฑฑบ          ณ passados.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPC1 - Codigo do curso vigente do aluno                   บฑฑ
ฑฑบ          ณ EXPC2 - Periodo letivo do curso do aluno                   บฑฑ
ฑฑบ          ณ EXPC3 - Habilitacao do curso do aluno                      บฑฑ
ฑฑบ          ณ EXPC4 - Codigo da equivalencia de conceitos do periodo let.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcRetConce(cCodCur, cPerlet, cHabilitacao)

local aRet   := {}
local aArea  := GetArea()
local cQuery := ""

Default cHabilitacao := ""

cQuery := "SELECT JDF.JDF_CONCEI "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " + RetSqlName("JDF") + " JDF "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JDF.JDF_FILIAL = '" + xFilial("JDF") + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR.JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND JDF.JDF_CODIGO = JAR.JAR_EQVCON "
cQuery += " AND JDF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurConcei", .F., .F. )

do while !CurConcei->(Eof())
	Aadd(aRet, CurConcei->JDF_CONCEI)
	CurConcei->(DbSkip())
enddo

CurConcei->( dbCloseArea() )

RestArea( aArea )

Return aRet

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณAcaNot2Conณ Autor ณ Harley Cabral         ณ Data ณ 12/05/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณConverte a nota numerica para conceito (letra)              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณAcaNot2Con(nNota, cCodCur, cPerlet, cHabilitacao)           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nNota        - Nota                                        ณฑฑ
ฑฑณ          ณ cCodCur      - Codigo do Curso                             ณฑฑ
ฑฑณ          ณ cPerlet      - Codigo do Periodo Letivo                    ณฑฑ
ฑฑณ          ณ cHabilitacao - Codigo do Periodo Letivo                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณAcademico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcaNot2Con(nNota, cCodCur, cPerlet, cHabilitacao)

Local cConceito := ""
Local cQuery    := ""
Local aArea     := GetArea()

Default cHabilitacao := ""
cQuery := "SELECT JDF.JDF_CONCEI "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " + RetSqlName("JDF") + " JDF "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JDF.JDF_FILIAL = '" + xFilial("JDF") + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR.JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND JDF.JDF_CODIGO = JAR.JAR_EQVCON "
cQuery += " AND JDF.JDF_NOTINI <= " + Alltrim(Str(nNota)) + " "
cQuery += " AND JDF.JDF_NOTFIN >= " + Alltrim(Str(nNota)) + " "
cQuery += " AND JDF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurNot2Con", .F., .F. )

If !CurNot2Con->(Eof())
	cConceito := CurNot2Con->JDF_CONCEI
Endif

CurNot2Con->( dbCloseArea() )

RestAreA( aArea )

Return cConceito

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณAcaCon2Notณ Autor ณ Harley Cabral         ณ Data ณ 12/05/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณConverte a nota (letra) para numerica                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณAcaCon2Not(cConceito, cCodCur, cPerlet, cHabilitacao)       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cConceito    - Letra do conceito (Nota)                    ณฑฑ
ฑฑณ          ณ cCodCur      - Codigo do Curso                             ณฑฑ
ฑฑณ          ณ cPerlet      - Codigo do Periodo Letivo                    ณฑฑ
ฑฑณ          ณ cHabilitacao - Codigo da Habilitacao                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณAcademico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcaCon2Not(cConceito, cCodCur, cPerlet, cHabilitacao)

Local nNota  := 0
Local cQuery := ""
Local aArea  := GetArea()

Default cHabilitacao := ""

cQuery := "SELECT JDF.JDF_NOTAPO "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " + RetSqlName("JDF") + " JDF "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JDF.JDF_FILIAL = '"   + xFilial("JDF") + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR.JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND JDF.JDF_CODIGO = JAR.JAR_EQVCON "
cQuery += " AND JDF.JDF_CONCEI = '" + cConceito + "' "
cQuery += " AND JDF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurCon2Not", .F., .F. )

If !CurCon2Not->(Eof())
	nNota := CurCon2Not->JDF_NOTAPO
Endif

CurCon2Not->( dbCloseArea() )

RestAreA( aArea )

Return nNota

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณAcaNot3Conณ Autor ณ Silvania Cristina     ณ Data ณ 02/07/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณConverte a nota numerica para conceito (letra)              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณAcaNot3Con(nNota, cCodCur, cPerlet, cHabilitacao)           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nNota        - Nota                                        ณฑฑ
ฑฑณ          ณ cCodCur      - Codigo do Curso                             ณฑฑ
ฑฑณ          ณ cPerlet      - Codigo do Periodo Letivo                    ณฑฑ
ฑฑณ          ณ cHabilitacao - Codigo da Habilitacao                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณAcademico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcaNot3Con(nNota, cCodCur, cPerlet, cHabilitacao)

Local cConceito := ""
Local cQuery    := ""
Local aArea     := GetArea()

Default cHabilitacao := ""

cQuery := "SELECT JDF.JDF_CONCEI, JDF.JDF_NOTAPO "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " + RetSqlName("JDF") + " JDF "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JDF.JDF_FILIAL = '" + xFilial("JDF") + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR.JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND JDF.JDF_CODIGO = JAR.JAR_EQVCON "
cQuery += " AND JDF.JDF_NOTINI <= " + Alltrim(Str(nNota))
cQuery += " AND JDF.JDF_NOTFIN >= " + Alltrim(Str(nNota))
cQuery += " AND JDF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurNot3Con", .F., .F. )

If !CurNot3Con->(Eof())
	cConceito := CurNot3Con->JDF_CONCEI
Endif

CurNot3Con->( dbCloseArea() )

RestArea( aArea )

Return cConceito

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao	 ณAcaNot2Apoณ Autor ณ Gustavo Henrique      ณ Data ณ 02/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณRetorna a nota de apontamento equivalente a nota passada    ณฑฑ
ฑฑณ          ณcomo parametro.                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณAcaNot2Apo(nNota, cCodCur, cPerlet, cHabilitacao)           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nNota        - Nota                                        ณฑฑ
ฑฑณ          ณ cCodCur      - Codigo do Curso                             ณฑฑ
ฑฑณ          ณ cPerlet      - Codigo do Periodo Letivo                    ณฑฑ
ฑฑณ          ณ cHabilitacao - Codigo da Habilitacao                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Gestao Educacional - Calculo da media                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcaNot2Apo(nNota, cCodCur, cPerlet, cHabilitacao)

Local nNotApo   := 0
Local cQuery    := ""
Local aArea     := GetArea()

Default cHabilitacao := ""

cQuery := "SELECT JDF.JDF_NOTAPO "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " + RetSqlName("JDF") + " JDF "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += " AND JDF.JDF_FILIAL = '" + xFilial("JDF") + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR.JAR_HABILI = '" + cHabilitacao + "' "
cQuery += " AND JDF.JDF_CODIGO = JAR.JAR_EQVCON "
cQuery += " AND JDF.JDF_NOTINI <= '" + Alltrim(Str(nNota)) + "' "
cQuery += " AND JDF.JDF_NOTFIN >= '" + Alltrim(Str(nNota)) + "' "
cQuery += " AND JDF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "CurNot2Apo", .F., .F. )

If !CurNot2Apo->(Eof())
	nNotApo := CurNot2Apo->JDF_NOTAPO
Endif

CurNot2Apo->( dbCloseArea() )

RestArea( aArea )

Return nNotApo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcBloqAlu บAutor  ณRodrigo Fazan       บ Data ณ  07/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que bloqueia o aluno caso o numero de dp seja maior  บฑฑ
ฑฑบ          ณque o numero maximo de dps e o JB5_MATPAG seja nao          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAcBloqAlu( ExpC1, ExpC2, ExpC3, ExpC4,ExpC5, ExpC6, ExpC7,  บฑฑ
ฑฑบ          ณExpC8)                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Numero do RA do aluno                               บฑฑ
ฑฑบ          ณExpC2 - Codigo do Curso                                     บฑฑ
ฑฑบ          ณExpC3 - Periodo Letivo                                      บฑฑ
ฑฑบ          ณExpC4 - Habilitacao                                         บฑฑ
ฑฑบ          ณExpC5 - Turma                                               บฑฑ
ฑฑบ          ณExpC6 - Numero Maximo de DPs permitidas                     บฑฑ
ฑฑบ          ณExpC7 - Periodo Letivo Anterior                             บฑฑ
ฑฑบ          ณExpC8 - Habilitacao do registro anterior                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa350, Acaa480                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AcBloqAlu(cRA, cCodCur, cPerlet, cHabili, cTurma, nMax, cPerAnt, cHabAnt, cFildes, lTransFil)
Local lRet    := .F. 
Local cFilJBE := Iif(!Empty(cFildes),cFildes, xFilial("JBE"))

// caso as variaveis abaixo venha em branco recebem o valor default
Default cPerAnt := cPerLet
Default cHabAnt := cHabili
Default lTransFil := .F.

If JBE->( dbSeek( cFilJBE + cRA + cCodCur + cPerLet + cHabili + cTurma) )

	// Quando nao existe o controle de alteracao manual, mantem sem analisar o aluno que 
	// estiver com acao judicial apresentada, para manter compatibilidade com quem 
	// nao criou o campo na base de dados.
	If JBE->( FieldPos("JBE_BLQMAN") ) > 0 .or. !JBE->JBE_TIPO$"36"	// Regular-Acao Judicial
		If AcBloq( cRA, cCodCur, cPerAnt, cHabAnt, nMax,, cFildes)
			ACBloqGrv( cRA, cCodCur, cPerLet, cHabili, cTurma, if( JBE->JBE_TIPO == "1", "2", if( JBE->JBE_TIPO == "4", "5", JBE->JBE_TIPO ) ), .F., cFildes )
			lRet:=.T.
		Else
			AcDesbloq(cRA, cCodCur, cPerLet, cHabili, cTurma, "1", .F., cFildes,lTransFil)
		EndIf
	Endif
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMedPai  บAutor  ณRafael Rodrigues    บ Data ณ 26/Jul/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula e retorna a media de uma disciplina pai             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : RA do aluno                                        บฑฑ
ฑฑบ          ณ ExpC2 : Curso vigente (do aluno e nao da disciplina)       บฑฑ
ฑฑบ          ณ ExpC3 : Periodo letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 : Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 : Turma                                              บฑฑ
ฑฑบ          ณ ExpC6 : Disciplina pai desejada                            บฑฑ
ฑฑบ          ณ ExpC7 : Ano letivo                                         บฑฑ
ฑฑบ          ณ ExpC8 : Periodo do ano                                     บฑฑ
ฑฑบ          ณ ExpC9 : Avaliacao (opcional)                               บฑฑ
ฑฑบ          ณ         Quando informado calcula a media da avaliacao      บฑฑ
ฑฑบ          ณ         Quando nao informado calcula a media final         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Caractere, com a media formatada ou o conceito             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACMedPai( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cCodDis, cAnoLet, cPeriod, cCodAva )
Local cQuery	:= ""										// String de query
Local cMedia	:= ""										// Variavel de retorno
Local nMedia	:= 0										// Media calculada
Local nPesos	:= 0										// Somatoria dos pesos para calculo da media
Local cCurPad	:= AcaCurPad( cCodCur )						// Curso padrao do curso vigente informado
Local lConceito	:= AcaIsConce( cCodCur, cPerLet )			// Flag se a avaliacao do curso eh por nota ou conceito
Local cAliasAnt	:= if( Empty( Alias() ), "JA2", Alias() )	// Alias anterior para ser reposicionado ao final
Local nInd      := 0                                        // indice do for - componentes curriculares
Local aCompMed  := {}										// guarda as medias por componente
Local cRegraAp  := ""  										// regra de aprovacao - componente
Local nMediaAp  := 0										// Media de aprovacao, segundo campo JAR_MEDAPR
Local aCompAtv	:= {}										// Array que armazenara informacoes sobre as atividades dos componentes curriculares
Local aCompDisc	:= {}										// Array que armazenara os totais de horas ou creditos de disciplinas cumpridos para determinado componente.
Local aRecPer	:= {}                            // Array que armazena o Ano Letivo e Periodo do Ano recuperado das Disciplinas Filhas cursadas no Componente.
Local cCurComp  := ""
Local cPerComp  := ""
Local cHabComp  := ""
Local cCurPesq  := ""
Local cPerPesq  := ""
Local cHabPesq  := ""
Local cOutCur   := ""
Local cOutPer   := ""
Local cOutHab   := ""
Local lOutCur   := .F.

Local cNomeArq   := "UpdGE04.LOG"
Default cTurma  := ""
Default cCodDis := ""
Default cAnoLet := ""
Default cPeriod := ""
Default cCodAva := ""

AcaLogTab( cNomeArq, "ACMedPai", "Inicio", "RA " + cNumRA  )

if ! TCCanOpen( RetSqlName('JI6') ) // verificar se a tabela existe no banco [-componentes curriculares-]
	
	if Empty( cCodAva )
		if JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery := "select distinct JC7_DISCIP, JC7_MEDFIM, JAE_PESO "
		else
			cQuery := "select distinct JC7_DISCIP, JC7_MEDFIM, 1 JAE_PESO "
		endif
		cQuery += " from "+ RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE "
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAE_DISPAI = '"+cCodDis+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurPad+"' "
		cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JC7_OUTCUR = ' ' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		
		cQuery += " union "
		
		if JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JC7_DISCIP, JC7_MEDFIM, JAE_PESO "
		else
			cQuery += "select distinct JC7_DISCIP, JC7_MEDFIM, 1 JAE_PESO "
		endif
		cQuery += "  from "+RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE "
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAE_DISPAI = '"+cCodDis+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurPad+"' "
		cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
		cQuery += "   and JAR_PERLET = JC7_OUTPER "
		cQuery += "   and JAR_HABILI = JC7_OUTHAB "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F. )
		
		nMedia := 0
		nPesos := 0
		
		while DISPAI->( !eof() )
			nMedia += DISPAI->JC7_MEDFIM * DISPAI->JAE_PESO
			nPesos += DISPAI->JAE_PESO
			DISPAI->( dbSkip() )
		end
		
		nMedia := nMedia / nPesos
		if ExistBlock("ACAA290a")
			nMedia := U_ACAA290A( nMedia, cCodCur, cPerLet, .T. ) // Criterios de arredondamento
		endif
		
		cMedia := if( lConceito, padL(AllTrim(NotCon(nMedia)),TamSX3("JC7_MEDFIM")[1]), padL(Transform(nMedia,PesqPict("JBS","JBS_NOTA")),TamSX3("JC7_MEDFIM")[1]))
		
		DISPAI->( dbCloseArea() )
	else
		if JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery := "select distinct JBS_NOTA, JAE_PESO "
		else
			cQuery := "select distinct JBS_NOTA, 1 JAE_PESO "
		endif
		cQuery += "  from "+RetSQLName("JBS")+" JBS, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE "
		cQuery += " where JBS_FILIAL = '"+xFilial("JBS")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAE_DISPAI = '"+cCodDis+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurPad+"' "
		cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JBS_CODAVA = '"+cCodAva+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JC7_OUTCUR = ' ' "
		cQuery += "   and JAR_CODCUR = JC7_CODCUR "
		cQuery += "   and JAR_PERLET = JC7_PERLET "
		cQuery += "   and JAR_HABILI = JC7_HABILI "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JBS_NUMRA  = JC7_NUMRA "
		cQuery += "   and JBS_CODCUR = JC7_CODCUR "
		cQuery += "   and JBS_PERLET = JC7_PERLET "
		cQuery += "   and JBS_HABILI = JC7_HABILI "
		cQuery += "   and JBS_TURMA  = JC7_TURMA "
		cQuery += "   and JBS_CODDIS = JC7_DISCIP "
		cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		
		cQuery += " union "
		
		if JAE->( FieldPos("JAE_PESO") ) > 0
			cQuery += "select distinct JBS_NOTA, JAE_PESO "
		else
			cQuery += "select distinct JBS_NOTA, 1 JAE_PESO "
		endif
		cQuery += "  from "+RetSQLName("JBS")+" JBS, "
		cQuery += 			RetSQLName("JC7")+" JC7, "
		cQuery += 			RetSQLName("JAH")+" JAH, "
		cQuery += 			RetSQLName("JAR")+" JAR, "
		cQuery += 			RetSQLName("JAE")+" JAE "
		cQuery += " where JBS_FILIAL = '"+xFilial("JBS")+"' "
		cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
		cQuery += "   and JAE_DISPAI = '"+cCodDis+"' "
		cQuery += "   and JAH_CURSO  = '"+cCurPad+"' "
		cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "   and JC7_CODCUR = JAH_CODIGO "
		cQuery += "   and JC7_PERLET = JC7_PERLET "
		cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
		cQuery += "   and JC7_HABILI = '"+cHabili+"' "
		cQuery += "   and JBS_CODAVA = '"+cCodAva+"' "
		cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
		cQuery += "   and JC7_DISCIP = JAE_CODIGO "
		cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
		cQuery += "   and JAR_PERLET = JC7_OUTPER "
		cQuery += "   and JAR_HABILI = JC7_OUTHAB "
		cQuery += "   and JAR_ANOLET = '"+cAnoLet+"' "
		cQuery += "   and JAR_PERIOD = '"+cPeriod+"' "
		cQuery += "   and JBS_NUMRA  = JC7_NUMRA "
		cQuery += "   and JBS_CODCUR = JC7_OUTCUR "
		cQuery += "   and JBS_PERLET = JC7_OUTPER "
		cQuery += "   and JBS_HABILI = JC7_OUTHAB "
		cQuery += "   and JBS_TURMA  = JC7_OUTTUR "
		cQuery += "   and JBS_CODDIS = JC7_DISCIP "
		cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAE.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F. )
		
		nMedia := 0
		nPesos := 0
		
		while DISPAI->( !eof() )
			nMedia += DISPAI->JBS_NOTA * DISPAI->JAE_PESO
			nPesos += DISPAI->JAE_PESO
			DISPAI->( dbSkip() )
		end
		
		nMedia := nMedia / nPesos
		if ExistBlock("ACAA290a")
			nMedia := U_ACAA290A( nMedia, cCodCur, cPerLet, .F. ) // Criterios de arredondamento
		endif
		
		cMedia := if( lConceito, padL(AllTrim(NotCon(nMedia)),TamSX3("JC7_MEDFIM")[1]), padL(Transform(nMedia,PesqPict("JBS","JBS_NOTA")),TamSX3("JC7_MEDFIM")[1]))
		
		DISPAI->( dbCloseArea() )
	endif
	
else // tratamento para componentes curriculares
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ4ฟ
	//ณcalcular a media de todos os componentesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ4ู
	aCompMed := ACCALCComp( cNumra, cCodCur, cPerlet, cHabili, cTurma )
	
	AcaLogTab( cNomeArq, "ACMedPai", "Inicio ForNext", "RA " + cNumRA  )
	for nInd := 1 to len( aCompMed )
		
		//Busca o curso, periodo e habilitacao que o aluno foi matriculado em determinado componente.
		aCurComp := AcBuscCur( aCompMed[nInd][1], aCompMed[nInd][4] )
		
		cCurComp := aCurComp[1] //Cod. Cur. em que o aluno estah cursando o componente
		cPerComp := aCurComp[2] //Per. Let. do curso em que o aluno estah cursando o componente
		cHabComp := aCurComp[3] //Habilitacao do curso em que o aluno estah cursando o componente
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerificar as regras de aprovacao do componente ( 1=componente; 2=Item a Item )ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cRegraAp := Posicione("JI3",1,xFilial("JI3")+cCurComp+cPerComp+cHabComp+aCompMed[nInd][1], "JI3_TIPAPR" )
		
		if !Empty(aCompMed[nInd][7]) //Se for disciplina que o aluno estah cursando em outro curso. JC7_OUTCUR
			lOutCur  := .T.
			cCurPesq := aCompMed[nInd][7] //OUTCUR
			cPerPesq := aCompMed[nInd][8] //OUTPER
			cHabPesq := aCompMed[nInd][9] //OUTHAB
			
			cOutCur  := aCompMed[nInd][7] //OUTCUR
			cOutPer  := aCompMed[nInd][8] //OUTPER
			cOutHab  := aCompMed[nInd][9] //OUTHAB
		else          
			lOutCur := .F.
			cCurPesq := aCompMed[nInd][4] //CODCUR
			cPerPesq := aCompMed[nInd][5] //PERLET
			cHabPesq := aCompMed[nInd][6] //HABILI
			
			cOutCur  := ""
			cOutPer  := ""
			cOutHab  := ""
		endif

		aRecPer	:= {}

		nMediaAp := Posicione("JAR",1,xFilial("JAR")+cCurPesq+cPerPesq+cHabPesq,"JAR_MEDAPR")
		
		//Primeiro verifica se o aluno possui alguma disciplina do componente com situacao "Reprov. por Falta"
		if ACVerStCom( cNumra, cCurComp, aCompMed[nInd][1], "3", lOutCur, cOutCur, cOutPer, cOutHab ) > 0 //::::: verifica qtas reprovadas por Falta
			JI6->( dbsetorder(1) )
			if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
				Reclock("JI6", .F. )
				aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
					
				/*****************************************************************************
				Recupera o total de horas ou creditos realizados para disciplinas*/
				aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
				
				//**********************************************************************************
			    //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
			    //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
			    //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
			    //Por esse motivo criamos a Function ACRecPer() 
			    //**********************************************************************************
			    aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
			    
				JI6->JI6_SITUAC := "4" //Reprovado por Falta
			 	JI6->JI6_ANOLET := aRecPer[1][1]
		  		JI6->JI6_PERIOD := aRecPer[1][2]
				JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
				JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das ativida							
				JI6->JI6_MEDFIM := aCompMed[nInd][2]
				JI6->( Msunlock() )  
			endif
		else
		
			if cRegraAp == "1" // por componente, calcular a media e comparar com JAR_MEDAPR
				
				/**********************************************************************************************
				Verifica se existe atividades ligadas ao componentes e se as mesmas foram cumpridas*/
				
				if aCompMed[nInd][2] > 0 // media calculada, atualizar tabela JI6
					JI6->( dbsetorder(1) )
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )
							
							JI6->JI6_MEDFIM := aCompMed[nInd][2]
					    	aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
					    							
							/***********************************************************************************
							Verifica a necessidade e o cumprimento das atividades dos componentes curriculares*/
						    if aCompMed[nInd][2] >= nMediaAp
								If aCompAtv[1] == .T. //Cumpriu todas as atividades
								   //**********************************************************************************
								   //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
								   //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
								   //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
								   //Por esse motivo criamos a Function ACRecPer() 
								   //**********************************************************************************
								   aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
							       
							       JI6->JI6_SITUAC := "2" // Aprovado
								   JI6->JI6_ANOLET := aRecPer[1][1]
								   JI6->JI6_PERIOD := aRecPer[1][2]
								   /*****************************************************************************
								   Recupera o total de horas ou creditos realizados para disciplinas*/
								   aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
								   JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
								   JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das atividades, se houver
								Else
									JI6->JI6_SITUAC := "1" //Cursando
									JI6->JI6_ANOLET := ""
								 	JI6->JI6_PERIOD := ""
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa a carga cumprida como zero, caso ja houve algum apontamento anterior
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa os creditos cumpridos como zero, caso ja houve algum apontamento anterior
								Endif
							else
	 						    //**********************************************************************************
							    //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
							    //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
							    //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
							    //Por esse motivo criamos a Function ACRecPer() 
							    //**********************************************************************************
							    aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
								
								JI6->JI6_SITUAC := "3" //Reprovado por nota
								JI6->JI6_ANOLET := aRecPer[1][1]
								JI6->JI6_PERIOD := aRecPer[1][2]
								/*****************************************************************************
								Recupera o total de horas ou creditos realizados para disciplinas*/
								aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
								JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
								JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das ativida
							endif
							JI6->( Msunlock() )
						endif
					endif
				else // nao tem media, zerar conforme calculo do sistema
					JI6->( dbsetorder(1) )
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )
							If !aCompMed[nInd][3]
								JI6->JI6_MEDFIM := aCompMed[nInd][2]
								JI6->JI6_SITUAC := "1" // cursando
								JI6->JI6_ANOLET := ""
							 	JI6->JI6_PERIOD := ""
								JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa a carga cumprida como zero, caso ja houve algum apontamento anterior
								JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa os creditos cumpridos como zero, caso ja houve algum apontamento anterior												
							else
								aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
								aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
								JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
								JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das ativida							
								JI6->JI6_MEDFIM := aCompMed[nInd][2]
								JI6->JI6_SITUAC := "3" // Reprovado por Nota						
							Endif
							JI6->( Msunlock() )
						endif
					endif
				endif
			elseif cRegraAp == "2" // item a item, verificar situacoes na grade do aluno
				if ACVerStCom( cNumra, cCurComp, aCompMed[nInd][1], "1", lOutCur, cOutCur, cOutPer, cOutHab ) > 0 // ::::: verifica qtas cursando
					JI6->( dbsetorder(1) )
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )
							JI6->JI6_MEDFIM := aCompMed[nInd][2]
							JI6->JI6_SITUAC := "1" //1=Cursando
							JI6->JI6_ANOLET := ""
						 	JI6->JI6_PERIOD := ""
							JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa a carga cumprida como zero, caso ja houve algum apontamento anterior
							JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa os creditos cumpridos como zero, caso ja houve algum apontamento anterior
							JI6->( Msunlock() )
						endif
					endif
				elseif ACVerStCom( cNumra, cCurComp, aCompMed[nInd][1], "2", lOutCur, cOutCur, cOutPer, cOutHab ) > 0 //::::: verifica qtas reprovadas por nota
				    //**********************************************************************************
				    //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
				    //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
				    //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
				    //Por esse motivo criamos a Function ACRecPer() 
				    //**********************************************************************************
				    aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
					
					JI6->( dbsetorder(1) )
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )
							JI6->JI6_MEDFIM := aCompMed[nInd][2]
					        JI6->JI6_SITUAC := "3" //Reprovado por nota
						    JI6->JI6_ANOLET := aRecPer[1][1]
						    JI6->JI6_PERIOD := aRecPer[1][2]
						    /*****************************************************************************
						    Recupera o total de horas ou creditos realizados para disciplinas*/
						    aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
							aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
						    JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
						    JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das atividades, se houver
						endif
					endif				
				
				elseif aCompMed[nInd][2] > 0 // media calculada, atualizar tabela JI6
					JI6->( dbsetorder(1) )
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )
							
							JI6->JI6_MEDFIM := aCompMed[nInd][2]
					    	aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
					    							
							/***********************************************************************************
							Verifica a necessidade e o cumprimento das atividades dos componentes curriculares*/
						    if aCompMed[nInd][2] >= nMediaAp
								If aCompAtv[1] == .T. //Cumpriu todas as atividades
								   //**********************************************************************************
								   //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
								   //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
								   //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
								   //Por esse motivo criamos a Function ACRecPer() 
								   //**********************************************************************************
								   aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
								   
							       JI6->JI6_SITUAC := Iif(JI6->JI6_SITUAC=="8","8","2") // Se componente estiver dispensado mantem, senao eh Aprovado
								   JI6->JI6_ANOLET := aRecPer[1][1]
								   JI6->JI6_PERIOD := aRecPer[1][2]
								   /*****************************************************************************
								   Recupera o total de horas ou creditos realizados para disciplinas*/
								   aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
								   JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
								   JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das atividades, se houver
								Else
									JI6->JI6_SITUAC := "1" //Cursando
									JI6->JI6_ANOLET := ""
								 	JI6->JI6_PERIOD := ""
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa a carga cumprida como zero, caso ja houve algum apontamento anterior
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa os creditos cumpridos como zero, caso ja houve algum apontamento anterior
								Endif
							else
							    //**********************************************************************************
							    //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
							    //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
							    //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
							    //Por esse motivo criamos a Function ACRecPer() 
							    //**********************************************************************************
							    aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
								   
								JI6->JI6_SITUAC := "3" //Reprovado por nota
								JI6->JI6_ANOLET := aRecPer[1][1]
								JI6->JI6_PERIOD := aRecPer[1][2]
								/*****************************************************************************
								Recupera o total de horas ou creditos realizados para disciplinas*/
								aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
								JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
								JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das ativida
							endif
							JI6->( Msunlock() )
						endif
					endif
				else // ::::: aprovadas
					if JI6->( dbseek( xFilial("JI6")+cNumra+cCurComp+aCompMed[nInd][1] ) )
						if Reclock("JI6", .F. )					
						    if aCompMed[nInd][2] >= nMediaAp
						    	aCompAtv :=  AcCompAtiv(cNumra, aCompMed[nInd][4], aCompMed[nInd][5], aCompMed[nInd][6], aCompMed[nInd][1])
								If aCompAtv[1] == .T.  //Cumpriu todas as atividades						
								    //**********************************************************************************
								    //Recuperar Ano Letivo e Periodo do Ano das Disciplinas Cursada no Componente:
								    //Um componente pode ser composto por mais de uma disciplina, sendo assim, uma
								    //disciplina pode ser cursada em um ano letivo e perํodo do ano diferente da outra.  
								    //Por esse motivo criamos a Function ACRecPer() 
								    //**********************************************************************************
								    aRecPer := ACRecPer(cNumra, aCompMed[nInd][1], cCurPesq, cPerPesq, cHabPesq)
								   
									JI6->JI6_MEDFIM := aCompMed[nInd][2]
									JI6->JI6_SITUAC := "2" //2=Aprovado
									JI6->JI6_ANOLET := aRecPer[1][1]
								 	JI6->JI6_PERIOD := aRecPer[1][2]
									/*****************************************************************************
									Recupera o total de horas ou creditos realizados para disciplinas*/
									aCompDisc := AcCompDiscHs( cNumra, cCurComp, cPerComp, cHabComp, aCompMed[nInd][1], lOutCur, cOutCur, cOutPer, cOutHab )
									JI6->JI6_CHREAL := aCompDisc[1] + aCompAtv[2] //Soma a carga horaria das atividades, se houver
									JI6->JI6_CRREAL := aCompDisc[2] + aCompAtv[3] //Soma os creditos das atividades, se houver
								Else
									JI6->JI6_SITUAC := "1" //1=Cursando
									JI6->JI6_ANOLET := ""
								 	JI6->JI6_PERIOD := ""
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa a carga cumprida como zero, caso ja houve algum apontamento anterior
									JI6->JI6_CHREAL := 0   //Se o aluno esta cursando, deixa os creditos cumpridos como zero, caso ja houve algum apontamento anterior
								Endif
								JI6->( Msunlock() )  
							Endif
						endif
					endif	
				endif
			endif
		endif
	next nInd
	
	AcaLogTab( cNomeArq, "ACMedPai", "Fim ForNext", "RA " + cNumRA  )
endif
                                                                           
AcaLogTab( cNomeArq, "ACMedPai", "Fim", "RA " + cNumRA  )

// Apos um dbCloseArea ้ necessแrio ativar algum alias para evitar problemas.
dbSelectArea( cAliasAnt )

Return cMedia

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVerSitDiบAutor  ณRafael Rodrigues    บ Data ณ 26/Jan/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica na JC7 a situacao do aluno na disciplina.          บฑฑ
ฑฑบ          ณRetorna o conteudo do campo JC7_SITUAC                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณA funcao foi criada para verificar se o aluno jแ foi aprova-บฑฑ
ฑฑบ          ณdo na disciplina em algum perํodo letivo do curso, impedindoบฑฑ
ฑฑบ          ณque o mesmo seja matriculado de forma indevida.             บฑฑ
ฑฑบ          ณFunciona em conjunto com o parโmetro MV_ACVALDI             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: RA do aluno                                          บฑฑ
ฑฑบ          ณExpC2: Curso Vigente                                        บฑฑ
ฑฑบ          ณExpC3: Habilitacao                                          บฑฑ
ฑฑบ          ณExpC4: Disciplina                                           บฑฑ
ฑฑบ          ณExpC5: Situacao a ser filtrada                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณL๓gico, retorna se encontrou a situacao solicitada          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMovimenta็ใo de Aluno                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVerSitDi( cNumRA, cCodCur, cHabili, cDiscip, cSituac )
Local lRet		:= .F.						// Variavel de retorno da fun็ใo
Local cQuery	:= ""						// Expressao da query
Local cArqTrb	:= CriaTrab(,.F.)			// Alias temporario para a query
Local cAlias   	:= Alias()					// Alias antes da chamada da rotina

cQuery := "select distinct JC7_SITUAC "
cQuery += "  from "
cQuery += RetSQLName( "JC7" )+" JC7 "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_HABILI = '"+cHabili+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
cQuery += "   and JC7_SITUAC = '"+cSituac+"' "
cQuery += "   and D_E_L_E_T_ = ' ' "

DbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )

If !(cArqTrb)->( EoF() )
	lRet := .T.
End

(cArqTrb)->( DbCloseArea() )

If !Empty(cAlias)
	DbSelectArea( cAlias )
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACExcApo  บAutor  ณRodrigo Fazan       บ Data ณ  12/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica parametro MV_ACDTAPO, e permite ou bloqueia        บฑฑ
ฑฑบ          ณa alter็ใo do apontamentos de notas                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA290, ACAA760,ACAA590                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACExcApo(cCodCur, cPerlet, cHabili, cTurma)
Local lRet := .T. // retorno da funcao

// posiciona JBK para verificar a grade de aulas
if GetNewPar("MV_ACDTAPO",2) == 1
	JBK->( dbSetOrder(1) )
	JBK->( dbSeek(xFilial("JBK")+cCodCur+cPerlet+cHabili+cTurma ) )
	
	if JBK->JBK_ATIVO == "2"
		Aviso(STR0006,STR0007,{"OK"}) //"Aviso!"###"Este apontamento nใo pode ser alterado devido a grade de aulas estar desabilitada"
		lRet:=.F.
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACBloqWnd บAutor  ณRafael Rodrigues    บ Data ณ 20/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDa manutencao nos possiveis bloqueios de matricula do aluno บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMovimentacao de Alunos                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACBloqWnd( cNumRa, cCodCur, cPerLet, cHabili, cTurma, cTipo, lGrava )
Local aCposEnc	:= {}
Local cValid
Local oEnchoice
Local oDlgBloq
Local nOpcA		:= 0
Local lRet		:= .F.
Local cCBOX

Default cTipo	:= ""
Default lGrava	:= .T.

// Tenta localizar a matricula do aluno
if !ACGetJBE( cNumra, cCodCur, cPerLet, cHabili, cTurma, {"1","2","5"} )
	Aviso(STR0008,STR0040+Chr(13)+STR0041+Chr(13)+STR0042,{"Ok"},3)	//"Problema"###"Os dados de matrํcula informados nใo correspondem a uma matrํcula que pode ter manuten็ใo de bloqueio."###"O aluno deve estar ativo ou jแ ter concluํdo o perํodo letivo informado."###"Verifique se o periodo letivo selecionado estแ correto."
	Return lRet
endif

if Empty( cTipo )
	cTipo := JBE->JBE_TIPO
endif

// Adiciona, somente para esta tela, um valid no campo JBE_TIPO que atualiza a descricao de ajuda
SX3->( dbSeek( "JBE_TIPO" ) )
cValid := if( !Empty(SX3->X3_VALID), "("+Alltrim(SX3->X3_VALID)+") .and. ", "" )+"ACBloqVld( M->JBE_TIPO, @M->JBE_MENSAG )"

cCBOX := "0="+STR0039+";"+ACX5ToCBox("FW")	//"Automแtico"

aAdd( aCposEnc, {	SX3->X3_TITULO,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_PICTURE,;
					&( "{|| "+cValid+" }"),;
					.T.,;				// Obrigat
					SX3->X3_NIVEL,;
					SX3->X3_RELACAO,;
					"",;
					{|| .T. },;			// When
					.F.,;				// Visual
					.F.,;				// Chave
					cCBOX,;
					0,;					// Folder
					.F.,;				// Nao altera
					SX3->X3_PICTVAR } )

SX3->( dbSeek( "JBE_MENSAG" ) )
aAdd( aCposEnc, {	STR0038,;									//"Ajuda"
					SX3->X3_CAMPO,;
					"M",;
					60,;
					0,;
					"",;
					{||  },;
					.F.,;				// Obrigat
					0,;
					"",;
					"",;
					{|| .T. },;			// When
					.F.,;				// Visual
					.F.,;				// Chave
					"",;
					0,;					// Folder
					.F.,;				// Nao altera
					"" } )

oDlgBloq := MsDialog():New( 0, 0, 160, 480, STR0037,,,,,,,,,.T.,,,)	//"Bloqueio de perํodo"
oDlgBloq:lCentered := .T.
oDlgBloq:bInit := {|| EnchoiceBar( oDlgBloq, { || nOpca := 1, oDlgBloq:End() }, { || oDlgBloq:End() }) }

M->JBE_TIPO		:= cTipo
M->JBE_MENSAG	:= ""

// Atualiza pela primeira vez a mensagem explicativa
ACBloqVld( M->JBE_TIPO, @M->JBE_MENSAG )

oEnchoice := MsMGet():New("JBE",,4,,,,,{013,000,082,242},,,,,,,,,,,,.T.,aCposEnc )
oDlgBloq:Activate()

if nOpcA == 1
	cTipo := M->JBE_TIPO
	if lGrava
		// Quando tipo automatico, verifica com a ACBloqAlu, exceto para periodo letivo 01, que nunca bloqueia
		if cTipo == "0"	// Automatico
			if cPerLet == "01"
				lRet := ACBloqGrv( cNumRA, cCodCur, cPerLet, cHabili, cTurma, "1", .F. )
			else
				// Posiciona a JAR no periodo letivo anterior
				JAR->( dbSetOrder(1) )
				if JAR->( !dbSeek(xFilial("JAR")+cCodCur+StrZero(Val(cPerLet)-1,2)+cHabili ) )
					JAR->( dbSeek(xFilial("JAR")+cCodCur+StrZero(Val(cPerLet)-1,2) ) )
				endif
				AcBloqAlu( cNumRA, cCodCur, cPerlet, cHabili, cTurma, JAR->JAR_DPMAX, JAR->JAR_PERLET, JAR->JAR_HABILI )
				lRet := .T.
			endif
		else
			lRet := ACBloqGrv( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cTipo, cTipo <> "0" )
		endif
	else
		lRet := .T.
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACBloqVld บAutor  ณRafael Rodrigues    บ Data ณ 20/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o tipo de matricula escolhido na janela de bloqueio. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณBloqueio de periodo                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACBloqVld( cTipo, cMensagem )
Local aDTipos	:= {}

aAdd( aDTipos, STR0030 )	//"Nesta op็ใo o sistema definirแ automaticamente qual o tipo de matrํcula deve ser utilizado. As demais op็๕es permitem definir manualmente um tipo."
aAdd( aDTipos, STR0031 )	//"A matrํcula 'Regular' permite que o do aluno curse todas suas disciplinas seguindo as regras normais do sistema, devendo apenas respeitar os pr้-requisitos e co-requisitos normalmente."
aAdd( aDTipos, STR0032 )	//"A matrํcula 'Depend๊ncia' bloqueia o perํodo letivo do aluno para que ele curse apenas depend๊ncias. Nesta situa็ใo todas as disciplinas do perํodo atual serใo eliminadas da grade do aluno e s๓ serใo permitidas matrํculas em depend๊ncias, adapta็๕es ou tutorias, at้ que haja o desbloqueio do perํodo ou uma anแlise de grade curricular que o libere deste status."
aAdd( aDTipos, STR0033 )	//"A matrํcula 'Regular por a็ใo judicial de DP' deixa o aluno em status regular, mas registra que esta situa็ใo se deve ao fato do aluno ter apresentado uma liminar judicial que lhe concedeu o direito de sair do status de bloqueio de depend๊ncias."
aAdd( aDTipos, STR0034 )	//"A matrํcula 'Regular por a็ใo judicial FIN' deixa o aluno em status regular, mas registra que esta situa็ใo se deve ao fato do aluno ter apresentado uma liminar judicial que lhe concedeu o direito de sair do status de bloqueio por d้bitos financeiros."
aAdd( aDTipos, STR0035 )	//"A matrํcula 'Depend๊ncia por a็ใo judicial FIN' bloqueia o perํodo letivo do aluno para que ele curse apenas depend๊ncias, mas registra que esta situa็ใo se deve ao fato do aluno ter apresentado uma liminar judicial que lhe concedeu o direito de sair do status de bloqueio por d้bitos financeiros."
aAdd( aDTipos, STR0036 )	//"A matrํcula 'Regular por a็ใo judicial DP e FIN' deixa o aluno em status regular, mas registra que esta situa็ใo se deve ao fato do aluno ter apresentado uma ou mais liminares judiciais que lhe concederam o direito de sair dos status de bloqueio por depend๊ncias e por d้bitos financeiros."

cMensagem := aDTipos[Val(cTipo)+1]

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACBloqGrv บAutor  ณRafael Rodrigues    บ Data ณ 21/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o bloqueio de periodo de um aluno.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMovimentacao de alunos, requerimentos, promocao, dossie     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACBloqGrv( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cTipo, lBlqMan, cFildes )
Local lRet		:= .T.
Local cOldSit	:= if( cTipo$"25", "123456", "A" )
Local cNewSit	:= if( cTipo$"25", "A", "1" )
Local i
Local aDiscip	:= {}
Local cFilJC7 := Iif(!Empty(cFildes),cFildes, xFilial("JC7"))
Local cFilJAS := Iif(!Empty(cFildes),cFildes, xFilial("JAS"))

Default lBlqMan := .F.

// Posiciona o JBE no registro correto (ignora os trasnferidos, trancados, cancelados etc)
lRet := ACGetJBE( cNumra, cCodCur, cPerLet, cHabili, cTurma, {"1","2","5"},,, cFildes )

if lRet
	RecLock("JBE",.F.)
	JBE->JBE_TIPO := cTipo
	if JBE->( FieldPos("JBE_BLQMAN") ) > 0
		JBE->JBE_BLQMAN := if( lBlqMan, "1", "2" )
	endif
	JBE->(MsUnlock())
	
	JC7->( dbSetOrder(1) )
	JC7->( dbSeek( cFilJC7+cNumRA+cCodCur+cPerLet+cHabili+cTurma ) )
	While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == cFilJC7+cNumRA+cCodCur+cPerLet+cHabili+cTurma )
		If JC7->JC7_SITDIS == "010" .and. JC7->JC7_SITUAC$cOldSit	// So disciciplinas regulares que estejam ativas
			RecLock("JC7",.F.)
			JC7->JC7_SITUAC := cNewSit
			JC7->( msUnlock() )
			
			if JC7->JC7_SITUAC == "1" .and. aScan( aDiscip, {|x| x[5] == JC7->JC7_DISCIP } ) == 0
				if Empty( JC7->JC7_OUTCUR )
					JC7->( aAdd( aDiscip, { JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, "2" } ) )
				else
					JC7->( aAdd( aDiscip, { JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR, JC7_DISCIP, "1" } ) )
				endif
			endif
		EndIf
		JC7->(dbSkip())
	End
	
	// recalcula a situa็ใo final das disciplinas reativadas
	for i := 1 to len( aDiscip )
		AcaCalcMedia( aDiscip[i,1], aDiscip[i,2], aDiscip[i,3], aDiscip[i,4], aDiscip[i,5], {cNumra, aDiscip[i,6]}, if( Posicione("JAS",2,cFilJAS+aDiscip[i,1]+aDiscip[i,2]+aDiscip[i,3]+aDiscip[i,5],"JAS_TIPNOT")=="1","4","1"), .T., 4, .F. )
	next i
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGetJBE  บAutor  ณRafael Rodrigues    บ Data ณ 21/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza e posiciona a tabela JBE no registro do aluno      บฑฑ
ฑฑบ          ณde acordo com as opcoes passadas para filtro dos campos     บฑฑ
ฑฑบ          ณJBE_ATIVO e JBE_SITUAC                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGetJBE( cNumra, cCodCur, cPerLet, cHabili, cTurma, aAtivo, aSituac, cSeq, cFildes )
Local cQuery	:= ""
Local cAtivoIn	:= ""
Local cSituacIn	:= ""
Local i
Local cArqTrb	:= CriaTrab(,.F.)
Local lRet		:= .F.
Local cFilJBE := Iif(!Empty(cFildes),cFildes, xFilial("JBE"))

Default cCodCur	:= ""
Default cPerLet	:= ""
Default cHabili	:= ""
Default cTurma 	:= ""
Default aAtivo  := {"1","2","3","4","5","6","7","8","9","A","B"}
Default aSituac	:= {"1","2"}
Default cSeq 	:= ""

for i := 1 to len( aAtivo )
	cAtivoIn += "'"+aAtivo[i]+if( i < len(aAtivo), "',","'" )
next i

for i := 1 to len( aSituac )
	cSituacIn += "'"+aSituac[i]+if( i < len(aSituac), "',","'" )
next i

cQuery := "Select Min( R_E_C_N_O_ ) REC "
cQuery += "  from "+RetSQLName("JBE")
cQuery += " where JBE_FILIAL = '"+cFilJBE+"' "
cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JBE_ATIVO  in ("+cAtivoIn+") "
cQuery += "   and JBE_SITUAC in ("+cSituacIn+") "
if !Empty( cCodcur )
	cQuery += "   and JBE_CODCUR = '"+cCodCur+"' "
endif
if !Empty( cPerLet )
	cQuery += "   and JBE_PERLET = '"+cPerLet+"' "
endif
if !Empty( cHabili )
	cQuery += "   and JBE_HABILI = '"+cHabili+"' "
endif
if !Empty( cTurma )
	cQuery += "   and JBE_TURMA  = '"+cTurma+"' "
endif
if !Empty( cSeq ) .and. JBE->( FieldPos("JBE_SEQ") ) > 0
	cQuery += "   and JBE_SEQ  = '"+cSeq+"' "
endif
cQuery += "   and D_E_L_E_T_ = ' '"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )

if (cArqTrb)->( !eof() ) .and. !Empty( (cArqTrb)->REC )
	lRet := .T.
	JBE->( dbGoTo( (cArqTrb)->REC ) )
endif
(cArqTrb)->( dbCloseArea() )
dbSelectArea("JBE")

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACX5ToCBoxบAutor  ณRafael Rodrigues    บ Data ณ 21/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTransforma uma tabela do SX5 em um combobox                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACX5ToCBox( cTabela )
Local cCBOX := ""

SX5->( dbSetOrder(1) )
SX5->( dbSeek( xFilial("SX5")+cTabela ) )
while SX5->( !eof() .and. X5_FILIAL+X5_TABELA == xFilial("SX5")+cTabela )
	cCBOX += Alltrim(SX5->X5_CHAVE)+"="+Alltrim(Tabela(cTabela,Alltrim(SX5->X5_CHAVE),.F.))+";"
	SX5->( dbSkip() )
end
cCBOX := Left( cCBOX, Len( cCBOX ) - 1 )
Return cCBOX

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACToArray บAutor  ณRafael Rodrigues    บ Data ณ 23/Fev/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTransforma uma tabela em array para uso em combobox         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACToArray( cAlias, nIndex, cChave, bRet, lBranco, bFiltro )
Local aArea		:= (cAlias)->( GetArea() )
Local aRet		:= {}

Default nIndex	:= 1
Default cChave	:= ""
Default lBranco	:= .F.
Default bFiltro	:= {|| .T. }

if lBranco
	aAdd( aRet, "" )
endif

(cAlias)->( dbSetOrder(nIndex) )
(cAlias)->( dbSeek( xFilial(cAlias)+cChave ) )
while (cAlias)->( !eof() .and. Left(&(IndexKey()),Len(xFilial(cAlias)+cChave)) <= xFilial(cAlias)+cChave )
	if Eval( bFiltro )
		aAdd( aRet, (cAlias)->( Eval(bRet) ) )
	endif
	(cAlias)->( dbSkip() )
end

(cAlias)->( RestArea(aArea) )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACSetSitu บAutor  ณRafael Rodrigues    บ Data ณ 26/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera o status de matricula de um aluno, podendo ser por   บฑฑ
ฑฑบ          ณTrancamento, Desistencia, Cancelamento, Retorno etc etc etc บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACSetSitu( nRecJBE, cTipoOper, cBEAtivo, cBESituac, cBETipo, aRecJC7, cNumReq, cCurDes, cPerDes, cHabDes, cTurDes, cObs, cTpTrans )

Local lRet		:= .T.
Local cQuery	:= ""
Local cArqTrb	:= CriaTrab(,.F.)
Local cSeq		:= ""
Local i
Local aCurOri	:= {}
Local cIdent    := ""
Local lVerif    := .T.
Local lExistJI6	:= TCCanOpen(RetSqlName("JI6"))
Local lExistJI3	:= TCCanOpen(RetSqlName("JI3"))

Default cBEAtivo	:= ""
Default cBESituac	:= ""
Default cBETipo		:= ""
Default aRecJC7		:= {}
Default cNumReq		:= ""
Default cCurDes		:= ""
Default cPerDes		:= ""
Default cHabDes		:= ""
Default cTurDes		:= ""
Default cObs		:= ""
Default cTpTrans    := ""

JBE->( dbGoTo( nRecJBE ) )
if JBE->( !eof() )
	
	for i := 1 to len( aRecJC7 )
		JC7->( dbGoTo( aRecJC7[i,1] ) )
		if JC7->( eof() )
			lRet := .F.
			exit
		endif
	next i
	
	if lRet
		begin transaction
		
		nLenSX8 := GetSX8Len()
		
		RecLock( "JHT", .T. )
		JHT->JHT_FILIAL	:= xFilial("JHT")
		JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
		JHT->JHT_TIPO	:= cTipoOper
		JHT->JHT_NUMRA	:= JBE->JBE_NUMRA
		JHT->JHT_CODCUR	:= JBE->JBE_CODCUR
		JHT->JHT_PERLET	:= JBE->JBE_PERLET
		JHT->JHT_HABILI	:= JBE->JBE_HABILI
		JHT->JHT_TURMA	:= JBE->JBE_TURMA
		JHT->JHT_SEQ	:= if(JBE->( FieldPos("JBE_SEQ") ) > 0,JBE->JBE_SEQ,"")
		JHT->JHT_DATA	:= Date()
		JHT->JHT_HORA	:= Time()
		JHT->JHT_USER	:= cUserName
		JHT->JHT_NUMREQ	:= cNumReq
		JHT->JHT_CURDES	:= cCurDes
		JHT->JHT_PERDES	:= cPerDes
		JHT->JHT_HABDES	:= cHabDes
		JHT->JHT_TURDES	:= cTurDes
		JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
		JHT->JHT_BESITU	:= JBE->JBE_SITUAC
		JHT->JHT_BETIPO	:= JBE->JBE_TIPO
		
		if !Empty( Alltrim( cObs ) )
			MSMM(,TamSx3("JHT_OBSERV")[1],, Alltrim( cObs ),1,,,"JHT","JHT_MEMO1")
		endif
		
		JHT->( msUnlock() )
		
		while GetSX8Len() > nLenSX8
			ConfirmSX8()
		end
		
		// Fim da gravacao da JHT
		RecLock("JBE",.F.)
		if !Empty( cBEAtivo )
			JBE->JBE_ATIVO	:= cBEAtivo
		endif
		if !Empty( cBESituac )
			JBE->JBE_SITUAC	:= cBESituac
		endif
		if !Empty( cBETipo )
			JBE->JBE_TIPO := cBETipo
		endif
		if !Empty( cTpTrans )
			JBE->JBE_TPTRAN := cTpTrans
		endif 
		if cTipoOper $ "201/203" 			
			JBE->JBE_MENSAG := iif(cTipoOper=="201","Trancamento de Matricula #"+DtoC(dDatabase),"Desistencia de Curso #"+DtoC(dDatabase))					
		endif
		JBE->( msUnlock() )
		
		If JBE->JBE_ATIVO <> "1"
			If TCCanOpen(RetSqlName("JJ2"))
				JJ2->( dbSetOrder( 1 ) )
	   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
	   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
						RecLock( "JJ2", .F. )	
						JJ2->JJ2_ATIVO  := "2"	
		   				JJ2->( MsUnlock() )
		   			   
		   				JJ2->(dbSkip())
		   			End 
		   		   
		   			cQuery1 := " UPDATE "
			   		cQuery1 += " " + RetSQLName("SE1") + " "
			   		cQuery1 += " SET E1_NUMPRO = '' "
					cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
					cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
				   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
				  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
				   	
					TcSqlExec( cQuery1 ) 
					
			    Endif
			Endif
		Endif
		for i := 1 to len( aRecJC7 )
			JC7->( dbGoTo( aRecJC7[i,1] ) )
			
			cQuery := "Select Min( JHU_SEQDIS ) SEQ "
			cQuery += "  from "
			cQuery += RetSQLName("JHT")+" JHT, "
			cQuery += RetSQLName("JHU")+" JHU "
			cQuery += " where JHT_FILIAL = '"+xFilial("JHT")+"' and JHT.D_E_L_E_T_ = ' '"
			cQuery += "   and JHU_FILIAL = '"+xFilial("JHU")+"' and JHU.D_E_L_E_T_ = ' '"
			cQuery += "   and JHT_NUM    = JHU_NUM "
			cQuery += "   and JHT_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JHT_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JHT_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JHT_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JHT_TURMA  = '"+JBE->JBE_TURMA+"' "
			cQuery += "   and JHU_CODDIS = '"+JC7->JC7_DISCIP+"' "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
				cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
			else
				cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
			endif
			(cArqTrb)->( dbCloseArea() )
			dbSelectAreA("JC7")			 // Sempre, depois de um dbCloseArea, coloque um dbSelectArea qualquer
			
			if lExistJI6
				if cIdent <> JBE->JBE_NUMRA+JBE->JBE_CODCUR
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณComponentes Curricularesณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					JI6->( dbSetOrder(1) )
					JAS->( dbSetOrder(8) )
					JI6->( dbSeek(xFilial("JI6")+JBE->JBE_NUMRA+JBE->JBE_CODCUR) )
					
					while JI6->( !eof() .and. JI6_FILIAL+JI6_NUMRA+JI6_CODCUR == xFilial("JI6")+JBE->JBE_NUMRA+JBE->JBE_CODCUR  )
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVarre tabela JI3 Componentes X Disciplinasณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						JAS->( dbSeek(xFilial("JAS")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JI6->JI6_COMP) )
						while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP == xFilial("JI6")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JI6->JI6_COMP  )
							RecLock( "JHU", .T. )
							JHU->JHU_FILIAL	 := xFilial("JHU")
							JHU->JHU_NUM	 := JHT->JHT_NUM
							JHU->JHU_CODDIS	 := JAS->JAS_CODDIS
							JHU->JHU_SEQDIS	 := cSeq
							JHU->JHU_C7SITD	 := Posicione("JC7",4,xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JAS->JAS_CODDIS,"JC7_SITDIS")
							JHU->JHU_C7SITU	 := Posicione("JC7",4,xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JAS->JAS_CODDIS,"JC7_SITUAC")
							JHU->JHU_COMP    := JI6->JI6_COMP
							JHU->( msUnlock() )
							JAS->( dbSkip() )
						end
						JI6->( dbSkip() )
					end
					cIdent := JBE->JBE_NUMRA+JBE->JBE_CODCUR
				endif
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica็ใo de Disciplinas Pre-existentes na tabela de Log / JC7 JHU.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if JHU->( dbSeek(xFilial("JHU")+JHT->JHT_NUM+JC7->JC7_DISCIP ) )
					//Caso existam Disciplinas identicas durante o cadastro, elimina os valores anteriores e recadastra na tabela de Log
					RecLock("JHU", .F.)
					JHU->( DbDelete() )
					JHU->( MsUnLock() )
				endif
				
				RecLock( "JHU", .T. )
				JHU->JHU_FILIAL	 := xFilial("JHU")
				JHU->JHU_NUM	 := JHT->JHT_NUM
				JHU->JHU_CODDIS	 := JC7->JC7_DISCIP
				JHU->JHU_SEQDIS	 := cSeq
				JHU->JHU_C7SITD	 := JC7->JC7_SITDIS
				JHU->JHU_C7SITU	 := JC7->JC7_SITUAC
				JHU->( msUnlock() )
			endif
			
			if !Empty( JC7->JC7_CURORI ) .and. aScan( aCurOri, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]+x[9]+x[10] == JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI ) } ) == 0
				aAdd( aCurOri, { JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CURORI, JC7->JC7_PERORI, JC7->JC7_HABORI, JC7->JC7_TURORI, JC7->JC7_DISORI, JC7->JC7_SITDIS } )
			endif
			
			if JC7->JC7_SITUAC == "1"//Cursando
			RecLock("JC7",.F.)
			if !Empty( aRecJC7[i,2] )
				JC7->JC7_SITDIS	:= aRecJC7[i,2]
			endif
			if !Empty( aRecJC7[i,3] )
				JC7->JC7_SITUAC	:= aRecJC7[i,3]
			endif
			JC7->( msUnlock() )
			endif
		next i
		
		// Atualiza os status de CURDP dos registros eventualmente afetados
		JC7->( dbSetOrder(1) )
		for i := 1 to len( aCurOri )
			JC7->( dbSeek( xFilial("JC7")+JBE->JBE_NUMRA+aCurOri[i,6]+aCurOri[i,7]+aCurOri[i,8]+aCurOri[i,9]+aCurOri[i,10] ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+JBE->JBE_NUMRA+aCurOri[i,6]+aCurOri[i,7]+aCurOri[i,8]+aCurOri[i,9]+aCurOri[i,10] )
				if JC7->( JC7_CURDP+JC7_PERDP+JC7_HABDP+JC7_TURDP+JC7_DISDP == aCurOri[i,1]+aCurOri[i,2]+aCurOri[i,3]+aCurOri[i,4]+aCurOri[i,5] )
					RecLock("JC7",.F.)
					JC7->JC7_CURDP	:= " "
					JC7->JC7_PERDP	:= " "
					JC7->JC7_HABDP	:= " "
					JC7->JC7_TURDP	:= " "
					JC7->JC7_DISDP	:= " "
					JC7->JC7_SITDP	:= " "
					JC7->JC7_DPBAIX	:= " "
				endif
				JC7->( dbSkip() )
			end
		next i
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFun็ใo especifica que muda a situa็ใo dos componentes curricularesณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lExistJI6 .or. lExistJI3
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณEfetua o Trancamento das Disciplinas do Componenteณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ACA060AtJI6(JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_NUMRA)
		endif	
		
		end transaction
	endif
else
	lRet := .F.
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFun็ใo responsแvel pela atualiza็ใo do aCols de perํodos Letivos e Disciplinas exisitentes conforme sele็ใo dos alunosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if FunName() == "ACAA241"
	AC241Refr()
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACRollBackบAutor  ณRafael e Denis      บ Data ณ 01/Nov/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesfaz movimentacoes registradas nas tabelas JHT e JHU.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPainel de controle do aluno                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACRollBack( cTransacao, lConfirma )

Local lRet		    := .T.
Local cArqTrb	    := CriaTrab(,.F.)
Local cDiscip	    := ""
Local cQuery	    := ""
Local aCurOri	    := {}
Local i             := 0
Local aMemoDisp     := {}
Local nPosJust      := 0
Local nMedFAnt      := 0
Local cMedCAnt      := ""
Local cDesCAnt      := ""
Local cSitDAnt      := ""
Local cCodIAnt      := ""
Local cAnoIAnt      := ""
Local cTipCAnt      := ""
Local dDataLim          
Local lExistJI6     := TCCanOpen(RetSqlName("JI6"))
Local lBolMovmnt   	:=  GetNewPar("MV_ACMOVB",.F.)  //Verifica se a chamada da rotina de Baixa de Boletos serแ automatica ou manual													 
Local cACvlDt      	:= Substr(GetNewPar("MV_ACVLDT","10"),3,2)       //Verifica quantidade de dias onde o Estorno de Mvimenta็๕es ainda pode sofrer altera็๕es

Default lConfirma	:= .T.

JHT->( dbSetOrder(1) )
JHU->( dbSetOrder(1) )

CursorWait()

if MsgYesNo(STR0139)
	
	if JHT->( !dbSeek( xFilial("JHT")+cTransacao ) )
		lRet := .F.
		if !IsBlind()
			Aviso(STR0008, STR0019, {"Ok"} )	//"Problema!"###"Transa็ใo nใo encontrada para ser estornada!"
		endif
	elseif !Empty( JHT->JHT_DATAES )
		lRet := .F.
		if !IsBlind()
			Aviso(STR0008, STR0020+dtoc(JHT->JHT_DATAES)+STR0021+JHT->JHT_HORAES+STR0022+Alltrim( JHT->JHT_USERES )+".", {STR0141} )	//"Problema!"###"Esta transa็ใo ja foi estornada em "###", เs "###" pelo usuแrio "
		endif
	elseif JHT->JHT_TIPO $ "301/302/303/304/305"
		lRet := .F.
		if !IsBlind()
			Aviso(STR0008, STR0023, {STR0141} )	//"Problema!"###"Transa็๕es de transfer๊ncia/reabertura nใo podem ser estornadas. Para regulariza็ใo, fa็a uma transfer๊ncia inversa เ opera็ใo original."
		endif
	elseif JHT->JHT_TIPO $ "308/309/310/311/312"
		lRet := .F.
		if !IsBlind()
			Aviso(STR0008, STR0254, {"OK"} )	 //"Estorno nใo permitido para a opera็ใo selecionada !"
		endif
	else
		if !JHT->JHT_TIPO $ "305"
			JHU->( dbSeek( xFilial("JHU")+JHT->JHT_NUM ) )
			
			cQuery := "Select distinct JHU1.JHU_CODDIS "
			cQuery += "  from "
			cQuery += RetSQLName("JHU")+" JHU1, "
			cQuery += RetSQLName("JHU")+" JHU2, "
			cQuery += RetSQLName("JHT")+" JHT2 "
			cQuery += " where JHU1.JHU_FILIAL = '"+xFilial("JHU")+"' and JHU1.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHU2.JHU_FILIAL = '"+xFilial("JHU")+"' and JHU2.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHT2.JHT_FILIAL = '"+xFilial("JHT")+"' and JHT2.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHU1.JHU_NUM    = '"+JHT->JHT_NUM+"' "
			cQuery += "   and JHU2.JHU_NUM    = JHT2.JHT_NUM "
			cQuery += "   and JHU2.JHU_CODDIS = JHU1.JHU_CODDIS "
			cQuery += "   and JHU2.JHU_SEQDIS < JHU1.JHU_SEQDIS "
			cQuery += "   and JHT2.JHT_NUM    <> '"+JHT->JHT_NUM+"' "
			cQuery += "   and JHT2.JHT_DATAES = '        ' "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JHU_CODDIS )
					cDiscip += Alltrim( (cArqTrb)->JHU_CODDIS )+" ("+Alltrim( Posicione("JAE",1,xFilial("JAE")+(cArqTrb)->JHU_CODDIS,"JAE_DESC") )+")"+Chr(13)
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
						
			if lRet
				if JHT->( !ACGetJBE( JHT_NUMRA, JHT_CODCUR, JHT_PERLET, JHT_HABILI, JHT_TURMA,,, JHT_SEQ ) )
					lRet := .F.
					Aviso( STR0008, STR0025, {STR0141} )	//"Problema"###"A matrํcula do aluno referente a esta transa็ใo nใo foi localizada! Nใo serแ possํvel efetuar o estorno."
				elseif IsBlind() .or. !lConfirma .or. Aviso( STR0026, STR0027, {STR0028, STR0029} ) == 1	//"Estorno de transa็ใo"###"Confirma o estorno da transa็ใo?"###"Confirma"###"Cancela"
					//Dias configurados no parโemtro para validar se a Anแlies de Grade Curricular pode ou nใo sofrer altera็๕es					
					if !Empty(JHT->JHT_DATA)
					   dDataLim := JHT->JHT_DATA + Val(cACvlDt)
					else
	                   dDataLim := dDataBase
					endif
					
					if dDatabase > dDataLim  	
   						MsgAlert(STR0255) //"O Estorno em questใo nใo poderแ ser finalizado, pois a data limite ้ superior a data atual do Sistema !"
   						Return
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JHT->JHT_NUMRA, JHT->JHT_CODCUR, JHT->JHT_PERLET, JHT->JHT_HABILI, JHT->JHT_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica a situa็ใo Fianceira para possiveis manuten็๕es antes de efetuar os Estornosณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
						if lBolMovmnt
						   ACVBoletTr( JHT->JHT_NUMRA,JHT->JHT_CODCUR,JHT->JHT_PERLET,JHT->JHT_TURMA )
						else
						   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						   //ณFun็ใo para gera็ใo de Boletos no caso de Estornosณ
                           //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                           AC680BOLET(,"010",JHT->JHT_NUMRA,JHT->JHT_NUMRA,JHT->JHT_CODCUR,JHT->JHT_CODCUR,,,,,,.T.)
						endif
					endif
					// Query para pegar os recnos da JC7
					cQuery := "Select JC7.R_E_C_N_O_ RECJC7, JHU_C7SITD, JHU_C7SITU "
					cQuery += "  from "
					cQuery += RetSQLName("JHU")+" JHU, "
					cQuery += RetSQLName("JC7")+" JC7 "
					cQuery += " where JHU_FILIAL = '"+xFilial("JHU")+"' and JHU.D_E_L_E_T_ = ' ' "
					cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ = ' ' "
					cQuery += "   and JHU_NUM    = '"+JHT->JHT_NUM   +"' "
					cQuery += "   and JC7_NUMRA  = '"+JHT->JHT_NUMRA +"' "
					cQuery += "   and JC7_CODCUR = '"+JHT->JHT_CODCUR+"' "
					cQuery += "   and JC7_PERLET = '"+JHT->JHT_PERLET+"' "
					cQuery += "   and JC7_HABILI = '"+JHT->JHT_HABILI+"' "
					cQuery += "   and JC7_TURMA  = '"+JHT->JHT_TURMA +"' "  
					if JC7->( FieldPos("JC7_SEQ") ) > 0
					   cQuery += "   and JC7_SEQ    = '"+JHT->JHT_SEQ   +"' " 
					endif
					cQuery += "   and JC7_DISCIP = JHU_CODDIS "
					
					dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
					
					Begin Transaction
					
					RecLock( "JBE", .F. )
					JBE->JBE_ATIVO	:= JHT->JHT_BEATIVO
					JBE->JBE_SITUAC	:= JHT->JHT_BESITUAC
					JBE->JBE_TIPO	:= JHT->JHT_BETIPO   					
					//Atualiza Data de Matricula e Mensagem
					if JHT->JHT_TIPO $ "201/203" 
						if !Empty(Substr(JBE->JBE_MENSAG,RAt("#",JBE->JBE_MENSAG)+1)) 
							JBE->JBE_DTMATR := StoD(Substr(JBE->JBE_MENSAG,RAt("#",JBE->JBE_MENSAG)+1))
							JBE->JBE_MENSAG := iif(JHT->JHT_TIPO=="201","Estorno de Trancamento","Estorno de Desistencia")
						endif
					endif					
					JBE->( msUnlock() )
					
					If JBE->JBE_ATIVO <> "1"
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End 
					   			
				   				cQuery1 := " UPDATE "
						   		cQuery1 += " " + RetSQLName("SE1") + " "
						   		cQuery1 += " SET E1_NUMPRO = '' "
								cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
								cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
							   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
							  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
							   	
								TcSqlExec( cQuery1 )
								
						    Endif
						Endif
					Endif
					while (cArqTrb)->( !eof() )
						if !Empty( (cArqTrb)->RECJC7 )
							JC7->( dbGoTo( (cArqTrb)->RECJC7 ) )
							
							if !Empty( JC7->JC7_CURORI ) .and. aScan( aCurOri, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]+x[9]+x[10] == JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI ) } ) == 0
								aAdd( aCurOri, { JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CURORI, JC7->JC7_PERORI, JC7->JC7_HABORI, JC7->JC7_TURORI, JC7->JC7_DISORI, JC7->JC7_SITDIS } )
							endif
							
							RecLock( "JC7", .F. )
							JC7->JC7_SITDIS	:= (cArqTrb)->JHU_C7SITD
							JC7->JC7_SITUAC	:= (cArqTrb)->JHU_C7SITU
							JC7->( msUnlock() )							
							
						endif
						(cArqTrb)->( dbSkip() )
					end
					
					(cArqTrb)->( dbCloseArea() )
					dbSelectArea("JBE")
					
					// Atualiza os status de CURDP dos registros eventualmente afetados
					JC7->( dbSetOrder(1) )
					for i := 1 to len( aCurOri )
						JC7->( dbSeek( xFilial("JC7")+JBE->JBE_NUMRA+aCurOri[i,6]+aCurOri[i,7]+aCurOri[i,8]+aCurOri[i,9]+aCurOri[i,10] ) )
						while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+JBE->JBE_NUMRA+aCurOri[i,6]+aCurOri[i,7]+aCurOri[i,8]+aCurOri[i,9]+aCurOri[i,10] )
							if Empty( JC7->JC7_CURDP )
								RecLock("JC7",.F.)
								JC7->JC7_CURDP	:= aCurOri[i,1]
								JC7->JC7_PERDP	:= aCurOri[i,2]
								JC7->JC7_HABDP	:= aCurOri[i,3]
								JC7->JC7_TURDP	:= aCurOri[i,4]
								JC7->JC7_DISDP	:= aCurOri[i,5]
								JC7->JC7_SITDP	:= aCurOri[i,11]
								JC7->JC7_DPBAIX	:= "1"
							endif
							JC7->( dbSkip() )
						end
					next i
					
					RecLock( "JHT", .F. )
					JHT->JHT_DATAES	:= Date()
					JHT->JHT_HORAES	:= Time()
					JHT->JHT_USERES	:= cUserName
					JHT->( msUnlock() )
					
					end transaction
				endif
			endif
		else
			JC7->( dbSetOrder(1) )
			JHU->( dbSetOrder(1) )
			JCO->( dbSetOrder(1) )
			// Tratamento especํfico para Dispensa de Disciplinas
			Begin Transaction
			
			JHU->( dbSeek( xFilial("JHU")+JHT->JHT_NUM ) )
			
			cQuery := "Select distinct JHU1.JHU_CODDIS "
			cQuery += "  from "
			cQuery += RetSQLName("JHU")+" JHU1, "
			cQuery += RetSQLName("JHU")+" JHU2, "
			cQuery += RetSQLName("JHT")+" JHT2 "
			cQuery += " where JHU1.JHU_FILIAL = '"+xFilial("JHU")+"' and JHU1.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHU2.JHU_FILIAL = '"+xFilial("JHU")+"' and JHU2.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHT2.JHT_FILIAL = '"+xFilial("JHT")+"' and JHT2.D_E_L_E_T_ = ' ' "
			cQuery += "   and JHU1.JHU_NUM    = '"+JHT->JHT_NUM+"' "
			cQuery += "   and JHU2.JHU_NUM    = JHT2.JHT_NUM "
			cQuery += "   and JHU2.JHU_CODDIS = JHU1.JHU_CODDIS "
			cQuery += "   and JHU2.JHU_SEQDIS < JHU1.JHU_SEQDIS "
			cQuery += "   and JHT2.JHT_NUM    <> '"+JHT->JHT_NUM+"' "
			cQuery += "   and JHT2.JHT_DATAES = '        ' "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JHU_CODDIS )
					cDiscip += Alltrim( (cArqTrb)->JHU_CODDIS )+" ("+Alltrim( Posicione("JAE",1,xFilial("JAE")+(cArqTrb)->JHU_CODDIS,"JAE_DESC") )+")"+Chr(13)
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")					
			
			if lRet
				if JHT->( !ACGetJBE( JHT_NUMRA, JHT_CODCUR, JHT_PERLET, JHT_HABILI, JHT_TURMA,,, JHT_SEQ ) )
					lRet := .F.
					Aviso( STR0153, STR0025, {STR0141} ) //"Problema"###"A matrํcula do aluno referente a esta transa็ใo nใo foi localizada! Nใo serแ possํvel efetuar o estorno."
				elseif IsBlind() .or. !lConfirma .or. Aviso( STR0026, STR0027, {STR0028, STR0029} ) == 1 //"Estorno de transa็ใo"###"Confirma o estorno da transa็ใo?"###"Confirma"###"Cancela"
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณDiferencio na JHT quando ้ Aproveitamento de Estudos ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if Empty(JHT->JHT_CURDES)
						// Lista Situa็๕es de Disciplinas na JHU
						JHU->( dbSeek(xFilial("JHU")+JHT->JHT_NUM ) )
						
						while JHU->( !eof() .and. JHU_FILIAL+JHU_NUM == xFilial("JHU")+JHT->JHT_NUM )
							
							if JHU->JHU_C7MEDF > 0
								
								AAdd( aMemoDisp, { JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHU->JHU_CODDIS } )
								JCO->( dbSeek(xFilial("JCO")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHU->JHU_CODDIS ) )
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณGrava ou Atualiza informac๕es se for Aproveitamento de estudosณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								RecLock("JCO", .T.)
								JCO->JCO_FILIAL := xFilial("JCO")
								JCO->JCO_NUMRA  := JHT->JHT_NUMRA
								JCO->JCO_CODCUR := JHT->JHT_CODCUR
								JCO->JCO_PERLET := JHT->JHT_PERLET
								JCO->JCO_HABILI := JHT->JHT_HABILI
								JCO->JCO_DISCIP := JHU->JHU_CODDIS
								JCO->JCO_MEDFIM := JHU->JHU_C7MEDF
								JCO->JCO_MEDCON := JHU->JHU_C7MEDC
								JCO->JCO_DESMCO := JHU->JHU_C7DMEC
								JCO->JCO_CODINS := JHU->JHU_C7CINS
								JCO->JCO_ANOINS := JHU->JHU_C7AINS
								if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
									JCO->JCO_TIPCUR := JHU->JHU_C7TPCU
								endif
								if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0
									nPosJust := aScan( aMemoDisp, { |x| x[1] == JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHU->JHU_CODDIS } )
									if nPosJust > 0
										MSMM(if(empty(JCO->JCO_MEMO1),,JCO->JCO_MEMO1),TamSx3("JCO_JUSTIF")[1],,JCO->JCO_JUSTIF,1,,,"JCO","JCO_MEMO1")		// Justificativa de dispensa
									endif
								endif
								JCO->( MsUnLock() )
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณAtualiza dados na Tabela JC7 - Estorno  		  ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								JC7->( dbSeek(xFilial("JC7")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHT->JHT_TURMA+JHU->JHU_CODDIS ) )
								
								//Grava ou Atualiza as informa็๕es referentes a inclusใo de Dispensa de Disciplinas
								RecLock("JC7", .F.)
								JC7->JC7_SITUAC := JHU->JHU_C7SITU
								JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
								JC7->JC7_MEDCON := JCO->JCO_MEDCON
								JC7->JC7_DESMCO := JCO->JCO_DESMCO
								JC7->JC7_CODINS := JCO->JCO_CODINS
								JC7->JC7_ANOINS := JCO->JCO_ANOINS
								JC7->JC7_SITDIS := JHU->JHU_C7SITD
								if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
									JC7->JC7_TIPCUR := JCO->JCO_TIPCUR
								endif
								JC7->( MsUnLock() )
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณGrava Curso de Destino para posterior diferencia็ใo - Aproveitamento X Dispensa Simplesณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								RecLock("JHT", .F.)
								JHT->JHT_CURDES := JCO->JCO_CODCUR
								JHT->JHT_PERDES := JCO->JCO_PERLET
								JHT->JHT_TURDES := JHT->JHT_TURMA
								JHT->JHT_DATAES	:= Date()
								JHT->JHT_HORAES	:= Time()
								JHT->JHT_USERES	:= cUserName
								JHT->( MsUnLock() )
							
							else
								
								lSeek := JCO->( dbSeek(xFilial("JCO")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHU->JHU_CODDIS ) )
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณExclui dados de dispensa existentes na JCOณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								if lSeek
									RecLock("JCO", .F.)
									JCO->( dbDelete() )
									JCO->( MsUnLock() )
								endif
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณAtualiza dados na Tabela JC7 - Estorno  		  ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								JC7->( dbSeek(xFilial("JC7")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHT->JHT_TURMA+JHU->JHU_CODDIS ) )
								
								//Grava ou Atualiza as informa็๕es referentes a inclusใo de Dispensa de Disciplinas
								RecLock("JC7", .F.)
								JC7->JC7_SITUAC := JHU->JHU_C7SITU
								JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
								JC7->JC7_MEDCON := JCO->JCO_MEDCON
								JC7->JC7_DESMCO := JCO->JCO_DESMCO
								JC7->JC7_CODINS := JCO->JCO_CODINS
								JC7->JC7_ANOINS := JCO->JCO_ANOINS
								JC7->JC7_SITDIS := JHU->JHU_C7SITD
								if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
									JC7->JC7_TIPCUR := JCO->JCO_TIPCUR
								endif
								JC7->( MsUnLock() )
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณGrava Curso de Destino para posterior diferencia็ใo - Aproveitamento X Dispensa Simplesณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								RecLock("JHT", .F.)
								JHT->JHT_CURDES := JCO->JCO_CODCUR
								JHT->JHT_PERDES := JCO->JCO_PERLET
								JHT->JHT_TURDES := JHT->JHT_TURMA
								JHT->JHT_DATAES	:= Date()
								JHT->JHT_HORAES	:= Time()
								JHT->JHT_USERES	:= cUserName
								JHT->( MsUnLock() )
															
							endif
							
							JHU->( dbSkip() )
						end
					else
						// Lista Situa็๕es de Disciplinas na JHU
						JHU->( dbSeek(xFilial("JHU")+JHT->JHT_NUM ) )
						while JHU->( !eof() .and. JHU_FILIAL+JHU_NUM == xFilial("JHU")+JHT->JHT_NUM )
							
							lSeek := JCO->( dbSeek(xFilial("JCO")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHU->JHU_CODDIS ) )
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณExclui dados de dispensa existentes na JCOณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if lSeek
								RecLock("JCO", .F.)
								JCO->( dbDelete() )
								JCO->( MsUnLock() )
							endif
							//Lista situa็ใo atual para estorno
							nMedFAnt  := JHU->JHU_C7MEDF
							cMedCAnt  := JHU->JHU_C7MEDC
							cDesCAnt  := JHU->JHU_C7DMEC
							cSitDAnt  := JHU->JHU_C7SITD
							cCodIAnt  := JHU->JHU_C7CINS
							cAnoIAnt  := JHU->JHU_C7AINS
							cTipCAnt  := JHU->JHU_C7TPCU
							
							//Grava ou Atualiza as informa็๕es referentes a inclusใo de Dispensa de Disciplinas
							JC7->( dbSeek(xFilial("JC7")+JHT->JHT_NUMRA+JHT->JHT_CODCUR+JHT->JHT_PERLET+JHT->JHT_HABILI+JHT->JHT_TURMA+JHU->JHU_CODDIS ) )
							RecLock("JC7", .F.)
							JC7->JC7_SITUAC := "1"
							JC7->JC7_MEDFIM := nMedFAnt
							JC7->JC7_MEDCON := cMedCAnt
							JC7->JC7_DESMCO := cDesCAnt
							JC7->JC7_SITDIS := cSitDAnt
							JC7->JC7_CODINS := cCodIAnt
							JC7->JC7_ANOINS := cAnoIAnt
							if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
								JC7->JC7_TIPCUR := cTipCAnt
							endif
							JC7->( MsUnLock() )
							
							//Limpa informa็๕es derivadas de anterior inclusao por Aproveitamento de Estudos
							RecLock("JHT", .F.)
							JHT->JHT_CURDES := ""
							JHT->JHT_PERDES := ""
							JHT->JHT_TURDES := ""
							JHT->JHT_DATAES	:= Date()
							JHT->JHT_HORAES	:= Time()
							JHT->JHT_USERES	:= cUserName
							JHT->( MsUnLock() )
						
							JHU->( dbSkip() )
						end
					endif
				endif
			endif
			
			End Transaction
		endif
	endif
endif 

CursorArrow()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณComponentes Curriculares - Verifica situa็ใo dos Componentesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lExistJI6
	ACA060AtJI6(JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_NUMRA)
endif 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza็ใo automatica dos objetos (aCols) na Tela de painel dos Alunosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
if FunName() == "ACAA241"
	AC241Refr()
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTranca  บAutor  ณRafael Rodrigues    บ Data ณ 26/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTranca a matricula de um aluno                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTranca( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cDiscip, cNumReq, cObs, lConfirma, lTypeCham, lVisualiza )

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nQtd      := 0
Local nQtdJAH   := 0
Local lWhen     := .T.

Default cSeq		:= ""
Default cDiscip		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lTypeCham	:= .F.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0018,{STR0141})	//"Problema"###"Nใo foi possํvel trancar o aluno pois nใo foi localizada matrํcula ativa neste curso!"
	endif
else
	// Conta quantos trancamentos o aluno ja tem e quantos o curso possibilita
	cQuery := "Select Count(*) QTD "
	cQuery += "  from "
	cQuery += RetSQLName("JHT")+" JHT "
	cQuery += " where JHT.JHT_FILIAL = '"+xFilial("JHT")+"' and D_E_L_E_T_ = ' ' "
	cQuery += "   and JHT.JHT_NUMRA  = '"+cNumRA+"' "
	cQuery += "   and JHT.JHT_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JHT.JHT_TIPO   = '001' "
	cQuery += "   and JHT.JHT_HABILI = '"+cHabili+"' "
	cQuery += "   and JHT.JHT_PERLET = '"+cPerLet+"' "
	cQuery += "   and JHT.JHT_TURMA  = '"+cTurma+"' "
	
	dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QTD", "N", 10, 0 )
	
	nQtd := (cArqTrb)->QTD
	
	JAH->( DbSetOrder(1) )
	if JAH->(DbSeek(xFilial("JAH")+cCodCur) )
		nQtdJAH := JAH->JAH_QTDTRA
	endif
	
	(cArqTrb)->( dbCloseArea() )
	dbSelectArea("JBE")
	
	if nQtdJAH >= nQtd
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se a chamada ้ efetuada pelo Requerimento, em caso afirmativoณ
		//ณnใo Gera interface pois o processamento serแ efetuado internamente.   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if !lTypeCham
			if !IsBlind() .and. lConfirma
				aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO")			, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "","","","","" } )
				aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")			, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "","","","","" } )
				aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", .F., "", "" ,"","","",""} )
				aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
				aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "","","","","" } )
				aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
				aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "" ,"","","",""} )
				aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
				if !Empty( cDiscip )
					aAdd( aCampos, { Posicione("SX3",2,"JC7_DISCIP"	, "X3_TITULO")	, "C", TamSX3("JC7_DISCIP")[1]	, 0	, PesqPict("JC7","JC7_DISCIP")	, "", .F., "'"+cDiscip+"'", .F., "", "","","","","" } )
					aAdd( aCampos, { Posicione("SX3",2,"JAE_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAE","JAE_DESC")	, "", .F., "'"+Posicione("JAE",1,xFilial("JAE")+cDiscip, "JAE_DESC")+"'", .F., "", "" ,"","","",""} )
				endif
				aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")		, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
				aAdd( aCampos, { Posicione("SX3",2,"JBH_NUM"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", .F., "", "JBH" ,"","","",""} )
				aAdd( aCampos, { STR0134,"M",80,0,,, .F., "", .T., "", "" ,"","","",""} ) //"Observa็๕es"
				aAdd( aCampos, { STR0257   , "C", TamSX3("JBE_TPTRAN")[1]	, 0	, PesqPict("JBE","JBE_TPTRAN")	, "", .T., "", lWhen, "", "FL" ,"","","",""} ) //"Tipo Tranc."
				
				lGrava := ACMovWnd( if( !Empty(cDiscip), STR0090, STR0091 ), aCampos,,"201" )
			endif
		endif
		
		if lGrava
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			if JBE->( FieldPos("JC7_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
				cQuery += "   and JC7_SEQ    = '"+JBE->JBE_SEQ   +"' "
			endif
			if !Empty( cDiscip )
				// Trancamento de disciplina
				cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
			endif
			cQuery += " group by JC7_DISCIP,R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "004", "7" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			
			if !lWhen
				Aviso(STR0278,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if !Empty( cDiscip )
					// Trancamento de disciplina
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณPonto de Entrada responsavel pelo tratamento de Obito customizado pelo clienteณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "101",,,, aRecJC7, MV_PAR10,,,,, MV_PAR11,MV_PAR12} )
					else
						ACSetSitu( JBE->( Recno() ), "101",,,, aRecJC7, MV_PAR10,,,,, MV_PAR11,MV_PAR12 )
						//******************************************************************************************************************
						// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
						// Relativos ao Estorno da Opera็ใo
						//******************************************************************************************************************
						If ExistBlock( "AcEstFina" )
							ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
						Else
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณFun็ใo Padrใo do Sistemaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
								AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
							endif
						endif
					endif
				else
					// Trancamento de matricula
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "101",,,, aRecJC7, MV_PAR10,,,,, MV_PAR11} )
					else
						ACSetSitu( JBE->( Recno() ), "201", "4",,, aRecJC7, MV_PAR10,,,,, MV_PAR11,MV_PAR12 )
						//******************************************************************************************************************
						// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
						// Relativos ao Estorno da Opera็ใo
						//******************************************************************************************************************
						If ExistBlock( "AcEstFina" )
							ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
						Else
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณFun็ใo Padrใo do Sistemaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
								AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
							endif
						endif
					endif
				endif
			endif
		endif
	else
		Aviso(STR0008,STR0092,{STR0141})
		lRet := .F.
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCancela บAutor  ณRafael Rodrigues    บ Data ณ 26/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera cancelamento de matricula de um aluno                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACCancela( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cDiscip, cNumReq, cObs, lConfirma, lTypeCham, lVisualiza )
Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local lWhen     := .T.

Default cSeq		:= ""
Default cDiscip		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lTypeCham	:= .F.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0015,{STR0141})	//"Problema"###"Nใo foi possํvel cancelar a matrํcula do aluno pois nใo foi localizada matrํcula ativa neste curso!"
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a chamada ้ efetuada pelo Requerimento, em caso afirmativoณ
	//ณnใo Gera interface pois o processamento serแ efetuado internamente.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !lTypeCham
		if !IsBlind() .and. lConfirma
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO")	, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")	, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" , "","","","",} )
			if !Empty( cDiscip )
				aAdd( aCampos, { Posicione("SX3",2,"JC7_DISCIP"	, "X3_TITULO")	, "C", TamSX3("JC7_DISCIP")[1]	, 0	, PesqPict("JC7","JC7_DISCIP")	, "", .F., "'"+cDiscip+"'", .F., "", "", "","","","", } )
				aAdd( aCampos, { Posicione("SX3",2,"JAE_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAE","JAE_DESC")	, "", .F., "'"+Posicione("JAE",1,xFilial("JAE")+cDiscip, "JAE_DESC")+"'", .F., "", "", "","","","", } )
			endif
			aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMREQ"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR"+if(!Empty( cDiscip ),"12","10")+",1)", .F., "", lWhen, "", "JBH", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBH_OBSERV"	, "X3_TITULO")	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "", "","","","", } )
			
			lGrava := ACMovWnd( if( !Empty(cDiscip), STR0013, STR0014 ), aCampos )	//"Cancelamento de disciplina"###"Cancelamento de matrํcula"
		endif
	endif
	
	if lGrava
		cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
		cQuery += "  from "+RetSQLName("JC7")
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
		cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
		cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
		cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
		cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
		if JBE->( FieldPos("JC7_SEQ") ) > 0
			cQuery += "   and JC7_SEQ    = '"+JBE->JBE_SEQ   +"' "
		endif
		cQuery += " group by JC7_DISCIP, R_E_C_N_O_ "
		
		dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
		
		while (cArqTrb)->( !eof() )
			if !Empty( (cArqTrb)->JC7_DISCIP )
				aAdd( aRecJC7, { (cArqTrb)->REC, "009", "9" } )
			endif
			(cArqTrb)->( dbSkip() )
		end
		(cArqTrb)->( dbCloseArea() )
		dbSelectArea("JBE")
		
		if !lWhen
			Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
		else
			if !Empty( cDiscip )
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณPonto de Entrada responsavel pelo tratamento de Obito customizado pelo clienteณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if ExistBlock("ACTranMov")
					ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "102",,,, aRecJC7, MV_PAR10,,,,, MV_PAR11} )
				else
					ACSetSitu( JBE->( Recno() ), "102",,,, aRecJC7, MV_PAR10,,,,, MV_PAR11 )
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณPonto de Entrada responsavel pelo tratamento de Obito customizado pelo clienteณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if ExistBlock("ACTranMov")
					ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "202", "6",,, aRecJC7, MV_PAR10,,,,, MV_PAR11} )
				else
					ACSetSitu( JBE->( Recno() ), "202", "6",,, aRecJC7, MV_PAR10,,,,, MV_PAR11 )
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
			endif
		endif
	endif
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDesiste บAutor  ณRafael Rodrigues    บ Data ณ 26/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera desistencia de um aluno                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACDesiste( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma, cDefault, lTypeCham, lVisualiza )
Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local lWhen     := .T.

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lTypeCham	:= .F.
Default cDefault    := ""
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008, STR0012,{STR0141})	// "Problema"###"Nใo foi possํvel lan็ar desist๊ncia para o aluno pois nใo foi localizada matrํcula ativa neste curso!"
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a chamada ้ efetuada pelo Requerimento, em caso afirmativoณ
	//ณnใo Gera interface pois o processamento serแ efetuado internamente.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !lTypeCham
		if !IsBlind() .and. lConfirma
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO")	, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "", "","","","",} )
			aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")	, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMREQ"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", lWhen, "", "JBH", "","","","", } )
			aAdd( aCampos, { Posicione("SX3",2,"JBH_OBSERV"	, "X3_TITULO")	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "", "","","","", } )
			
			lGrava := ACMovWnd( STR0011, aCampos )	// "Desist๊ncia de matrํcula"
		endif
	endif
	
	if lGrava
		cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
		cQuery += "  from "+RetSQLName("JC7")
		cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
		cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
		cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
		cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
		cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
		cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
		if JBE->( FieldPos("JC7_SEQ") ) > 0
			cQuery += "   and JC7_SEQ    = '"+JBE->JBE_SEQ   +"' "
		endif
		cQuery += " group by JC7_DISCIP,R_E_C_N_O_ "
		
		dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
		
		while (cArqTrb)->( !eof() )
			if !Empty( (cArqTrb)->JC7_DISCIP )
				aAdd( aRecJC7, { (cArqTrb)->REC, "009", "9" } )
			endif
			(cArqTrb)->( dbSkip() )
		end
		(cArqTrb)->( dbCloseArea() )
		dbSelectArea("JBE")
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de Entrada responsavel pelo tratamento de Obito customizado pelo clienteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if !lWhen
			Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
		else
			if ExistBlock("ACTranMov")
				ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "203", "7",,, aRecJC7, MV_PAR10,,,,, MV_PAR11} )
			else
				ACSetSitu( JBE->( Recno() ), "203", "7",,, aRecJC7, MV_PAR10,,,,, MV_PAR11 )
				//******************************************************************************************************************
				// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
				// Relativos ao Estorno da Opera็ใo
				//******************************************************************************************************************
				If ExistBlock( "AcEstFina" )
					ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
				Else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณFun็ใo Padrใo do Sistemaณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
						AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
					Endif
				endif
			endif
		endif
	endif
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACObito   บAutor  ณRafael Rodrigues    บ Data ณ 26/Out/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLanca obito para todas as matriculas de um aluno            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACObito( cNumRA, cNumReq, cObs, lConfirma, lTypeCham, lVisualiza )
Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local lWhen     := .T.

Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lTypeCham	:= .F.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA,,,,, {"1","4","6","7"}, {"2"} ) .and. !ACGetJBE( cNumRA,,,,, {"2"}, {"1"} )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0009,{STR0141})	// "Problema"###"Nใo foi possํvel identificar nenhuma matrํcula do aluno que possa receber atualiza็ใo com status de ๓bito!"
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a chamada ้ efetuada pelo Requerimento, em caso afirmativoณ
	//ณnใo Gera interface pois o processamento serแ efetuado internamente.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !lTypeCham
		if !IsBlind() .and. lConfirma
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"  , "X3_TITULO") 	, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "" ,"","","","" } )
			aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"   , "X3_TITULO")	, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "" ,"","","","" } )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMREQ" , "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", lWhen, "", "JBH", "", "" ,"","" } )
			aAdd( aCampos, { Posicione("SX3",2,"JBH_OBSERV" , "X3_TITULO")	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","","" } )
			
			lGrava := ACMovWnd( STR0010, aCampos )	// "ำbito de aluno"
		endif
	endif
	
	if lGrava
		while ACGetJBE( cNumRA,,,,, {"1","4","6","7"}, {"2"} ) .or. ACGetJBE( cNumRA,,,,, {"2"}, {"1"} )
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			if JBE->( FieldPos("JC7_SEQ") ) > 0
				cQuery += "   and JC7_SEQ    = '"+JBE->JBE_SEQ   +"' "
			endif
			cQuery += " group by JC7_DISCIP, R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "009", "9" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPonto de Entrada responsavel pelo tratamento de Obito customizado pelo clienteณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
				exit
			else
				if ExistBlock("ACTranMov")
					ExecBlock( "ACTranMov",.F.,.F.,{JBE->( Recno() ), "204", "8",,, aRecJC7, MV_PAR03,,,,, MV_PAR04  } )
				else
					ACSetSitu( JBE->( Recno() ), "204", "8",,, aRecJC7, MV_PAR03,,,,, MV_PAR04 )
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
			endif
		end
	endif
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMovWnd  บAutor  ณRafael e Denis      บ Data ณ  11/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta janela para operacoes de movimentacao de aluno        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPainel de controle de alunos                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACMovWnd( cTitulo, aCampos, cType, cTpOper)
Local i
Local aCposEnc	:= {}
Local oDlgMov
Local lRet		:= .F.
Local nTamanho	:= 0   

Default cType   := ""
Default cTpOper := ""

for i := 1 to len( aCampos )    

   	aAdd( aCposEnc, {	aCampos[i,1],;				// Titulo
						"MV_PAR"+StrZero(i,2),;		// Campo
						aCampos[i,2],;				// Tipo
						aCampos[i,3],;				// Tamanho
						aCampos[i,4],;				// Decimal
						aCampos[i,5],;				// Picture
						&( "{|| "+if( Empty(aCampos[i,6]), ".T.", aCampos[i,6])+" }"),;	// Valid
						aCampos[i,7],;				// Obrigat
						1,;
						aCampos[i,8],;				// Inic.Padrao
						aCampos[i,11],;             // F3
						&("{||"+if(aCampos[i,9], ".T.", ".F.")+" }"),;			// When
						!aCampos[i,9],;				// Visual
						.F.,;						// Chave
						aCampos[i,15],;				// cBox
						0,;							// Folder
						!aCampos[i,9],;				// Nao altera
						"" } )						// PictVar

	if !Empty( aCampos[i,8] )
		&( "MV_PAR"+StrZero(i,2) ) := &( aCampos[i,8] )
	elseif aCampos[i,2] == "N"
		&( "MV_PAR"+StrZero(i,2) ) := 0
	elseif aCampos[i,2] == "D"
		&( "MV_PAR"+StrZero(i,2) ) := ctod( space(8) )
	else
		&( "MV_PAR"+StrZero(i,2) ) := Space( aCampos[i,3] )
	endif
	
	nTamanho += if( aCampos[i,2] == "M", 3, if( aCampos[i,3] > 30, 2, 1 ) )
next i	

oDlgMov := MsDialog():New( 0, 0, 100+( if(Empty(cType),11 * nTamanho, 11 * nTamanho) ), 740, cTitulo,,,,,,,,,.T.,,,)
oDlgMov:lCentered := .T.
oDlgMov:bInit := {|| EnchoiceBar( oDlgMov, { || lRet := .T., oDlgMov:End() }, { || lRet := .F.,oDlgMov:End() }) }

oEnchoice := MsMGet():New("JHT",,4,,,,,{014,001,061+( 5 * nTamanho ),371},,,,,,,,,,,,.T.,aCposEnc )
oDlgMov:Activate()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACSetPlPagบAutor  ณRafael Rodrigues    บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPermite definir planos de pagamentos para responsaveis      บฑฑ
ฑฑบ          ณfinanceitos ou alunos.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRevisao   ณIncludido o parametro nTipo, que indica se a tela esta      บฑฑ
ฑฑบ          ณsendo aberta para planos de pagamentos normais (1) ou       บฑฑ
ฑฑบ          ณpara dispensa de disciplinas (2).                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACSetPlPag( cNumRA, cCodCur, cPerLet, cHabili, aServAut, nTipo, nOpc )
Local i, nPos
Local nResp		:= 0
Local aServ		:= {}
Local aResp		:= {}
Local lConfirma	:= .T.
Local lFirst 	:= .T.
Local cForma	:= ""

Private nFolder := 1

Default aServAut := {}
Default nTipo	 := 0
Default nOpc     := 1

dbSelectArea("JF6")
dbSelectArea("JF7")
dbSelectArea("JIE")
dbSelectArea("JIF")
dbSelectArea("JIG")
dbSelectArea("JIX")

while lConfirma
	aResp	:= ACLoadResp( cNumRA, cCodCur, cPerLet, cHabili )
	aServ	:= ACLoadServ( cNumra, cCodCur, cPerLet, cHabili )
	
	for i := 1 to len( aServAut )
		nPos := aScan( aServ, {|x| x[2] == aServAut[i,2] } )
		if nPos > 0
			if  aServAut[i,1] // periodo letivo atual
				aServ[nPos]	:= aClone( aServAut[i] )
			endif
		else
			aAdd( aServ, aClone( aServAut[i] ) )
		endif
	next i
	
	aServ		:= aSort( aServ,,,{|x,y| x[2]+x[5] < y[2]+y[5] } )
	lConfirma	:= ACSelResp( @aResp, @aServ, cNumRA, @nResp, lFirst )
	
	if nResp > 0
		cForma := ACPlPagWnd( aResp[nResp], aServ, cNumRA, cCodCur, cPerLet, cHabili, nTipo, nOpc )
	endif
	
	lFirst := .F.
end

Return( cForma )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACPlPagWndบAutor  ณRafael Rodrigues    บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a janela para negociacao dos servicos e valores       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACPlPagWnd( aResp, aServ, cNumRA, cCodCur, cPerLet, cHabili, nTipo, nOpc )
Local oDlgPlan,oGrp1,oSay2,oNome,oSay4,oPerc,oSay6,oPlano,oCliente,oGrp9,oGrp10,oSay11,oSay12,oSay13,oCodFor,oListTit
Local nOpcA		:= 0
Local i,j,k, a
Local aAux		:= {}
Local aGets		:= {}
Local aTitles	:= {}
Local aPages	:= {}
Local nSaveSX8	:= GetSX8Len()
Local lConfirma	:= .F.
Local aColsTmp	:= {}
Local nPosVencto:= 0
Local cForma	:= " "
Local nForma	:= 0
Local nColBolsa := 0
Local lNovoPlano:= .F.
Local nValor    := 0
Local cQuery    := ""
Local cArqTrb	:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Local nTotParc  := 0
Local nPosPar	:= 0
Local nPosItP   := 0

Default nOpc := 1

Private cCliente	:= aResp[3]+"-"+aResp[4]
Private cNome		:= aResp[1]
Private nPerc		:= aResp[2]
Private cPlano		:= aResp[5]
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Array que contem a informacao dos itens que nao serao mostrados no aCols.     ณ
//ณ                                                                               ณ
//ณ aItens[n][1] : Item da Parcela (relacionada a tabela JF7).                    ณ
//ณ aItens[n][2] : Item do Plano de Pagamento (relacionado as tabelas JIF e JIG). ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aItens		:= {}	
Private oFolder
Private aHeadServ	:= {}
Private aColsServ	:= {}

if Empty( cPlano )
	cPlano	:= GetSXENum( "JIE", "JIE_CODPLA" )
	lNovoPlano:= .T.
endif	

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JIF") )
while !SX3->( eof() ) .and. SX3->X3_ARQUIVO == "JIF"
	if X3Uso( SX3->X3_USADO ) .and. SX3->X3_NIVEL <= cNivel
		aAdd( aHeadServ, {	Alltrim(SX3->( X3Titulo() ))	,;
							SX3->X3_CAMPO					,;
							SX3->X3_PICTURE					,;
							SX3->X3_TAMANHO					,;
							SX3->X3_DECIMAL					,;
							SX3->X3_VALID					,;
							SX3->X3_USADO					,;
							SX3->X3_TIPO					,;
							SX3->X3_ARQUIVO 				,;
							SX3->X3_CONTEXT 				} )
	endif
	SX3->( dbSkip() )
end

// Cria um aCols vazio
aAdd( aColsServ, Array( len(aHeadServ)+1 ) )
aColsServ[1,len(aColsServ[1])] := .F.
for i := 1 to len( aHeadServ )
	if aHeadServ[i,2] == "JIF_PARCEL"
		aColsServ[1,i] := StrZero(1,TamSX3("JIF_PARCEL")[1])
	else
		aColsServ[1,i] := CriaVar( aHeadServ[i,2] )
	endif
next i

//Limpa a matriz aServ
for i := 1 to len( aServ )
	if aServ[i,1] <> 2
		nPos := aScan( aAux, {|x| x[2] == aServ[i,2] } )
		if nPos == 0
			// { .F., JI7_CODSER, JI7_DESSER, .T., "", ACServPag( cNumRA, cCodCur, cPerLet, cHabili, JI7_CODSER, "" ) }
			aAdd( aAux, { 	aServ[i,2],;                                                  	// codigo do servico
							Posicione("JI7",1,xFilial("JI7")+aServ[i,2], "JI7_DESSER"),; 	// descricao do servico
							{},; 															// chave
							aServ[i,4],;													// pode desmarcar?
							aServ[i,1] } )													// curso possui valor?													
			nPos := len(aAux)
		endif
		aAdd( aAux[nPos,3], aServ[i,5] )
	endif
next i
aServ := aClone( aAux )
aGets := Array( len(aServ) ) 

for i := 1 to len( aServ )
	if len( aServ[i,3] ) > 1
		aAdd( aTitles, Capital( aServ[i,2] )+" ("+Alltrim(Str(Len(aServ[i,3])))+")" )
	else
		aAdd( aTitles, Capital( aServ[i,2] ) )
	endif
	aAdd( aPages, "HEADER" )
next i

oDlgPlan := MSDIALOG():Create()
oDlgPlan:cName := "oDlgPlan"
oDlgPlan:cCaption := STR0154 //"Diแlogo"
oDlgPlan:nLeft := 0
oDlgPlan:nTop := 0
oDlgPlan:nWidth := 655
//oDlgPlan:nHeight := 565
oDlgPlan:nHeight := 405
oDlgPlan:lShowHint := .F.
oDlgPlan:lCentered := .T.
oDlgPlan:bInit := {|| EnchoiceBar( oDlgPlan, { || nOpca := nOpc, Iif( ACVldPlan( aGets) ,;  //Condicao do 1 IF
                                                                       Iif( nOpc <> 2, ;     // Condicao do 2 IF
                                                                            (lConfirma := .T., ACGrvPlan( aGets, aResp, cPlano, aServ, cNumRA, cCodCur, cPerLet, cHabili ), oDlgPlan:End()), ; //Execucao da 1 condicao do 2 IF 
                                                                            (Aviso( STR0278,STR0296,{STR0141}),oDlgPlan:End())),; //Execucao da 2 condicao do 2 IF // "Aviso"###"Voce estแ em modo Visualiza็ใo, nenhuma altera็ใo nใo serแ gravada"###"Ok
                                                                       oDlgPlan:End() ) }, { || oDlgPlan:End() }) } // Execucao da 2 condicao do 1 IF e finalizacao da enchoice.

oGrp1 := TGROUP():Create(oDlgPlan)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0155 //"Responsแvel"
oGrp1:nLeft := 4
oGrp1:nTop := 34
oGrp1:nWidth := 640
oGrp1:nHeight := 80
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSay2 := TSAY():Create(oDlgPlan)
oSay2:cName := "oSay2"
oSay2:cCaption := STR0156 //"Nome:"
oSay2:nLeft := 10
oSay2:nTop := 55
oSay2:nWidth := 40
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oNome := TGET():Create(oDlgPlan)
oNome:cName := "oNome"
oNome:nLeft := 49
oNome:nTop := 52
oNome:nWidth := 450
oNome:nHeight := 21
oNome:lShowHint := .F.
oNome:lReadOnly := .F.
oNome:Align := 0
oNome:cVariable := "cNome"
oNome:bSetGet := {|u| If(PCount()>0,cNome:=u,cNome) }
oNome:lVisibleControl := .T.
oNome:lPassword := .F.
oNome:lHasButton := .F.
oNome:bWhen := {|| .F. }

oSay4 := TSAY():Create(oDlgPlan)
oSay4:cName := "oSay4"
oSay4:cCaption := STR0157 //"Percentual:"
oSay4:nLeft := 515
oSay4:nTop := 55
oSay4:nWidth := 65
oSay4:nHeight := 17
oSay4:lShowHint := .F.
oSay4:lReadOnly := .F.
oSay4:Align := 0
oSay4:lVisibleControl := .T.
oSay4:lWordWrap := .F.
oSay4:lTransparent := .F.

oPerc := TGET():Create(oDlgPlan)
oPerc:cName := "oPerc"
oPerc:nLeft := 580
oPerc:nTop := 52
oPerc:nWidth := 55
oPerc:nHeight := 21
oPerc:lShowHint := .F.
oPerc:lReadOnly := .F.
oPerc:Align := 0
oPerc:cVariable := "nPerc"
oPerc:bSetGet := {|u| If(PCount()>0,nPerc:=u,nPerc) }
oPerc:lVisibleControl := .T.
oPerc:lPassword := .F.
oPerc:lHasButton := .F.
oPerc:bWhen := {|| .F. }

oSay6 := TSAY():Create(oDlgPlan)
oSay6:cName := "oSay6"
oSay6:cCaption := STR0158 //"Plano:"
oSay6:nLeft := 10
oSay6:nTop := 85
oSay6:nWidth := 40
oSay6:nHeight := 17
oSay6:lShowHint := .F.
oSay6:lReadOnly := .F.
oSay6:Align := 0
oSay6:lVisibleControl := .T.
oSay6:lWordWrap := .F.
oSay6:lTransparent := .F.

oPlano := TGET():Create(oDlgPlan)
oPlano:cName := "oPlano"
oPlano:nLeft := 49
oPlano:nTop := 82
oPlano:nWidth := 140
oPlano:nHeight := 21
oPlano:lShowHint := .F.
oPlano:lReadOnly := .F.
oPlano:Align := 0
oPlano:cVariable := "cPlano"
oPlano:bSetGet := {|u| If(PCount()>0,cPlano:=u,cPlano) }
oPlano:lVisibleControl := .T.
oPlano:lPassword := .F.
oPlano:lHasButton := .F.
oPlano:bWhen := {|| .F. }

oCliente := TGET():Create(oDlgPlan)
oCliente:cName := "oCliente"
oCliente:nLeft := 260
oCliente:nTop := 82
oCliente:nWidth := 75
oCliente:nHeight := 21
oCliente:lShowHint := .F.
oCliente:lReadOnly := .F.
oCliente:Align := 0
oCliente:cVariable := "cCliente"
oCliente:bSetGet := {|u| If(PCount()>0,cCliente:=u,cCliente) }
oCliente:lVisibleControl := .T.
oCliente:lPassword := .F.
oCliente:lHasButton := .F.
oCliente:bWhen := {|| .F. }

oGrp9 := TGROUP():Create(oDlgPlan)
oGrp9:cName := "oGrp9"
oGrp9:cCaption := STR0159 //"Servi็os"
oGrp9:nLeft := 4
oGrp9:nTop := 115
oGrp9:nWidth := 640
oGrp9:nHeight := 250
oGrp9:lShowHint := .F.
oGrp9:lReadOnly := .F.
oGrp9:Align := 0
oGrp9:lVisibleControl := .T.

oSay11 := TSAY():Create(oDlgPlan)
oSay11:cName := "oSay11"
oSay11:cCaption := STR0160 //"Cliente:"
oSay11:nLeft := 214
oSay11:nTop := 85
oSay11:nWidth := 45
oSay11:nHeight := 17
oSay11:lShowHint := .F.
oSay11:lReadOnly := .F.
oSay11:Align := 0
oSay11:lVisibleControl := .T.
oSay11:lWordWrap := .F.
oSay11:lTransparent := .F.

oFolder := TFolder():New( 63, 4, aTitles, aPages, oDlgPlan,,,,.T.,.T., 316, 116 )
oFolder:bSetOption := { |nAtu| .T.,nFolder:=nAtu }

nPosPar	:= aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_PARCEL"} )
nPosItP := aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_ITEMPA"} )

for i := 1 to len( aServ )
	if aServ[i,5] <> 2 // Servico ja contratado, le da JIF
		aColsTmp := {}
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณInicializa o flag de desconto duplo de disciplinasณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nDescComu := 0                       
		JIG->( DbSetOrder(1))
		If Len(aItens) >= i .And. ValType(aItens[i,1,2]) == "C".And. JIG->( dbSeek( xFilial("JIG")+cPlano+aItens[i,1,2]+cCodCur+cPerLet+cHabili+aServ[i,1]) )
			JIG->( dbSeek( xFilial("JIG")+cPlano+aItens[i,1,2]+cCodCur+cPerLet+cHabili+aServ[i,1]) )
		else
			JIG->( dbSeek( xFilial("JIG")+cPlano) )
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณObtem o valor das parcelasณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery:= "select JF6_VALTOT TOTPARC "
		cQuery+= "from "+RetSqlName("JF6")+" "
		cQuery+= "WHERE JF6_FILIAL = '"+xFilial("JF6")+"' "
		cQuery+= "  AND JF6_CODFOR ='"+JIG->JIG_CODFOR+"' "
		cQuery+= "  AND D_E_L_E_T_ = ' '"

		dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
		nValor:= (cArqTrb)->TOTPARC 
		(cArqTrb)->(DbCloseArea())
				
		dbSelectArea("JIF")
		JIF->( dbSetOrder(1) )
		for j := 1 to len( aServ[i,3] )
			JIF->( dbSeek( xFilial("JIF")+cPlano+aServ[i,1]+PadR( aServ[i,3,j], TamSX3("JIF_CHAVE")[1] ) ) )
			while JIF->( !eof() .and. JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE == xFilial("JIF")+cPlano+aServ[i,1]+PadR( aServ[i,3,j], TamSX3("JIF_CHAVE")[1] ) )
				If nTipo != _TIPODISPEN .Or. (nTipo == _TIPODISPEN .And. Empty(JIF->JIF_NUMTIT)) // Se for a tela de dispensa de disciplina, e esta jแ tiver um numero de titulo, entao nao exibe a parcela
					aAdd( aColsTmp, Array( len(aHeadServ)+1 ) )
					aColsTmp[len(aColsTmp),len(aHeadServ)+1] := .F.
					for k := 1 to len( aHeadServ )
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณPega a coluna do valor para fazer o recalculo da parcela e adiciona as outras direto do arquivo ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If nTipo == _TIPODISPEN .And. (AllTrim(aHeadServ[k,2]) == "JIF_VALOR")
					    	nNovoValor := JIF->(FieldGet(FieldPos(aHeadServ[k,2])))
					    	nNovoValor := nNovoValor - ACCalcDesc(nNovoValor, cCodCur, cPerLet, cHabili, cCodDis, JIF->( FieldGet(FieldPos("JIF_VENCTO")) ))
					    	aColsTmp[len(aColsTmp),k] := nNovoValor
	     				ElseIf (AllTrim(aHeadServ[k,2])) == "JIF_VBOLSA"
	     					nColBolsa := k
	        				If FunName() == "ACAA240"
								if allTrim(JIF->JIF_NUMTIT) != ""
									nNovoValor := 0
								else
								    //PROBLEMA - JIF EM BRANCO																		
									nNovoValor := JIF->JIF_VBOLSA 
								endif
     			                aColsTmp[len(aColsTmp),k] := nNovoValor
                            Else
								aColsTmp[len(aColsTmp),k] := JIF->( FieldGet(FieldPos(aHeadServ[k,2])) ) 
							Endif 
						/*ElseIf (AllTrim(aHeadServ[k,2]) == "JIF_VALOR")	        
                           If Empty(JIF->JIF_NUMTIT) .and. nOpc == 4
								JF7->( dbSetOrder(1) )
								If JF7->( dbSeek( xFilial("JF7")+JIG->JIG_CODFOR+JIF->(JIF_PARCEL+JIF_ITEMPA)))
 		                    	    aColsTmp[len(aColsTmp),k] := ( JF7->JF7_PERPAR / 100 ) * nValor * ( nPerc / 100 )
 		     					Else
									aColsTmp[len(aColsTmp),k] := JIF->( FieldGet(FieldPos(aHeadServ[k,2])) )
								EndIf
    	                    Else
        	                    aColsTmp[len(aColsTmp),k] := JIF->( FieldGet(FieldPos(aHeadServ[k,2])) )
        	                EndIf */
						 Else
						     aColsTmp[len(aColsTmp),k] :=  JIF->( FieldGet(FieldPos(aHeadServ[k,2])) )  
						 EndIf    
						 
					next k
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณaumenta o tamanho do vetor de Itens caso ele ณ
					//ณseja menor que o tamanho da aGets (servicos).ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If Len(aItens) < i
						ASize(aItens, i)			
						aItens[i] := Array(1,2)
					EndIf
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณaumenta o tamanho do vetor de Itens caso ele seja ณ
					//ณmenor que o tamanho do vetor de aCols (parcelas). ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If Len(aItens[i]) < Len(aColsTmp)
						aAdd(aItens[i], Array(2))
					EndIf
					
					// adiciona o valor dos itens no array
					aItens[i,len(aColsTmp),1] := JIF->JIF_ITEMPA
					aItens[i,len(aColsTmp),2] := JIF->JIF_ITEM
							
				EndIf
				JIF->( dbSkip() )
			end
		next j
		/* tbb - verifica qual foi o servico contratado (para seleciona-lo no combo */
		If Len(aItens) >= i .And. ValType(aItens[i,1,2]) == "C".And. JIG->( dbSeek( xFilial("JIG")+cPlano+aItens[i,1,2]+cCodCur+cPerLet+cHabili+aServ[i,1]) )
			cForma := JIG->JIG_CODFOR
		EndIf
		
		if Empty( aColsTmp )
			aColsTmp := aClone( aColsServ )
		endif
	else
		aColsTmp := aClone( aColsServ )
	endif
	
	//Verifica se permite alterar os valores das parcelas
	lAltParc :=   nOpc == 3 .or. nOpc == 4 //3=Matricula; 4=Alteracao
	
	If ExistBlock ("AC060ALT")    
		lAltParc:= ExecBlock( "AC060ALT",.F.,.F.,{nOpc,__CUSERID,cUsername})
	Endif
	aGets[i]	:= MsNewGetDados():New(21,1,103,314,IIF(nTipo == _TIPODISPEN,GD_UPDATE,IIF(lAltParc, GD_INSERT+GD_DELETE+GD_UPDATE,NIL)),/*"ACVlCPLOk()"*/,/*"ACVlCPTOk()"*/,"JIF_ITEM+JIF_PARCEL",/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,/*delok*/, oFolder:aDialogs[i], aHeadServ, aClone( aColsTmp ))
	aGets[i]:oBrowse:bChange := {|| .T. }

	oSay12 := TSAY():Create(oFolder:aDialogs[i])
	oSay12:cName := "oSayForma"+Alltrim(Str(i))
	oSay12:cCaption := STR0161 //"Forma de pagamento: "
	oSay12:nLeft := 4
	oSay12:nTop := 16
	oSay12:nWidth := 160
	oSay12:nHeight := 17
	oSay12:lShowHint := .F.
	oSay12:lReadOnly := .F.
	oSay12:Align := 0
	oSay12:lVisibleControl := .T.
	oSay12:lWordWrap := .F.
	oSay12:lTransparent := .F.

	oCodFor := TCOMBOBOX():Create(oFolder:aDialogs[i])
	oCodFor:cName := "oCodFor"+Alltrim(Str(i))
	oCodFor:nLeft := 120
	oCodFor:nTop := 13
	oCodFor:nWidth := 240
	oCodFor:nHeight := 21
	oCodFor:lShowHint := .F.
	oCodFor:lReadOnly := .F.
	oCodFor:Align := 0
	oCodFor:cVariable := "cCodFor"+Alltrim(Str(i))
	oCodFor:bSetGet := &( "{|u| If(PCount()>0,cCodFor"+Alltrim(Str(i))+":=u,cCodFor"+Alltrim(Str(i))+") }" )
	oCodFor:lVisibleControl := .T.
	oCodFor:aItems := GetForPag( aServ[i,1], Len(aServ[i,3]), cCodCur, cPerLet, cHabili, cNumRA )
	oCodFor:nAt := 0
	oCodFor:bChange := {|| SetForPag( aGets, , cNumRA, cCodCur, cPerLet, nTipo, cPlano, cHabili, oCodFor) }

	if !Empty( oCodFor:aItems )
		nForma := aScan(oCodFor:aItems, {|x| At(cForma,x) == 1})
	   	If nForma  <> 0 // tbb  - busca no array de aItens o codigo da forma de pagamento
			Eval( &("{|| cCodFor"+Alltrim(Str(i))+" := '"+oCodFor:aItems[nForma]+"' }") )
			//oCodFor:Disable()
		Else
			Eval( &("{|| cCodFor"+Alltrim(Str(i))+" := '"+oCodFor:aItems[1]+"' }") )
		EndIf
		
		if FunName() == "ACAA060"
			//Se for MATRICULA, verifica se foi selecionado o servico padrao de MENSALIDADE
			//isso porque se selecionar mais de um servico, pega sempre o cod. do plano do ultimo e efetiva o aluno
			//caso o outro servico esteja definido que nao efetiva o aluno na baixa do titulo
			if lMatricula //.and. aServ[i,1] == "001" //Servico padrao de MENSALIDADE
				cForma := Left( oCodFor:aItems[1], TamSX3( "JF6_CODFOR" )[1] )
			endif
			if !lMatricula .or. empty(cForma)
				cForma := Left( oCodFor:aItems[1], TamSX3( "JF6_CODFOR" )[1] )
			endif
		else
			cForma := Left( oCodFor:aItems[1], TamSX3( "JF6_CODFOR" )[1] )
		endif
	else
		Eval( &("{|| cCodFor"+Alltrim(Str(i))+" := '"+CriaVar("JIG_CODFOR")+"' }") )
	endif

	// tbb - If &("cCodFor"+Alltrim(Str(nFolder)))// verifica se ja existe uma forma de pagamento contratada
    
	nPosVencto := aScan( aHeadServ, { |x| Alltrim(x[2])=="JIF_VENCTO" } )
	
	if Len( aGets[i]:aCols ) == 1 .and. Empty( aGets[i]:aCols[1,nPosVencto] )
		// Alimenta os valores iniciais da getdados
		SetForPag( aGets, i, cNumRA, cCodCur, cPerLet, nTipo, cPlano,cHabili, oCodFor)
	endif
next i

//Ponto de Entrada antes da Exibicao da tela de formas de pagto x aluno
if ExistBlock( "ACPlPg01" )
	ExecBlock( "ACPlPg01", .F., .F., {cNumRA, cCodCur, cPerLet, cHabili, nOpc, aResp, aServ} )
endif

oDlgPlan:Activate()

if lConfirma .and. lNovoPlano
	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End
elseif !lConfirma .and. lNovoPlano
	While (GetSX8Len() > nSaveSX8)
		RollBackSX8()
	End
endif

if lConfirma
 	//Ponto de Entrada ao confirmar a tela de formas de pagto x aluno
 	if ExistBlock( "ACPlPg02" )
		ExecBlock( "ACPlPg02", .F., .F., {cNumRA, cCodCur, cPerLet, cHabili, nOpc, aResp, aServ, aGets[1]:aCols } )
	endif	
endif

Return( cForma )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSetForPag บAutor  ณ                    บ Data ณ   /   /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณObtem os valores iniciais da forma de pagamento.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SetForPag( aGets, nFolder, cNumRA, cCodCur, cPerLet, nTipo, cPlano,cHabili, oCodFor )
Local cCodFor
Local oGetD
Local cCampo
Local i,nJ
Local nValor
Local nValorCalc 	:= 0                                                        

Local dData			:= dDatabase
Local nValorBolsa	:= 0
Local cItemPlPag	:= ""
Local dDtAnt		:= dDatabase //Data anterior
Local lACForPgDt    := ExistBlock( "ACForPgDt" )
Local cDescServ		:= ""
Local lTaxa         :=.F.
Local nTxBolsa      := 0      
Local nTxTotBolsa   := 0
Local aReturn       := {} 
Local aBolsa        := {}
Local lTemItem		:= .f.
Local cCodServ		:= ""
Local nVlrTmpBolsa  := 0
Local lServMENSAL   := .F.
Local aColsAnt      := {}
Local nPosNumTit	:= aScan( aHeadServ, { |x| Alltrim(x[2]) == "JIF_NUMTIT" } )
Local nPosPrfTit	:= aScan( aHeadServ, { |x| Alltrim(x[2]) == "JIF_PRFTIT" } )
Local cCalend       := ""
Local cFormaPg      := ""
Local cQuery        := ""
Local lZeraAcols    := .F.
Local lProcessa     := .T.
Local nForma        := 0
Local cArqTrb		:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Default nFolder     := oFolder:nOption
Default cHabili     := ""

A060AtuCurso(.F.,cCodCur,cPerLet) // Atualiza curso selecionado para a bolsa de estudos
cCodFor	:= &( "cCodFor"+Alltrim(Str(nFolder)) )
oGetD	:= aGets[nFolder]
cFormaPg := Left( &("cCodFor"+Alltrim(Str(nFolder))), 6 ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณaumenta o tamanho do vetor de Itens caso ele ณ
//ณseja menor que o tamanho da aGets (servicos).ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aItens) < nFolder
	ASize(aItens, nFolder)			
	aItens[nFolder] := Array(1,2)
EndIf

cQuery:= "select count(*) TOTPARC "
cQuery+= "from "+RetSqlName("JF7")+" "
cQuery+= "WHERE JF7_FILIAL = '"+xFilial("JF7")+"' "
cQuery+= "  AND JF7_CODFOR ='"+cFormaPg+"' "
cQuery+= "  AND D_E_L_E_T_ = ' '"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
nTotParc:= (cArqTrb)->TOTPARC
(cArqTrb)->(DbClosearea())
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem o valor do cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nValor	:= Val( StrTran( StrTran( Left( Subs( cCodFor, At("$", cCodFor)+2 ), At(")",Subs( cCodFor, At("$", cCodFor)+2 ))- 1 ), ".", "" ), ",", ".") )
cDescServ := Alltrim(substr(cCodFor,AT(")",cCodFor)+4))

JF7->( dbSetOrder(1) )
if JF7->( dbSeek( xFilial("JF7")+Left( cCodFor, TamSX3("JF6_CODFOR")[1] ) ) )
	
	//Se for ALTERACAO ou MATRICULA recalcula o vabor da BOLSA
   if FunName() $ "ACAA060|ACAA240" .and. (lAltera .or. lMatricula)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณObtem o valor Taxa da bolsa de estudo do alunoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aReturn      := ACTxBolsa(nValor, cNumRA, cCodCur, cDescServ,,dData)
	
		nTxTotBolsa	:= aReturn[1]
		
		aBolsa      := aReturn[2]
	endif
	
	If Len(aColsAnt) > nTotParc
		//Guarda as parcelas da forma de pagamento anterior
		aColsAnt := aClone(oGetD:aCols)
		For i:=1 to Len(aColsAnt)
			if empty(aColsAnt[i][nPosNumTit]) 
	            lZeraAcols:= .T.
			else
				SE1->(DbSetOrder(1)) //E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
				If !SE1->(DBSeek(xFilial("SE1") + aColsAnt[i][nPosPrfTit] + aColsAnt[i][nPosNumTit]))	
		            lZeraAcols:= .T.
				EndIf
			EndIf
		Next
	Else
	    lZeraAcols:= .T.
	EndIf
    If lZeraAcols
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta o aColsณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oGetD:aCols := {}
	EndIf	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicializa o flag de desconto duplo de disciplinasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nDescComu := 0
	
	cItemPlPag := ACItemPlPag(cPlano, nFolder)
	      
    JIG->(DbSetOrder(1))
    If JIG->( dbSeek( xFilial("JIG")+cPlano+ cItemPlPag)) 
       If cFormapg <> JIG->JIG_CODFOR .and. !lZeraAcols
          lProcessa:= .F.
		  MsgAlert(STR0304) //"Todos os titulos jแ foram gerados, exclua primeiro os titulos antes de trocar a forma de pagamento.")
		  nForma := aScan(oCodFor:aItems, {|x| At(JIG->JIG_CODFOR,x) == 1})
	   	  If nForma  <> 0 // tbb  - busca no array de aItens o codigo da forma de pagamento
			 Eval( &("{|| cCodFor"+Alltrim(Str(nFolder))+" := '"+oCodFor:aItems[nForma]+"' }") )
			 //oCodFor:Disable()
		  Else
			 Eval( &("{|| cCodFor"+Alltrim(Str(nFolder))+" := '"+oCodFor:aItems[1]+"' }") )
		  EndIf
		  oCodFor:Refresh()
       EndIf
    EndIf      
    If lProcessa  
		JIF->(DBSetOrder(1)) //JIF_FILIAL, JIF_CODPLA, JIF_CODSER, JIF_CHAVE, JIF_PARCEL, JIF_ITEMPA, R_E_C_N_O_, D_E_L_E_T_
	
		while JF7->( !eof() .and. JF7_FILIAL+JF7_CODFOR == xFilial("JF7")+Left( cCodFor, TamSX3("JF6_CODFOR")[1] ) )
			lTemItem := .F.
			aAdd( oGetD:aCols, Array( len(aHeadServ)+1 ) )
			oGetD:aCols[len(oGetD:aCols),len(aHeadServ)+1] := .F.
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณaumenta o tamanho do vetor de Itens caso ele seja ณ
			//ณmenor que o tamanho do vetor de aCols (parcelas). ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Len(aItens[nFolder]) < Len(oGetD:aCols)
				aAdd(aItens[nFolder], Array(2))
			EndIf
	        JIG->(DbSetOrder(1))
	        If JIG->( dbSeek( xFilial("JIG")+cPlano+ cItemPlPag)) 
	        	cCodServ := JIG->JIG_CODSER
	        Endif
	
//			if JIF->( dbSeek( xFilial("JIF")+cPlano+ cCodServ + JIG->JIG_CHAVE + JF7->JF7_PARCEL + JF7->JF7_ITEMPA))
			if JIF->( dbSeek( xFilial("JIF")+cPlano+ cCodServ + JIG->JIG_CHAVE + JF7->JF7_PARCEL))
				//verifica se parcela foi gerado boleto 
				SE1->(DbSetOrder(1)) //E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
				If SE1->(DBSeek(xFilial("SE1") + JIF->JIF_PRFTIT + JIF->JIF_NUMTIT))	
				     lTemItem := .t.
				EndIf
			EndIf		    
					
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGera o valor para todos os itens do aHeaderณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			for i := 1 to len( aHeadServ )
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณObtem a descricao do campoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cCampo := Alltrim( aHeadServ[i,2] )
				
				If lTemItem
	               	oGetD:aCols[len(oGetD:aCols),i]  := &("JIF->"+Alltrim(cCampo))
	               	if cCampo == "JIF_VENCTO"
		               	dDtAnt 	:= oGetD:aCols[len(oGetD:aCols),i]
		               	dData 	:= oGetD:aCols[len(oGetD:aCols),i]
	               	endif
				Else
	
	
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณObtem o valor ja calculado da parcela (percentual do responsavel financeiro e percentual da parcela)ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					nValorCalc := ( JF7->JF7_PERPAR / 100 ) * nValor * ( nPerc / 100 )
					//if JF7->( FieldPos( StrTran( cCampo, "JIF_", "JF7_" ) ) ) > 0
						//oGetD:aCols[Len(oGetD:aCols),i] := JF7->( FieldGet( FieldPos( StrTran( cCampo, "JIF_", "JF7_" ) ) ) )
					If Alltrim(cCampo) == "JIF_PARCEL"
						oGetD:aCols[Len(oGetD:aCols),i] := JF7->JF7_PARCEL
					elseif Alltrim(cCampo) == "JIF_VALOR"
						If nTipo == _TIPODISPEN								
							oGetD:aCols[len(oGetD:aCols),i] := (nValorCalc - ACCalcDesc(nValorCalc, cCodCur, cPerLet, cHabili, cCodDis, dData))
						Else					
							oGetD:aCols[len(oGetD:aCols),i]	 := nValorCalc
						EndIf
				
					elseif Alltrim(cCampo) == "JIF_VENCTO"
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณObtem a data de vencimento da parcelaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						cCalend := Posicione("JAR",1,xFilial("JAR")+cCODCUR+cPERLET+cHABILI,"JAR_CALACA")
						dData   := AcDtVtoPar(JF7->JF7_TIPINT,JF7->JF7_DIACOB,JF7->JF7_INTERV,dData,dDtAnt,cCalend)
						// Cria็ใo do ponto de entrada para alterar a data de vencimento dData
						If lACForPgDt			
							//ra, codcur, perlet, habili, nTipo,codplano,  datavencimento, parcela,valor parcela,codigo do servico	
							dData := ExecBlock("ACForPgDt", .F., .F., {cNumRA, cCodCur, cPerLet, cHabili, nTipo, cPlano,dData,JF7->JF7_PARCEL,nValorCalc,Left( cCodFor, TamSX3("JF6_CODFOR")[1]  )} )
						EndIf
					
						dDtAnt := dData
						oGetD:aCols[len(oGetD:aCols),i]	:= dData
				
					elseif Alltrim(cCampo) == "JIF_VBOLSA"  // calcula o valor referente a bolsa de estudos
					    
						//Se for somente Visualizacao
					   if FunName() == "ACAA060" .and. lVisual
					   	oGetD:aCols[len(oGetD:aCols),i]	:= JIF->JIF_VBOLSA
					   else
						    
						   nValorCalc := ( JF7->JF7_PERPAR / 100 ) * nValor * ( nPerc / 100 )			
						    
						   nTaxaBolsa := nTxTotBolsa 
						    
						   nVlrTmpBolsa := 0
						    
						   JF6->( dbSetOrder(1) ) //JF6_FILIAL+JF6_CODFOR
						   JF6->( dbSeek( xFilial("JF6")+JF7->JF7_CODFOR ) )
		
					    	lServMENSAL := JF6->JF6_CODSER == "001" //Verifica se eh servico de mensalidade "001"
						    
						   //           1          2         3          4          5          6           7         8       9
						   //aBolsa{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,JC5_PERBOL,JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR}
						   For nJ:=1 To Len(aBolsa)
						    	
						   	//Verifica se Aplica bolsa para a parcela
						    	if Val(JF7->JF7_PARCEL) > 1 .or. !lServMENSAL .or. (lServMENSAL .and. JF6->JF6_COBMAT == "1" .and. Val(JF7->JF7_PARCEL) == 1 .and. aBolsa[nJ][9] == "1") .or. ; //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
						    		(lServMENSAL .and. JF6->JF6_COBMAT == "2" .and. Val(JF7->JF7_PARCEL) == 1 ) // se for parcela MES e nใo cobrar matricula ceder desconto
						    		//Se estiver dentro da vigencia
							    	IF (dData >= stod(aBolsa[nJ][6])) .and. (dData <= stod(aBolsa[nJ][7]))
							    	   	if ! Empty(aBolsa[nJ][4])
								    		nTxBolsa := aBolsa[nJ][4]/100
								    	Else
								    	    nTxBolsa := aBolsa[nJ][5]
								    	Endif
								    	lTaxa:=.T.
								    	
										if aBolsa[nJ][4] > 0  .and. nVlrTmpBolsa == 0
											nVlrTmpBolsa := nValorCalc * nTxBolsa
										elseif aBolsa[nJ][4] > 0
											nVlrTmpBolsa += (nValorCalc-nVlrTmpBolsa) * nTxBolsa
										elseif nVlrTmpBolsa == 0
											nVlrTmpBolsa := nTxBolsa
										else 
											nVlrTmpBolsa += nTxBolsa
										endif
								    Endif
							    	
							    endif
							Next nJ
							
							if lTaxa
								//nTaxaBolsa -=nTxBolsa
								nTxBolsa   := 0				
							Endif
							
							
							If nTipo == _TIPODISPEN					
								oGetD:aCols[len(oGetD:aCols),i]	:=  (nValorCalc - ACCalcDesc(nValorCalc, cCodCur,cPerLet, cHabili, cCodDis, dData)) * nTaxaBolsa
							Else					
								oGetD:aCols[len(oGetD:aCols),i]	:= IIf(FunName()!="ACAA240", nVlrTmpBolsa, nValorCalc * nTaxaBolsa)//nVlrTmpBolsa//nValorCalc * nTaxaBolsa
							EndIf
					   
						endif
						
					else
						oGetD:aCols[len(oGetD:aCols),i] := CriaVar( cCampo )
					endif
				EndIf
			next i
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณatribui o valor do Item da parcela (usado na JF7)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aItens[nFolder, Len(oGetD:aCols), 1] := JF7->JF7_ITEMPA
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณatribui o valor do Item do Pl. de Pagamento (usado na JIF e JIG)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aItens[nFolder, Len(oGetD:aCols), 2] := cItemPlPag
			JF7->( dbSkip() )
		end
		//Adiciona as demais parcelas que jah possuem titulos gerados
		for i:=1 to Len(aColsAnt)
			if !empty(aColsAnt[i][nPosNumTit]) //Se ja possuir titulo gerado, mantem a parcela
				if aScan( oGetD:aCols, { |x| Alltrim(x[nPosNumTit]) == AllTrim(aColsAnt[i][nPosNumTit]) } ) == 0
					aAdd( oGetD:aCols, aColsAnt[i] )
					oGetD:aCols[len(oGetD:aCols),len(aHeadServ)+1] := .F.
				endif
			endif
		next i
		oGetD:aCols:= aSort( oGetD:aCols,,,{|x,y| x[1]+x[5]+x[6] < y[1]+y[5]+y[6] } )
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o vetor de Itens nao e maior ณ
	//ณque a quantidade de parcelas da forma    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	If Len(aItens[nFolder]) > Len(oGetD:aCols)
		ASize(aItens[nFolder], Len(oGetD:aCols))
	EndIf
	
	if Empty( oGetD:aCols )
		oGetD:aCols := aClone( aColsServ )
	endif
	
	oGetD:nAt := 1
	oGetD:oBrowse:Refresh()
endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACLoadRespบAutor  ณRafael Rodrigues    บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona os responsaveis financeiros do aluno e o aluno,   บฑฑ
ฑฑบ          ณcaso os responsaveis nao completem 100%.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACLoadResp( cNumRA, cCodCur, cPerLet, cHabili )
Local aRet		:= {}
Local cQuery   	:= ""
Local cQuery2  	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()
Local cAlias2	:= GetNextAlias()
Local nPerc		:= 0

cQuery := "select distinct JC1_NOME, JC1_PERC, JC1_CLIENT, JC1_LOJA, JC1_ITEM"
cQuery += "  from "+RetSQLName("JC1")+" JC1"
cQuery += " where JC1_FILIAL = '"+xFilial("JC1")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JC1_NUMRA  = '"+cNumRA+"'"
//cQuery += "   and JC1_TIPO in ('2','3')"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
TCSetField( cAlias, "JC1_PERC", "N", TamSX3("JC1_PERC")[1], TamSX3("JC1_PERC")[2] )

JIE->( dbSetOrder(2) )
JIG->( dbSetOrder(1) )	//JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE

while (cAlias)->( !eof() )
	nPerc += (cAlias)->JC1_PERC                                                   
	If JC1_PERC == 0
		If JIE->( dbSeek( xFilial("JIE")+cNumRA+(cAlias)->(JC1_CLIENT+JC1_LOJA ) ) ) 
			(cAlias)->( aAdd( aRet, { JC1_NOME, JC1_PERC, JC1_CLIENT, JC1_LOJA, "", {}, JC1_ITEM } ) )
		EndIf
	Else
		(cAlias)->( aAdd( aRet, { JC1_NOME, JC1_PERC, JC1_CLIENT, JC1_LOJA, "", {}, JC1_ITEM } ) )
	EndIf
	if JIE->( dbSeek( xFilial("JIE")+cNumRA+(cAlias)->(JC1_CLIENT+JC1_LOJA ) ) )
		aRet[len(aRet),5] := JIE->JIE_CODPLA
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuery para obter o codigo do servico e a chave do planos de pagamento X servicos deste responsavel ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery2 := "SELECT JIG_CODSER, JIG_CHAVE"
		cQuery2 += " FROM "+RetSQLName("JIG")+" JIG "
		cQuery2 += " WHERE JIG_FILIAL = '"+xFilial("JIG")+"'"
		cQuery2 += " AND JIG_CODPLA = '"+JIE->JIE_CODPLA+"'"
		cQuery2 += " AND JIG_CODCUR = '"+cCodCur+"'"
		cQuery2 += " AND JIG_PERLET = '"+cPerLet+"'"
		cQuery2 += " AND JIG_HABILI = '"+cHabili+"'"
		cQuery2 += " AND JIG.D_E_L_E_T_ = ' '"
		
		cQuery2 := ChangeQuery( cQuery2 )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .F., .F. )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณObtem o codigo do sevico e a chave ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While (cAlias2)->(!Eof())
		    if ( nPos:= aScan( aRet[len(aRet),6], {|x| x[1]+x[2] == (cAlias2)->(JIG_CODSER+JIG_CHAVE) } ) ) == 0
				aAdd( aRet[len(aRet),6], { (cAlias2)->JIG_CODSER, (cAlias2)->JIG_CHAVE } )
			endif
			(cAlias2)->(dbSkip())
		EndDo
		
		(cAlias2)->( dbCloseArea() )
		
  		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDepois de um dbCloseArea ative outra area qualquerณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("JC7")
	else
		if JIE->( dbSeek( xFilial("JIE")+cNumRA) ) 
			IF (cAlias)->JC1_PERC == 100
				aRet[len(aRet),5] := JIE->JIE_CODPLA
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณQuery para obter o codigo do servico e a chave do planos de pagamento X servicos deste responsavel ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cQuery2 := "SELECT JIG_CODSER, JIG_CHAVE"
				cQuery2 += " FROM "+RetSQLName("JIG")+" JIG "
				cQuery2 += " WHERE JIG_FILIAL = '"+xFilial("JIG")+"'"
				cQuery2 += " AND JIG_CODPLA = '"+JIE->JIE_CODPLA+"'"
				cQuery2 += " AND JIG_CODCUR = '"+cCodCur+"'"
				cQuery2 += " AND JIG_PERLET = '"+cPerLet+"'"
				cQuery2 += " AND JIG_HABILI = '"+cHabili+"'"
				cQuery2 += " AND JIG.D_E_L_E_T_ = ' '"
				
				cQuery2 := ChangeQuery( cQuery2 )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .F., .F. )
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณObtem o codigo do sevico e a chave ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				While (cAlias2)->(!Eof())
				    if ( nPos:= aScan( aRet[len(aRet),6], {|x| x[1]+x[2] == (cAlias2)->(JIG_CODSER+JIG_CHAVE) } ) ) == 0
						aAdd( aRet[len(aRet),6], { (cAlias2)->JIG_CODSER, (cAlias2)->JIG_CHAVE } )
					endif
					(cAlias2)->(dbSkip())
				EndDo
				
				(cAlias2)->( dbCloseArea() )
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณDepois de um dbCloseArea ative outra area qualquerณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				dbSelectArea("JC7")
			EndIf
	    endIf
	endif
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

if nPerc < 100
	JA2->( dbSetOrder(1) )
	if JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
		JA2->( aAdd( aRet, { JA2_NOME, 100-nPerc, JA2_CLIENT, JA2_LOJA, "", {}, "" } ) )
		if JIE->( dbSeek( xFilial("JIE")+cNumRA+JA2->(JA2_CLIENT+JA2_LOJA ) ) )
			aRet[len(aRet),5] := JIE->JIE_CODPLA
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuery para obter o codigo do servico e a chave do planos de pagamento X servicos deste responsavel ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cQuery2 := "SELECT JIG_CODSER, JIG_CHAVE"
			cQuery2 += " FROM "+RetSQLName("JIG")+" JIG "
			cQuery2 += " WHERE JIG_FILIAL = '"+xFilial("JIG")+"'"
			cQuery2 += " AND JIG_CODPLA = '"+JIE->JIE_CODPLA+"'"
			cQuery2 += " AND JIG_CODCUR = '"+cCodCur+"'"
			cQuery2 += " AND JIG_PERLET = '"+cPerLet+"'"
			cQuery2 += " AND JIG_HABILI = '"+cHabili+"'"
			cQuery2 += " AND JIG.D_E_L_E_T_ = ' '"
			
			cQuery2 := ChangeQuery( cQuery2 )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .F., .F. )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณObtem o codigo do sevico e a chave ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			While (cAlias2)->(!Eof())
			    if ( nPos:= aScan( aRet[len(aRet),6], {|x| x[1]+x[2] == (cAlias2)->(JIG_CODSER+JIG_CHAVE) } ) ) == 0
					aAdd( aRet[len(aRet),6], { (cAlias2)->JIG_CODSER, (cAlias2)->JIG_CHAVE } )
				endif
				(cAlias2)->(dbSkip())
			EndDo
			
			(cAlias2)->( dbCloseArea() )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDepois de um dbCloseArea ative outra area qualquerณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("JC7")
		endif
	endif
endif

RestArea(aArea)

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACLoadServบAutor  ณRafael Rodrigues    บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona os servicos educacionais disponiveis para o aluno บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACLoadServ( cNumRA, cCodCur, cPerLet, cHabili )
Local aRet	:= {}
Local cQuery   	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()

cQuery := "select distinct JI7_CODSER, JI7_DESSER "
cQuery += "  from "+RetSQLName("JI7")+" JI7"
cQuery += " where JI7_FILIAL = '"+xFilial("JI7")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JI7_TIPO   = '2'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !eof() )
	(cAlias)->( aAdd( aRet, { 2, JI7_CODSER, JI7_DESSER, .T., cCodCur+cPerLet+cHabili, ACServPag( cNumRA, cCodCur, cPerLet, cHabili, JI7_CODSER, "" ) } ) )
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

if ExistBlock( "ACLServ" )
	aRet := ExecBlock( "ACLServ", .F., .F., aClone( aRet ) )
endif

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACSelResp บAutor  ณRafael Rodrigues    บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona um dos responsaveis financeiros do aluno.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACSelResp( aResp, aServ, cNumRA, nRet, lFirst )
Local oDlgResp,oGrp,oSay1,oSay2,oListResp,oBtOk,oBtCancel,oGrp2,oSay9,oListServ
Local oVerde		:= LoadBitmap(GetResources(), "BR_VERDE"    )
Local oVermelho		:= LoadBitmap(GetResources(), "BR_VERMELHO" )
Local oAmarelo		:= LoadBitmap(GetResources(), "BR_AMARELO"  )
Local lConfirma		:= .F.

nRet := 0

oDlgResp := MSDIALOG():Create()
oDlgResp:cName := "oDlgResp"
oDlgResp:cCaption := STR0162 //"Sele็ใo de responsแvel financeiro"
oDlgResp:nLeft := 0
oDlgResp:nTop := 0
oDlgResp:nWidth := 450
oDlgResp:nHeight := 407
oDlgResp:lShowHint := .F.
oDlgResp:lCentered := .T.

oGrp := TGROUP():Create(oDlgResp)
oGrp:cCaption := STR0163 //"Responsแveis"
oGrp:nLeft := 4
oGrp:nTop := 4
oGrp:nWidth := 434
oGrp:nHeight := 160
oGrp:lShowHint := .F.
oGrp:lReadOnly := .F.
oGrp:Align := 0
oGrp:lVisibleControl := .T.

oSay1 := TSAY():Create(oDlgResp)
oSay1:cCaption := STR0164 //"Selecione abaixo o responsแvel financeiro para o qual deseja"
oSay1:nLeft := 10
oSay1:nTop := 20
oSay1:nWidth := 420
oSay1:nHeight := 17
oSay1:lShowHint := .F.
oSay1:lReadOnly := .F.
oSay1:Align := 0
oSay1:lVisibleControl := .T.
oSay1:lWordWrap := .F.
oSay1:lTransparent := .F.

oSay2 := TSAY():Create(oDlgResp)
oSay2:cName := "oSay2"
oSay2:cCaption := STR0165 //"definir ou alterar o plano de pagamentos"
oSay2:nLeft := 10
oSay2:nTop := 37
oSay2:nWidth := 420
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oListResp := TWBrowse():New( 27, 05, 210, 50, {|| }, {STR0078, STR0166, STR0167}, {}, oDlgResp,,,,,,,,,,,,,,.T.,,,,,) //"Nome"###"Percent"###"Plano"
//oListResp:aColSizes := { 300, 120  }
oListResp:SetArray( aResp )
oListResp:bLine := {|| {aResp[oListResp:nAt, 1],;   // Nome
						aResp[oListResp:nAt, 2],;	// Percentual
						aResp[oListResp:nAt, 5] } }	// Plano

oGrp2 := TGROUP():Create(oDlgResp)
oGrp2:cCaption := STR0159 //"Servi็os"
oGrp2:nLeft := 4
oGrp2:nTop := 170
oGrp2:nWidth := 434
oGrp2:nHeight := 172
oGrp2:lShowHint := .F.
oGrp2:lReadOnly := .F.
oGrp2:Align := 0
oGrp2:lVisibleControl := .T.

oSay9 := TSAY():Create(oDlgResp)
oSay9:cCaption := STR0168 //"Selecione abaixo os servi็os que deseja incluir no plano de pagamentos"
oSay9:nLeft := 10
oSay9:nTop := 188
oSay9:nWidth := 420
oSay9:nHeight := 17
oSay9:lShowHint := .F.
oSay9:lReadOnly := .F.
oSay9:Align := 0
oSay9:lVisibleControl := .T.
oSay9:lWordWrap := .F.
oSay9:lTransparent := .F.

oListServ := TWBrowse():New( 103, 05, 210, 65, {|| }, {" ",STR0169,STR0135}, {}, oDlgResp,,,,,,,,,,,,,,.T.,,,,,) //"C๓d."###"Descri็ใo"
//oListServ:aColSizes := { 300, 120  }
oListServ:SetArray( aServ )
oListServ:blDblClick := { || ACMkServ(oListServ, aServ) }
oListServ:bLine := {|| {if(aServ[oListServ:nAt, 1] == 1, oVerde, if( aServ[oListServ:nAt, 1] == 2, oVermelho, oAmarelo ) ),;	// Flag de marcacao
						aServ[oListServ:nAt, 2] ,;	// Codigo
						aServ[oListServ:nAt, 3] } }	// Descricao

// A chamada ficou aqui porque antes da criacao do ListServ da erro de variable does not exist no segundo parametro
oListResp:bChange := {|| ListRespCh( oListResp, oListServ, aResp, aServ ) }

oBtOk := TButton():Create(oDlgResp)
oBtOk:cName := "oBtOk"
oBtOk:cCaption := STR0284//Prosseguir
oBtOk:nLeft := 320
oBtOk:nTop := 345
oBtOk:nWidth := 52
oBtOk:nHeight := 22
oBtOk:lShowHint := .F.
oBtOk:lReadOnly := .F.
oBtOk:Align := 0
oBtOk:bAction := {|| if( SelRespOk( @aResp, oListResp:nAt, cNumRA,aServ[oListServ:nAt, 1] ,oListServ, aServ), ( nRet := oListResp:nAt, lConfirma := .T., oDlgResp:End() ), nil ) }

oBtCancel := TButton():Create(oDlgResp)
oBtCancel:cName := "oBtCancel"
oBtCancel:cCaption := if( lFirst, STR0170, STR0285 )
oBtCancel:nLeft := 380
oBtCancel:nTop := 345
oBtCancel:nWidth := 52
oBtCancel:nHeight := 22
oBtCancel:lShowHint := .F.
oBtCancel:lReadOnly := .F.
oBtCancel:Align := 0
oBtCancel:bAction := {|| oDlgResp:End() }

oDlgResp:Activate()

Return lConfirma

//
//
//
Static Function SelRespOk( aResp, nResp, cNumRA, nServ,oListServ,aServ )
Local lRet	:= .T.
if Empty( aResp[nResp,3] ) .and. !Empty( aResp[nResp,7] )
	if Aviso( STR0171, STR0172+Chr(13)+Chr(10)+STR0173,{STR0174,STR0175}, 3 ) == 1 //"Aten็ใo"###"Este responsแvel nใo possui vํnculo a um cliente, e desta forma nใo serแ possํvel prosseguir."###"Deseja gerar o vํnculo agora?"###"Confirmar"###"Voltar"
		AC240CliRF( cNumra, aResp[nResp,7] )
		aResp[nResp, 3]	:= JC1->JC1_CLIENT
		aResp[nResp, 4]	:= JC1->JC1_LOJA
	else
		lRet := .F.
	endif
endif
if !Empty( cNumRA ) .and. !Empty(  aResp[nResp,7] ) .and. nServ == 1
	JC1->( dbSetOrder(1) )
	JC1->( dbSeek( xFilial("JC1")+cNumRA+aResp[nResp,7] ) )
	If JC1->JC1_TIPO == '1'
		MsgAlert(STR0305)    //"Este Responsแvel nใo ้ mais do tipo Financeiro e nใo serแ possํvel amarrar mais nenhum servi็o a ele."
		lRet:= .F.      
		aServ[oListServ:nAt, 1] := 2
		oListServ:Refresh()
	EndIf
EndIf	
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMkServ  บAutor  ณ Tiago Bandeira     บ Data ณ 17/08/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por fazer a validacao na hora que o      บฑฑ
ฑฑบ          ณusuario tenta marcar ou desmarcar as caixas de selecao      บฑฑ
ฑฑบ          ณde servicos na tela de responsaveis financeiros.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACMkServ(oListServ, aServ)

Local i
Local lOutroAut := .F.		// variavel utilizada para indicar se existe outro servico automatico
Local lOutroMar	:= .F.		// Indica se existe outro servico automatico jแ marcado
Local lServCont	:= .F.		// Indica se existe jแ existe algum servico contratado

For i := 1 To Len(aServ)
	If !aServ[i,4] .And. i != oListServ:nAt	// verifica se existe outro servico automatico na lista								
		lOutroAut := .T.
		If aServ[i,1] == 1						// verifica se o servico automatico ja esta selecionado
			lOutroMar := .T.                
		ElseIf aServ[i,1] == 3					// verifica se o servico automatico ja esta contratado
			lServCont := .T.
		EndIf
	EndIf		
Next i

If aServ[oListServ:nAt,1] == 1  	// se o servi็o estiver marcado
	If aServ[oListServ:nAt,4]      	// verifica se o mesmo pode ser desmarcado (servico manual)
		aServ[oListServ:nAt,1] := 2
	Else                            // se o servico nao pode ser desmarcado (servico automatico)		
		If lOutroMar .Or. lServCont	// se existe outro servico automatico marcado
			aServ[oListServ:nAt,1] := 2
		ElseIf lOutroAut // se existe outro servico automatico mas nใo esta marcado
		    Aviso( STR0171,STR0298, {STR0141} ) //"Aten็ใo"###"Pelo menos um servico automแtico deve ser selecionado."
		Else
			Aviso( STR0171,STR0176, {STR0141} ) //"Aten็ใo"###"Este servi็o nใo pode ser desmarcado."
		EndIf
	Endif
ElseIf aServ[oListServ:nAt,1] == 3	// se o servico ja foi contratado nao permite desmarcar
		Aviso( STR0171,STR0177, {STR0141} ) //"Aten็ใo"###"Este servi็o ja foi contratado anteriormente. Para eliminแ-lo, mantenha-o selecionado e elimine as parcelas referente ao mesmo no detalhamento do plano de pagamento."
Else                         				// se o servico estiver desmarcado	
	If !aServ[oListServ:nAt,4]   			// se o servico for automatico
		If !lServCont						// se nใo existir nenhum servico contratado ja marcado 
			If lOutroMar					// se existir outro servico automatico marcado
				For i := 1 To Len(aServ)	// desmarca os outros servicos automaticos
					If !aServ[i,4] .And. i != oListServ:nAt .And. aServ[i,1] == 1	// verifica se existe outro servico automatico na lista								
						aServ[i,1] := 2					
					EndIf		
				Next i
			EndIf
			aServ[oListServ:nAt,1] := 1 
		Else
			Aviso( STR0171,STR0285, {STR0141} ) //"Aten็ใo"####"Este servi็o nใo pode ser selecionado, pois jแ existe outro servi็o contratado anteriormente."
		EndIf
	Else
		aServ[oListServ:nAt,1] := 1
	EndIf
Endif

oListServ:Refresh()
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACServPag บAutor  ณRafael Rodrigues    บ Data ณ 27/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se determinado servico ja foi pago por quais res-  บฑฑ
ฑฑบ          ณponsaveis                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACServPag( cNumRA, cCodCur, cPerLet, cHabili, cCodSer, cChave )
Local aRet		:= {}
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()

cQuery := "select distinct JIE_CLIENT, JIE_LOJA"
cQuery += "  from "+RetSQLName("JIE")+" JIE, "+RetSQLName("JIG")+" JIG"
cQuery += " where JIE_FILIAL = '"+xFilial("JIE")+"' and JIE.D_E_L_E_T_ = ' '"
cQuery += "   and JIG_FILIAL = '"+xFilial("JIG")+"' and JIG.D_E_L_E_T_ = ' '"
cQuery += "   and JIE_CODPLA = JIG_CODPLA"
cQuery += "   and JIE_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JIG_CODCUR = '"+cCodCur+"' "
cQuery += "   and JIG_PERLET = '"+cPerLet+"' "
cQuery += "   and JIG_HABILI = '"+cHabili+"' "
cQuery += "   and JIG_CODSER = '"+cCodSer+"' "
cQuery += "   and JIG_CHAVE  = '"+cChave+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
while (cAlias)->( !eof() )
	(cAlias)->( aAdd( aRet, { JIE_CLIENT, JIE_LOJA } ) )
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListRespChบAutor  ณ                    บ Data ณ   /   /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ListRespCh( oListResp, oListServ, aResp, aServ )
Local i, j
Local lOutroAut := .F.  // indica se existe outro servico automatico jแ selecionado
Local lServMarc := .F.  // indica se existe algum servico marcado na lista

for i := 1 to len( aServ )
 	if aScan( aResp[oListResp:nAt,6], {|x| x[1] == aServ[i,2] } ) > 0
 		aServ[i,1] := 3
 		lServMarc := .T.
	elseif !aServ[i,4]
		For j := 1 To Len(aServ) // verifica se existe outro servico automatico na lista que esteja selecionado
			If !aServ[j,4] .And. j != i .And. (aScan( aResp[oListResp:nAt,6], {|x| x[1] == aServ[j,2] } ) > 0 .Or. (ValType(aServ[j,1]) == "N" .And. (aServ[j,1] == 1 .Or. aServ[j,1] == 3)))
				lOutroAut := .T.
				Exit
			EndIf		
		Next j
		If !lOutroAut			// se nao houver nenhum outro servico automatico selecionado
			aServ[i,1] := 1
			lServMarc := .T.
		Else
			aServ[i,1] := 2
		EndIf
 	else
 		aServ[i,1] := 2
	endif
next i
/* Se nao existir nenhum servico marcado na lista, seleciona o primeiro */
If !lServMarc .And. Len(aServ) > 0
	aServ[1,1] := 1
EndIf
oListServ:Refresh()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetForPag บAutor  ณ                    บ Data ณ   /   /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetForPag( cCodSer, nPerCob, cCodCur, cPerLet, cHabili, cNumRA )
Local aRet 		:= {}
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()
Local cQuery	:= ""
Local nValor	:= 0
Local lEncontrou:= .F. 

//Se foi chamada pela rotina ACAA240 ou pela rotina ACAA060 e for visualizacao
If FunName() == "ACAA240" .or. (FunName() == "ACAA060" .and. lVisual )
	//bsca somente as formas de pagamento que ja existem para esse aluno
	cQuery	:= "SELECT DISTINCT JF6_CODFOR, JF6_DESFOR, JF6_VALTOT "
	cQuery	+= "  FROM "+RetSQLName("JIE")+" JIE, "+RetSQLName("JIg")+" JIG, "+RetSQLName("Jf6")+" JF6 "
	cQuery	+= " WHERE JIE_FILIAL = '"+xFilial("JIE")+"' "
	cQuery	+= "   AND JIG_FILIAL = '"+xFilial("JIG")+"' "
	cQuery	+= "   AND JF6_FILIAL = '"+xFilial("JF6")+"' "
	cQuery	+= "   AND JIE_NUMRA = '"+cNumRA+"' "
	cQuery	+= "   AND JIE.D_E_L_E_T_ = ' ' "
	cQuery	+= "   AND JIG.D_E_L_E_T_ = ' ' "
	cQuery	+= "   AND JF6.D_E_L_E_T_ = ' ' "
	cQuery	+= "   AND JIG_CODPLA = JIE_CODPLA "
	cQuery	+= "   AND JIG_CODCUR = '"+cCodCur+"' "
	cQuery	+= "   AND JIG_PERLET = '"+cPerLet+"' "
	cQuery	+= "   AND JIG_HABILI = '"+cHabili+"' "
	cQuery	+= "   AND JF6_CODSER = '"+cCodSer+"' "
	cQuery	+= "   AND JF6_CODFOR = JIG_CODFOR "
	cQuery	+= " ORDER BY JF6_CODFOR "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	/* Se nao existir forma de pagamento para esse aluno */
	If (cAlias)->(Eof())
		// Fecha a area do arquivo anterior 
		(cAlias)->( dbCloseArea() )
	else
		lEncontrou:= .T.  //encontrou forma de pagamento para esse aluno
	endif
endif

if !lEncontrou
	/* Verifica se existe alguma forma de pagamento especifica para o curso */
	If cCodSer $ "001|002|003"	//Se for curso ou disciplina ou dependencia
		cQuery := "select distinct JF6_CODFOR, JF6_DESFOR"
		cQuery += ", JIX_FORPAD, JIX_VALOR JF6_VALTOT"
		cQuery += "  from "+RetSQLName("JF6")+" JF6"
		cQuery += ", "+RetSQLName("JIX")+" JIX"
		cQuery += " where JF6_FILIAL = '"+xFilial("JF6")+"' and JF6.D_E_L_E_T_ = ' '"
		cQuery += "   and JIX_FILIAL = '"+xFilial("JIX")+"' and JIX.D_E_L_E_T_ = ' '"
		cQuery += "   and JIX_CODCUR = '"+cCodCur+"'"
		cQuery += "   and JIX_PERLET = '"+cPerLet+"'"
		cQuery += "   and JIX_HABILI = '"+cHabili+"'"
		cQuery += "   and JF6_CODFOR = JIX_CODFOR"
		cQuery += "   and JF6_CODSER = '"+cCodSer+"'"
		cQuery += "   and JF6_PERCOB = "+Alltrim(str(nPerCob))
		cQuery += "   and JF6_STATUS = '1'"
		cQuery += " order by JIX_FORPAD, JF6_CODFOR"
		
		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		/* Se nao existir forma de pagamento especifica para o curso */
		If (cAlias)->(Eof())
			// Fecha a area do arquivo anterior 
			(cAlias)->( dbCloseArea() )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDepois de um dbCloseArea ative outra area qualquerณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("JC7")
			
			cQuery := "select distinct JF6_CODFOR, JF6_DESFOR"
			cQuery += ", JF6_VALTOT"
			cQuery += "  from "+RetSQLName("JF6")+" JF6"
			cQuery += " where JF6_FILIAL = '"+xFilial("JF6")+"' and JF6.D_E_L_E_T_ = ' '"
			cQuery += "   and JF6_CODSER = '"+cCodSer+"'"
			cQuery += "   and JF6_PERCOB = "+Alltrim(str(nPerCob))
			cQuery += "   and JF6_STATUS = '1'"
		
			cQuery := ChangeQuery( cQuery )	
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. ) 		
		EndIf
	/* Se nao for curso ou disciplina ou dependencia */
	ElseIf !(cCodSer $ "001|002|003") .Or. (cAlias)->(Eof)
		cQuery := "select distinct JF6_CODFOR, JF6_DESFOR"
		cQuery += ", JF6_VALTOT"
		cQuery += "  from "+RetSQLName("JF6")+" JF6"
		cQuery += " where JF6_FILIAL = '"+xFilial("JF6")+"' and JF6.D_E_L_E_T_ = ' '"
		cQuery += "   and JF6_CODSER = '"+cCodSer+"'"
		cQuery += "   and JF6_PERCOB = "+Alltrim(str(nPerCob))
		cQuery += "   and JF6_STATUS = '1'"
		
		cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	EndIf
endif
	
while (cAlias)->( !eof() )
	If cCodSer == "002"  		// se o tipo de servi็o for Disciplinas
		cSitDis := "010" 		// procura pelas disciplinas que estejam com a situacao Matriculada (010)
		nValor := JF6_VALTOT * Len(ACQtdDisci(cCodCur, cPerLet, cSitDis))
	ElseIf cCodSer == "003"	// se o tipo de servi็o for Dependencia
		cSitDis := "002"		// procura pelas disciplinas que estejam com a situacao Dependencia (002)
		nValor := JF6_VALTOT * Len(ACQtdDisci(cCodCur, cPerLet, cSitDis))
	Else
	    nValor := JF6_VALTOT
	EndIf
	(cAlias)->( aAdd( aRet, JF6_CODFOR+" - ($ "+Alltrim(Transform(nValor,"@E 999,999,999.99"))+") - "+JF6_DESFOR ) )
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVldPlan บAutor  ณ                    บ Data ณ   /   /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบFernando Aณ06/08/07ณ8.11  ณAltera็ใo feita para verificar nos itens de บฑฑ
ฑฑบ          ณ        ณ      ณletados se jแ foi gerado titulo para aquele บฑฑ
ฑฑบ          ณ        ณ      ณitem e se desejแ realmente deleta-lo.       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACVldPlan( aGets )
Local oDlgConf,oGrp,oSay1
Local lRet	:= .T.
Local nOpcA	:= 0
Local i,j,nPos
Local aTit	:= {}
Local nPosData	:= aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_VENCTO"} )
Local nPosValor	:= aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_VALOR"} )
Local lMens 	:= .F. 		// Retorno da mensagem	
Local lPerg 	:= .T.     // Caso falso jแ recebeu a mensagem	
Local cPrefixo	:= Nil     // Prefixo do titulo

For i := 1 to len( aGets )
	For j := 1 to len( aGets[i]:aCols )
		If Empty(aGets[i]:aCols[j,6])  
			// Deleta linhas em branco
			If Empty( aGets[i]:aCols[j,2] )
				aGets[i]:aCols[j,Len(aGets[i]:aCols[j])] := .T.
			Endif
				
			// Desconsidera linhas deletadas
			If !aGets[i]:aCols[j,Len(aGets[i]:aCols[j])]   
				nPos := aScan( aTit, {|x| x[1] == aGets[i]:aCols[j,nPosData] } )
				If nPos == 0
					aAdd( aTit, { aGets[i]:aCols[j,nPosData], 0 } )
					nPos := Len(aTit)
				Endif
				aTit[nPos,2] += aGets[i]:aCols[j,nPosValor]
			Endif 
		ElseIf aGets[i]:aCols[j,10]
			If lPerg 
				lMens:=	MsgYesNo( STR0295 )  //Jแ hแ titulos gerados para esse cliente. Deseja realmente apagar os titulos gerados? 
				lPerg := .F.
			Endif
			If lMens
				
				// Deleta linhas em branco
				If Empty( aGets[i]:aCols[j,2] )
					aGets[i]:aCols[j,Len(aGets[i]:aCols[j])] := .T.
				Endif
					
				// Desconsidera linhas deletadas
				If !aGets[i]:aCols[j,Len(aGets[i]:aCols[j])]   
					nPos := aScan( aTit, {|x| x[1] == aGets[i]:aCols[j,nPosData] } )
					If nPos == 0
						aAdd( aTit, { aGets[i]:aCols[j,nPosData], 0 } )
						nPos := Len(aTit)
					Endif
					aTit[nPos,2] += aGets[i]:aCols[j,nPosValor]
				Endif
				  
				JIF->(DbSetOrder(2))
				If JIF->( DbSeek( xFilial( "JIF" )+ ALLTRIM(aGets[i]:acols[j,5]+ aGets[i]:acols[j,6] + aGets[i]:acols[j,7]) ))
//				   JIF->( DbSeek( xFilial( "JIF" )+ JIG->JIG_CODPLA + JIG->JIG_CODSER + JIG->JIG_CHAVE + aGets[i]:aCols[j,1] ))
					cPrefixo := JIF->JIF_PRFTIT
				Else
					cPrefixo := alltrim(aGets[i]:acols[j,5])
				Endif
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCaso for apagar os itens da forma de pagamento , apagar tamb้m os titulos jแ gerados.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

				SE1->(DbSetOrder(1))
				If SE1->( DbSeek( xFilial( "SE1" ) + ALLTRIM(cPrefixo)+ PADR(aGets[i]:acols[j,6],TamSX3( "E1_NUM" )[1]) + PADR(aGets[i]:acols[j,7],TamSX3( "E1_PARCELA" )[1])))
//				   SE1->( DbSeek( xFilial( "SE1" ) + PadR( JIG->JIG_CODCUR + JIG->JIG_PERLET, TamSX3( "E1_NRDOC" )[1])+ cPrefixo + JIE->JIE_CLIENT  ))
					If Empty(SE1->E1_BAIXA) .AND. AllTrim(SE1->E1_NRDOC) == JIG->JIG_CODCUR + JIG->JIG_PERLET
						Reclock("SE1",.F.)
						SE1->( dbDelete() ) 
						SE1->( MsUnlock() )
				    Else
				   		MsgAlert( STR0294 )	 //Jแ houve baixa para o titulo, ou nใo foi encontrado titulo para esse curso
				   		aGets[i]:aCols[j,10]:= .F.
				   	Endif 
				Endif
			else
		   		aGets[i]:aCols[j,10]:= .F.
			Endif
		Else
			// Deleta linhas em branco
			If Empty( aGets[i]:aCols[j,2] )
				aGets[i]:aCols[j,Len(aGets[i]:aCols[j])] := .T.
			Endif
				
			// Desconsidera linhas deletadas
			If !aGets[i]:aCols[j,Len(aGets[i]:aCols[j])]   
				nPos := aScan( aTit, {|x| x[1] == aGets[i]:aCols[j,nPosData] } )
				If nPos == 0
					aAdd( aTit, { aGets[i]:aCols[j,nPosData], 0 } )
					nPos := Len(aTit)
				endif
				aTit[nPos,2] += aGets[i]:aCols[j,nPosValor]
			Endif 
		Endif
	Next j
Next i

oDlgConf := MSDIALOG():Create()
oDlgConf:cName := "oDlgConf"
oDlgConf:cCaption := STR0178 //"Confirma็ใo do plano de pagamento"
oDlgConf:nLeft := 0
oDlgConf:nTop := 0
oDlgConf:nWidth := 450
oDlgConf:nHeight := 407
oDlgConf:lShowHint := .F.
oDlgConf:lCentered := .T.

oGrp := TGROUP():Create(oDlgConf)
oGrp:cCaption := STR0179 //"Parcelamento"
oGrp:nLeft := 4
oGrp:nTop := 4
oGrp:nWidth := 434
oGrp:nHeight := 340
oGrp:lShowHint := .F.
oGrp:lReadOnly := .F.
oGrp:Align := 0
oGrp:lVisibleControl := .T.

oSay1 := TSAY():Create(oDlgConf)
oSay1:cCaption := STR0180 //"Confira abaixo os valores a serem gerados para o plano de pagemento"
oSay1:nLeft := 10
oSay1:nTop := 20
oSay1:nWidth := 420
oSay1:nHeight := 17
oSay1:lShowHint := .F.
oSay1:lReadOnly := .F.
oSay1:Align := 0
oSay1:lVisibleControl := .T.
oSay1:lWordWrap := .F.
oSay1:lTransparent := .F.

oSay2 := TSAY():Create(oDlgConf)
oSay2:cName := "oSay2"
oSay2:cCaption := STR0181 //"ap๓s a confer๊ncia, confirme a tela para gravar ou cancele para voltar."
oSay2:nLeft := 10
oSay2:nTop := 37
oSay2:nWidth := 420
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oListTit := TWBrowse():New( 30, 05, 210, 135, {|| }, {STR0182, STR0183}, {}, oDlgConf,,,,,,,,,,,,,,.T.,,,,,) //"Data"###"Valor"
oListTit:SetArray( aTit )
If Type("oListTit") == 'U' .Or. Len(aTit) == 0 		// caso nao exista nenhuma linha (tudo deletado)
	oListTit:bLine := {|| {	"  /  /  ",;				// Data
							"0" } }						// Valor
Else
	oListTit:bLine := {|| {	aTit[oListTit:nAt, 1],;		// Data
							aTit[oListTit:nAt, 2] } }	// Valor
EndIf

oBtOk := SBUTTON():Create(oDlgConf)
oBtOk:cName := "oBtOk"
oBtOk:cCaption := STR0141 //"Ok"
oBtOk:nLeft := 320
oBtOk:nTop := 345
oBtOk:nWidth := 52
oBtOk:nHeight := 22
oBtOk:lShowHint := .F.
oBtOk:lReadOnly := .F.
oBtOk:Align := 0
oBtOk:lVisibleControl := .T.
oBtOk:nType := 1
oBtOk:bAction := {|| nOpcA := 1, oDlgConf:End() }
oBtCancel := SBUTTON():Create(oDlgConf)
oBtCancel:cName := "oBtCancel"
oBtCancel:cCaption := STR0170 //"Cancelar"
oBtCancel:nLeft := 380
oBtCancel:nTop := 345
oBtCancel:nWidth := 52
oBtCancel:nHeight := 22
oBtCancel:lShowHint := .F.
oBtCancel:lReadOnly := .F.
oBtCancel:Align := 0
oBtCancel:lVisibleControl := .T.
oBtCancel:nType := 2
oBtCancel:bAction := {|| oDlgConf:End() }

oDlgConf:Activate()

Return nOpcA == 1


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGrvPlan บAutor  ณ                    บ Data ณ   /   /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava um plano de pagamento.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACGrvPlan( aGets, aResp, cPlano, aServ, cNumRA, cCodCur, cPerLet, cHabili)
Local i,j,k,l,m,nInd
Local nPosPar	:= aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_PARCEL"} )
Local nPosVlr   := aScan( aHeadServ, {|x| Alltrim(x[2]) == "JIF_VALOR" } ) 
Local lNewServ	:= .F.
Local lAtu		:= .F.
Local aArea		:= GetArea()
Local aDisc		:= {}
Local cQuery	:= ""
Local cItem		:= "0"		// Item do plano de pagamento que sera gravado
Local cItemParc	:= "0"		// Item da parcela que sera gravado
Local cMaiorItem := "0"		// Maior item da Parcela
Local lDeletado	:= .F.
Local cFormaPg	:= ""               
Local lFind		:= .f.

Begin Transaction

JIE->( dbSetOrder(1) )
if JIE->( !dbSeek( xFilial("JIE")+cPlano ) )
	RecLock("JIE", .T.)
	JIE->JIE_FILIAL	:= xFilial("JIE")
	JIE->JIE_CODPLA	:= cPlano
	JIE->JIE_NUMRA	:= cNumRA
	JIE->JIE_CLIENT	:= aResp[3]
	JIE->JIE_LOJA	:= aResp[4]
else	
	RecLock("JIE", .F.)
	JIE->JIE_CLIENT	:= aResp[3]
	JIE->JIE_LOJA	:= aResp[4]
endif

JIE->( msUnlock() ) 


JIF->( dbSetOrder(1) )//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
JIG->( dbSetOrder(1) )
for i := 1 to len( aGets )
	cItemParc	:= "0"
	cMaiorItem	:= "0"
	
	// Verifica qual o maior item de parcela
    For nInd := 1 To Len(aItens[i])
	    If Val(aItens[i,nInd,1]) > Val(cMaiorItem)
	    	cMaiorItem := aItens[i,nInd,1]
	    EndIf 
    Next nInd
	for j := 1 to len( aGets[i]:aCols )
		for k := 1 to len( aServ[i,3] )
			lNewServ := .F.
			lAtu := .F.
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existe valores para os campos dos itens |
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If j > Len(aItens[i])
				cMaiorItem := Str(Val(cMaiorItem) + 1)
				cItemParc := AllTrim(Str(Val(cMaiorItem)))	
			Else			
				// Validacao do item da parcela
				If ValType(aItens[i,j,1]) == "N" .Or. (ValType(aItens[i,j,1]) <> "N" .And. Empty(aItens[i,j,1]))
					cMaiorItem := Str(Val(cMaiorItem) + 1)
					cItemParc := AllTrim(Str(Val(cMaiorItem)))
				Else
					cItemParc := AllTrim(aItens[i,j,1])
				EndIf				
					
				// Validacao do item do plano de pagamento
				If ValType(aItens[i,j,2]) == "C"				// verifica se a variavel nao e nula 
					If Empty(aItens[i,j,2]) 					// caso Esteja em branco
						If j = 1								// e seja a primeira parcela 
							cItem := Str(Val(cItem) + 1)		// incrementa o contador de item
						EndIf
					ElseIf Val(aItens[i,j,2]) > Val(cItem)
						cItem := AllTrim(aItens[i,j,2])		// senao fica com o item que for maior
					EndIf				
				Else
					If j == 1 									// Caso seja nulo, e seja a primeira parcela
						cItem := Str(Val(cItem) + 1)			// incrementa o contador de item
					EndIf
				EndIf				
			EndIf				
			
			//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
			if JIF->( dbSeek( xFilial("JIF")+cPlano+aServ[i,1]+PadR(aServ[i,3,k],TamSX3("JIF_CHAVE")[1])+aGets[i]:aCols[j,nPosPar]+StrZero(Val(cItemParc),TamSX3("JIF_ITEMPA")[1])))
				lNewServ := .f.
				//verifica se parcela foi gerado boleto e se foi pago
				SE1->(DbSetOrder(1)) //E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
				If SE1->(DBSeek(xFilial("SE1") + JIF->JIF_PRFTIT + JIF->JIF_NUMTIT))	
					If SE1->E1_SALDO == 0
						lAtu := .f.
					EndIf                                                                                   
				Else
					RecLock( "JIF", .F. )
					lAtu := .T.
				EndIf	
			elseif !aGets[i]:aCols[j,len(aHeadServ)+1]
				lNewServ := .T.
				
				lAtu	:= .T.
				
				RecLock( "JIF", .T. )
				JIF->JIF_FILIAL	:= xFilial("JIF")
				JIF->JIF_CODPLA	:= cPlano
				JIF->JIF_CODSER	:= aServ[i,1]
				JIF->JIF_CHAVE	:= PadR(aServ[i,3,k],TamSX3("JIF_CHAVE")[1])
				JIF->JIF_PARCEL	:= aGets[i]:aCols[j,nPosPar]
				JIF->JIF_ITEMPA	:= StrZero(Val(cItemParc),TamSX3("JIF_ITEMPA")[1])
				JIF->JIF_ITEM	:= StrZero(Val(cItem),TamSX3("JIF_ITEM")[1])
			endif
			
			if lAtu
				// Se estiver deletado...
				if aGets[i]:aCols[j,len(aHeadServ)+1]
					JIF->( dbDelete() )
					lDeletado := .T.
				else    	
					If aGets[i]:aCols[j,nPosVlr] == 0
						JIF->( dbDelete() )
						lDeletado := .T.
					Else
						for m := 1 to len( aHeadServ )
							if JIF->( FieldPos( aHeadServ[m,2] ) ) > 0
								JIF->( FieldPut( FieldPos( aHeadServ[m,2] ), aGets[i]:aCols[j,m] ) )
							endif
						next m
					EndIf
				endif
				JIF->( msUnlock() )
			endif
			
			//Se for a ultima parcela do acols, verifica se existem parcelas sobrando na tabela JIF.
			//Isso pode ocorrer qdo. a forma de pagto. anterior tiver mais parcelas que a nova forma selecionada.
			if j == len( aGets[i]:aCols )
				//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
				JIF->( dbSkip() )
				while JIF->( !EoF() .and. xFilial("JIF")+cPlano+aServ[i,1]+PadR(aServ[i,3,k],TamSX3("JIF_CHAVE")[1]) == JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE )

					//JF7->(DBSetOrder(1)) //	JF7_FILIAL, JF7_CODFOR, JF7_PARCEL, JF7_ITEMPA, R_E_C_N_O_, D_E_L_E_T_
					//If JF7->(!DBSeek(xFilial("JF7") + cFormaPg + JIF->JIF_PARCEL + JIF->JIF_ITEMPA ))  

					if Empty(JIF->JIF_NUMTIT)
						RecLock( "JIF", .F. )
						JIF->( dbDelete() ) 
						JIF->( msUnlock() )
					endif
					JIF->( dbSkip() )
				end
				
			endif
			
			JIG->( dbSetOrder(2) )
			cFormaPg := Left( &("cCodFor"+Alltrim(Str(i))), 6 ) 
			lFind	:= JIG->( dbSeek( xFilial("JIG")+cPlano+cCodCur+cPerLet+cHabili+aServ[i,1] ) ) 		
			if lNewServ .and. !lFind
				If !aServ[i,1] $ "002|003" // caso o tipo de servico nao seja Disciplina nem Dependencia                                                                  
					RecLock("JIG", .T.)
					JIG->JIG_FILIAL	:= xFilial("JIG")
					JIG->JIG_ITEM	:= StrZero(Val(cItem),TamSX3("JIG_ITEM")[1])
					JIG->JIG_CODPLA	:= cPlano
					JIG->JIG_CODCUR	:= cCodCur
					JIG->JIG_PERLET	:= cPerLet
					JIG->JIG_HABILI	:= cHabili
					JIG->JIG_CODSER	:= aServ[i,1]
					JIG->JIG_CHAVE	:= PadR(aServ[i,3,k],TamSX3("JIF_CHAVE")[1])
					JIG->JIG_CODFOR	:= cFormaPg
					JIG->( msUnlock() )
				endif
			ElseIf lFind          
				If Alltrim(JIG->JIG_CODFOR) <> cFormaPg
					RecLock("JIG", .F.)				
					JIG->JIG_CODFOR	:= cFormaPg
					JIG->( msUnlock() )
				EndIf	
			endif
			
		next k
	next j
	If aServ[i,1] $ "002|003" // caso o tipo de servico seja disciplina ou dependencia, salva todas as disciplinas no JIG
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDefine qual a situacao de disciplina que sera pesquisada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If aServ[i,1] == "002"  	// se o tipo de servi็o for Disciplinas
			cSitDis := "010" 		// procura pelas disciplinas que estejam com a situacao Matriculada (010)
		Else						// se o tipo de servi็o for Dependencia
			cSitDis := "002"		// procura pelas disciplinas que estejam com a situacao Dependencia (002)
		EndIf
		
		aDisc = ACQtdDisci(cCodCur, cPerLet, cSitDis)
		
		For l = 1 To Len (aDisc)
			If lNewServ .and. JIG->( !dbSeek( xFilial("JIG")+cPlano+cItem+cCodCur+cPerLet+cHabili+aServ[i,1]+aDisc[l]) )
				RecLock("JIG", .T.)		
				
				JIG->JIG_FILIAL	:= xFilial("JIG")
				JIG->JIG_ITEM	:= StrZero(Val(cItem),TamSX3("JIF_ITEM")[1])
				JIG->JIG_CODPLA	:= cPlano
				JIG->JIG_CODCUR	:= cCodCur
				JIG->JIG_PERLET	:= cPerLet
				JIG->JIG_HABILI	:= cHabili
				JIG->JIG_CODSER	:= aServ[i,1]
				JIG->JIG_CHAVE	:= aDisc[l]
				JIG->JIG_CODFOR	:= Left( &("cCodFor"+Alltrim(Str(i))), 6 )
				
				JIG->( msUnlock() )
			EndIf
		Next l
	EndIf
next i

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSo faz a verificacao para exclusao dos dados das tabelas JIG e JIG se for excluido algum item da JIFณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lDeletado
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณElimina os servicos que nao tiverem nenhum dado na JIFณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JIF->( dbSetOrder(3)) //JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_ITEM
	JIG->( dbSetOrder(2))
 	If JIG->( dbSeek( xFilial("JIG")+cPlano+cCodCur+cPerLet+cHabili ) )
			while JIG->( !EoF() .and. xFilial("JIG")+cPlano+cCodCur+cPerLet+cHabili== JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI )
				if	JIF->( !dbSeek( xFilial("JIF")+JIG->( JIG_CODPLA+JIG_CODSER+JIG_ITEM ) ) )
					RecLock("JIG", .F.)
					JIG->( dbDelete() )
					JIG->( msUnlock() )
				endif
				JIG->( dbSkip() )
			end
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณElimina o Plano de Pagamento que nao tiver nenhum dado nas tabela JIG e na JIF ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JIG->( dbSetOrder(2) ) //Ordem: JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
	if !JIG->( dbSeek( xFilial("JIG")+cPlano ) ) .and. !JIF->( dbSeek( xFilial("JIF")+cPlano ) )
		RecLock("JIE", .F.)
		JIE->( dbDelete() )
		JIE->( msUnlock() )
	endif
endif                               

End Transaction

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTransfT บAutor  ณDenis D. Almeida    บ Data ณ  07/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Transferencias Conforme passagem de parโmetros       บฑฑ
ฑฑบ          ณTransferencia de Turma                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTransfT(cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma,lVisualiza)

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nReq      := 0
Local lRetReq
Local lCampMovi := GetNewPar("MV_ACMTMA",.T.)  // Turma
Local lWhen     := .T.

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lVisualiza  := .F.

if lVisualiza
	lWhen := .F.
endif

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0089,{STR0141})
	endif
else
	nReq := JBE->( Recno() )
	// Montagem dinโmica da MsDialog
	if !IsBlind() .and. lConfirma
		aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO") 			, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")			, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", lWhen, "", "J58" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")		, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBH_NUM"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", lWhen, "", "J61" ,"","","",""} )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณParametro responsavel por disponibilidade de Campos relativos a inclusao ณ
		//ณde Transferencias Manuais                                                ณ
		//ณ.T. -> Campos ficam disponํveis para transfer๊ncia manual                ณ
		//ณ.F. -> Oculta os Campos                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lCampMovi
			aAdd( aCampos, { STR0130	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "", lWhen, "", "J62" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0131	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0132	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0133	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TPTRAN"	, "X3_TITULO")   , "C", TamSX3("JBE_TPTRAN")[1]	, 0	, PesqPict("JBE","JBE_TPTRAN")	, "", .T., "", lWhen, "", "FL" ,"","","",""} )
		endif
		
		if !lCampMovi
			if JCS->( FieldPos("JCS_CODIGO") ) > 0
				aAdd( aCampos, { Posicione("SX3",2,"JCS_CODIGO"	, "X3_TITULO")   , "C", TamSX3("JCS_CODIGO")[1]	, 0	, PesqPict("JCS","JCS_CODIGO")	, "", .T., "", lWhen, "", "J70" ,"","","",""} )
			endif        
		endif
		aAdd( aCampos, { STR0134, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","",""} )
		
		lGrava  := ACMovWnd( STR0093, aCampos, "301")
		lRetReq := ACVerifReq(MV_PAR10, "301")
		
	endif
	
	if lRetReq
		
		if lGrava
			// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_  REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			cQuery += " group by JC7_DISCIP, R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "008", "9" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ณMV_PAR10 - Numero do Requerimento															ณ
			//ณMV_PAR11 - Curso Destino																		ณ
			//ณMV_PAR13 - Perํodo de Destino																ณ
			//ณMV_PAR16 - Turma de Destino																	ณ
			//ณMV_PAR15 - Habilita็ใo de Destino															ณ
			//ณMV_PAR17 - Observa็๕es																		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณnRecJBE   -> Recno da JBE             ณ
			//ณcTipoOper -> Tipo de Opera็ใo         ณ
			//ณcBEAtivo   -> Ativo na JBE            ณ
			//ณcBESituac -> Situa็ใo na JBE          ณ
			//ณcBETipo    -> Tipo na JBE             ณ
			//ณaRecJC7   -> Recno da JC7             ณ
			//ณcNumReq  -> Numero do Requerimento    ณ
			//ณcCurDes    -> Curso Vigente de Destinoณ
			//ณcPerDes    -> Perlet de Destino       ณ
			//ณcHabDes  -> Habilita็ใo               ณ
			//ณcTurDes   -> Turma Destino            ณ
			//ณcObs         -> Observa็๕es           ณ
			//ณcTpTran                               ณ
			//ณcTransf                               ณ
			//ณcAnalise                              ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if lCampMovi
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "301", "3",,, aRecJC7, MV_PAR10,MV_PAR11,MV_PAR13,MV_PAR15,MV_PAR17, MV_PAR19, MV_PAR18 } )
					else
						ASetTransf( nReq, "301", "3",,, aRecJC7, MV_PAR10,MV_PAR11,MV_PAR13,MV_PAR15,MV_PAR17, MV_PAR19, MV_PAR18)
					endif
				else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณEfetua valida็๕es conforme parโmetros passados - Se for selecionada a Anแlise de Gradeณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					//C๓digo da Anแlise de Grade Curricular
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "301", "3",,, aRecJC7,,,,,,,,,MV_PAR11 } )
					else
						ASetTransf( nReq,"301","3",,,aRecJC7,MV_PAR10,,,,,,,,MV_PAR11)
					endif
					
				endif
				//******************************************************************************************************************
				// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
				// Relativos ao Estorno da Opera็ใo
				//******************************************************************************************************************
				If ExistBlock( "AcEstFina" )
					ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
				Else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณFun็ใo Padrใo do Sistemaณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
						AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
					Endif
				endif
			endif
		endif
		
	else
		lRet := .F.
	endif
	
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACReabertMบAutor  ณDenis D. Almeida    บ Data ณ  21/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Reabertura Conforme passagem de parโmetros       	  บฑฑ
ฑฑบ          ณReabertura de Matricula                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACReabertM(cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma, lVisualiza)

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nReq      := 0
Local lRetReq
Local lSeek
Local lWhen     := .T.

Private aRecnoC     := {}

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica quais sใo as ultimas matriculas do Aluno
if !ACEndJBE( cNumRA )
	lRet := .F.
else
	nPosRec := Ascan(aRecnoC, { |x| x[2] == Substr(cCombC,1,Tamsx3("JBE_CODCUR")[1]) })
	nReq := aRecnoC[nPosRec,1] //Recno do Arquivo
	JBE->( dbGoTo(nReq) )
	
	// Montagem dinโmica da MsDialog
	if !IsBlind() .and. lConfirma
		aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO") 	, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")	, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", lWhen, "", "J58" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBH_NUM"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", lWhen, "", "J61" ,"","","",""} )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEm caso afirmativo Gera a Anแlise de Grade relativa ao retorno do Alunoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณHeader da Anแlise de Grade Curricularณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JCS->( dbSetOrder(6) )
		JCS->( dbSeek( xFilial("JCS")+JBE->JBE_NUMRA ) )
		//Geran็ใo da Anแlise de Grade Curricular
		if lWhen			
			ACCadAnGr(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA)
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existe o Campo relativo a Anแlise de Grade Curricularณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if JCS->( FieldPos("JCS_CODIGO") ) > 0
			aAdd( aCampos, { Posicione("SX3",2,"JCS_CODIGO"	, "X3_TITULO")   , "C", TamSX3("JCS_CODIGO")[1]	, 0	, PesqPict("JCS","JCS_CODIGO")	, "", .T., "'"+JCS->JCS_CODIGO+"'", lWhen, "", "J70" ,"","","",""} )
		endif
		aAdd( aCampos, { STR0134, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","",""} )
		
		lGrava  := ACMovWnd( STR0220, aCampos, "305") //"Reabertura de Matrํcula"
		lRetReq := ACVerifReq(MV_PAR10, "305")
		
	endif
	
	if lRetReq
		
		if lGrava
			// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
			cQuery := "Select JC7_DISCIP,JC7_SITDIS SITDIS,JC7_SITUAC SITUAC,R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			cQuery += " group by JC7_DISCIP,JC7_SITDIS,JC7_SITUAC,R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, (cArqTrb)->SITDIS, (cArqTrb)->SITUAC } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ณMV_PAR10 - Numero do Requerimento															ณ
			//ณMV_PAR11 - Curso Destino																		ณ
			//ณMV_PAR13 - Perํodo de Destino																ณ
			//ณMV_PAR16 - Turma de Destino																	ณ
			//ณMV_PAR15 - Habilita็ใo de Destino															ณ
			//ณMV_PAR17 - Observa็๕es																		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณEfetua valida็๕es conforme parโmetros passados - Se for selecionada a Anแlise de Gradeณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//C๓digo da Anแlise de Grade Curricular
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if ExistBlock("ACTranMov")
					ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "305", "1",,, aRecJC7,,,,,,,,,MV_PAR11 } )
				else
					ASetTransf( nReq, "305", "1",,, aRecJC7,MV_PAR10,,,,,,,,MV_PAR11)
				endif
				//******************************************************************************************************************
				// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
				// Relativos ao Estorno da Opera็ใo
				//******************************************************************************************************************
				If ExistBlock( "AcEstFina" )
					ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
				endif
			endif
		endif
		
	else
		lRet := .F.
	endif
	
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTranTur บAutor  ณDenis D. Almeida    บ Data ณ  07/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Transferencias Conforme passagem de parโmetros       บฑฑ
ฑฑบ          ณTransferencia de Turno                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTranTur(cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma,lVisualiza)

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nReq      := 0
Local lRetReq   := .T.
Local lCampMovi := GetNewPar("MV_ACMTUR",.T.)  // Turno
Local lWhen     := .T.

Private MV_PAR30 := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO") //Posiciona no Curso Padrใo do Aluno

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0089,{STR0141})
	endif
else
	nReq := JBE->( Recno() )
	// Montagem dinโmica da MsDialog
	if !IsBlind() .and. lConfirma
		aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO")			, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")			, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", lWhen, "", "J58" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JDK_HABILI"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")		, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_UNIDAD"	, "X3_TITULO")		, "C", TamSX3("JAH_UNIDAD")[1]	, 0	, PesqPict("JAH","JAH_UNIDAD")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_UNIDAD")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JA3_DESLOC"	, "X3_TITULO")	, "C", TamSX3("JA3_DESLOC")[1]	, 0	, PesqPict("JA3","JA3_DESLOC")	, "", .F., "'"+Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD, "JA3_DESLOC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_TURNO"	, "X3_TITULO")	    , "C", TamSX3("JAH_TURNO")[1]	, 0	, PesqPict("JAH","JAH_TURNO")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_TURNO")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { STR0135	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Tabela("F5",JAH->JAH_TURNO,.F.)+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { STR0136	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR14,1)", .F., "", lWhen, "", "J61" ,"","","",""} )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณParametro responsavel por disponibilidade de Campos relativos a inclusao ณ
		//ณde Transferencias Manuais                                                ณ
		//ณ.T. -> Campos ficam disponํveis para transfer๊ncia manual                ณ
		//ณ.F. -> Oculta os Campos                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lCampMovi
			aAdd( aCampos, { STR0130	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "ACFilUnid(MV_PAR01,MV_PAR03,MV_PAR05,MV_PAR09,1)", .F., "", lWhen, "", "J781" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0133 	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0137	, "C", TamSX3("JAH_TURNO")[1]	, 0	, PesqPict("JAH","JAH_TURNO")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0135	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0131	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0132	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TPTRAN"	, "X3_TITULO")   , "C", TamSX3("JBE_TPTRAN")[1]	, 0	, ""	, "", .T., "", lWhen, "", "FL" ,"","","",""} )
		endif
		
		if !lCampMovi
			if JCS->( FieldPos("JCS_CODIGO") ) > 0
				aAdd( aCampos, { Posicione("SX3",2,"JCS_CODIGO"	, "X3_TITULO")   , "C", TamSX3("JCS_CODIGO")[1]	, 0	, PesqPict("JCS","JCS_CODIGO")	, "", .T., "", lWhen, "", "J70" ,"","","",""} )
			endif
		endif
		aAdd( aCampos, { STR0134	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","",""} )
		
		lGrava  := ACMovWnd( STR0094, aCampos, "302")
		lRetReq := ACVerifReq(MV_PAR14, "302")
		
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPegando Matricula Ativa do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq )
	nReq := JBE->( Recno() )
	
	if lRetReq
		
		if lGrava
			// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			cQuery += " group by JC7_DISCIP, R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "008", "9" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ณMV_PAR14 - Numero do Requerimento															ณ
			//ณMV_PAR15 - Curso Destino																		ณ
			//ณMV_PAR20 - Perํodo de Destino																ณ
			//ณMV_PAR17 - Turma de Destino																	ณ
			//ณMV_PAR22 - Habilita็ใo de Destino															ณ
			//ณMV_PAR25 - Observa็๕es																		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if lCampMovi
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณnRecJBE   -> Recno da JBE             ณ
					//ณcTipoOper -> Tipo de Opera็ใo         ณ
					//ณcBEAtivo   -> Ativo na JBE            ณ
					//ณcBESituac -> Situa็ใo na JBE          ณ
					//ณcBETipo    -> Tipo na JBE             ณ
					//ณaRecJC7   -> Recno da JC7             ณ
					//ณcNumReq  -> Numero do Requerimento    ณ
					//ณcCurDes    -> Curso Vigente de Destinoณ
					//ณcPerDes    -> Perlet de Destino       ณ
					//ณcHabDes  -> Habilita็ใo               ณ
					//ณcTurDes   -> Turma Destino            ณ
					//ณcObs         -> Observa็๕es           ณ
					//ณcTpTran                               ณ
					//ณcTransf                               ณ
					//ณcAnalise                              ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "302", "3",,, aRecJC7, MV_PAR14, MV_PAR15, MV_PAR20, MV_PAR22, MV_PAR17, MV_PAR25, MV_PAR24 } )
					else
						ASetTransf( nReq, "302", "3",,, aRecJC7, MV_PAR14, MV_PAR15, MV_PAR20, MV_PAR22, MV_PAR17, MV_PAR25, MV_PAR24 )
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณEfetua valida็๕es conforme parโmetros passados - Se for selecionada a Anแlise de Gradeณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq,"302","3",,,aRecJC7,,,,,,,,,MV_PAR15 } )
					else
						ASetTransf( nReq,"302","3",,,aRecJC7,MV_PAR14,,,,,,,,MV_PAR15)
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
				
			endif
		endif
	else
		lRet := .F.
	endif
	
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTransUn บAutor  ณDenis D. Almeida    บ Data ณ  07/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Transferencias Conforme passagem de parโmetros       บฑฑ
ฑฑบ          ณTransferencia de Unidade                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTransUn(cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma,lVisualiza)

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nReq      := 0
Local lRetReq   := .T.
Local lCampMovi := GetNewPar("MV_ACMUNI",.T.)    // Unidade
Local lWhen     := .T.

Private MV_PAR31 := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO") //Posiciona no Curso Padrใo do Aluno

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lVisualiza  := .F.

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0089,{STR0141})
	endif
else
	nReq := JBE->( Recno() )
	// Montagem dinโmica da MsDialog
	if !IsBlind() .and. lConfirma
		aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO") 			, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")			, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", lWhen, "", "J58" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")		, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_UNIDAD"	, "X3_TITULO")		, "C", TamSX3("JAH_UNIDAD")[1]	, 0	, PesqPict("JAH","JAH_UNIDAD")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_UNIDAD")+"'", .F., "", "","","","","" } )
		aAdd( aCampos, { Posicione("SX3",2,"JA3_DESLOC"	, "X3_TITULO")	, "C", TamSX3("JA3_DESLOC")[1]	, 0	, PesqPict("JA3","JA3_DESLOC")	, "", .F., "'"+Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD, "JA3_DESLOC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBH_NUM"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR12,1)", .F., "", lWhen, "", "J61" ,"","","",""} )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณParametro responsavel por disponibilidade de Campos relativos a inclusao ณ
		//ณde Transferencias Manuais                                                ณ
		//ณ.T. -> Campos ficam disponํveis para transfer๊ncia manual                ณ
		//ณ.F. -> Oculta os Campos                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lCampMovi
			aAdd( aCampos, { Posicione("SX3",2,"JAH_UNIDAD"	, "X3_TITULO")		, "C", TamSX3("JAH_UNIDAD")[1]	, 0	, PesqPict("JAH","JAH_UNIDAD")	, 'ACFilUnid(MV_PAR01,MV_PAR03,MV_PAR05,MV_PAR09,1)', .F., "", lWhen, "", "J771" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JA3_DESLOC"	, "X3_TITULO")	, "C", TamSX3("JA3_DESLOC")[1]	, 0	, PesqPict("JA3","JA3_DESLOC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0130	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0133	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0131	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0132	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TPTRAN"	, "X3_TITULO")   , "C", TamSX3("JBE_TPTRAN")[1]	, 0	, PesqPict("JBE","JBE_TPTRAN")	, "", .T., "", lWhen, "", "FL" ,"","","",""} )
		endif
		
		if !lCampMovi
			if JCS->( FieldPos("JCS_CODIGO") ) > 0
				aAdd( aCampos, { Posicione("SX3",2,"JCS_CODIGO"	, "X3_TITULO")   , "C", TamSX3("JCS_CODIGO")[1]	, 0	, PesqPict("JCS","JCS_CODIGO")	, "", .T., "", lWhen, "", "J70" ,"","","",""} )
			endif 
		endif
		aAdd( aCampos, { STR0134	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","",""} )
		
		lGrava := ACMovWnd( STR0095, aCampos, "303")
		lRetReq := ACVerifReq(MV_PAR12, "303")
		
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPegando Matricula Ativa do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq )
	nReq := JBE->( Recno() )
	
	if lRetReq
		
		if lGrava
			// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			cQuery += " group by JC7_DISCIP,R_E_C_N_O_ "
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "008", "9" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ณMV_PAR12 - Numero do Requerimento															ณ
			//ณMV_PAR15 - Curso Destino																		ณ
			//ณMV_PAR18 - Perํodo de Destino																ณ
			//ณMV_PAR17 - Turma de Destino																	ณ
			//ณMV_PAR20 - Habilita็ใo de Destino															ณ
			//ณMV_PAR23 - Observa็๕es																		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if lCampMovi
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณnRecJBE   -> Recno da JBE             ณ
					//ณcTipoOper -> Tipo de Opera็ใo         ณ
					//ณcBEAtivo   -> Ativo na JBE            ณ
					//ณcBESituac -> Situa็ใo na JBE          ณ
					//ณcBETipo    -> Tipo na JBE             ณ
					//ณaRecJC7   -> Recno da JC7             ณ
					//ณcNumReq  -> Numero do Requerimento    ณ
					//ณcCurDes    -> Curso Vigente de Destinoณ
					//ณcPerDes    -> Perlet de Destino       ณ
					//ณcHabDes  -> Habilita็ใo               ณ
					//ณcTurDes   -> Turma Destino            ณ
					//ณcObs         -> Observa็๕es           ณ
					//ณcTpTran                               ณ
					//ณcTransf                               ณ
					//ณcAnalise                              ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "303", "3",,, aRecJC7, MV_PAR12, MV_PAR15, MV_PAR18, MV_PAR20, MV_PAR17, MV_PAR23, MV_PAR22 } )
					else
						ASetTransf( nReq, "303", "3",,, aRecJC7, MV_PAR12, MV_PAR15, MV_PAR18, MV_PAR20, MV_PAR17, MV_PAR23, MV_PAR22 )
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณEfetua valida็๕es conforme parโmetros passados - Se for selecionada a Anแlise de Gradeณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq,"303","3",,,aRecJC7,,,,,,,,,MV_PAR13 } )
					else
						ASetTransf( nReq,"303","3",,,aRecJC7,MV_PAR12,,,,,,,,MV_PAR13)
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
				
			endif
		endif
	else
		lRet := .F.
	endif
	
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTransCurบAutor  ณDenis D. Almeida    บ Data ณ  07/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Transferencias Conforme passagem de parโmetros       บฑฑ
ฑฑบ          ณTransferencia de Curso - Calouros e Veteranos               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTransCur(cNumRA, cCodCur, cPerLet, cHabili, cTurma, cSeq, cNumReq, cObs, lConfirma,lVisualiza)

Local lRet		:= .T.
Local aCampos	:= {}
Local aRecJC7	:= {}
Local lGrava	:= .T.
Local cArqTrb	:= CriaTrab(,.F.)
Local nReq      := 0
Local lRetReq   := .T.
Local lCampMovi := GetNewPar("MV_ACMOV",.F.)
Local lWhen     := .T.

Default cSeq		:= ""
Default cNumReq		:= ""
Default cObs		:= ""
Default lConfirma	:= .T.
Default lVisualiza  := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTransfer๊ncia de Curso de Calourosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cPerLet == "01"
	lCampMovi := .T.
endif

dbSelectArea("JHT")

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

if lVisualiza
	lWhen := .F.
endif

// Verifica se a matricula esta ativa.
if !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq ) .and. !ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"2"}, {"1"}, cSeq )
	lRet := .F.
	if !IsBlind()
		Aviso(STR0008,STR0089,{STR0141})
	endif
else
	nReq := JBE->( Recno() )
	// Montagem dinโmica da MsDialog
	if !IsBlind() .and. lConfirma
		aAdd( aCampos, { Posicione("SX3",2,"JBE_NUMRA"	, "X3_TITULO") 			, "C", TamSX3("JBE_NUMRA")[1]	, 0 , PesqPict("JBE","JBE_NUMRA")	, "", .F., "'"+JBE->JBE_NUMRA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JA2_NOME"	, "X3_TITULO")			, "C", 30						, 0	, PesqPict("JA2","JA2_NOME")	, "", .F., "'"+Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_CODCUR"	, "X3_TITULO")	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "'"+JBE->JBE_CODCUR+"'", .F., "", "J58" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "'"+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_PERLET"	, "X3_TITULO")	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "'"+JBE->JBE_PERLET+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "'"+Posicione("JAR",1,xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI), "JAR_DPERLE")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_HABILI"	, "X3_TITULO")	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "'"+JBE->JBE_HABILI+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "'"+Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI, "JDK_DESC")+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBE_TURMA"	, "X3_TITULO")		, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "'"+JBE->JBE_TURMA+"'", .F., "", "" ,"","","",""} )
		aAdd( aCampos, { Posicione("SX3",2,"JBH_NUM"	, "X3_TITULO")	, "C", TamSX3("JBH_NUM")[1]		, 0	, PesqPict("JBH","JBH_NUM")		, "Vazio() .or. ExistCpo('JBH',MV_PAR10,1)", .F., "", lWhen, "", "J61" ,"","","",""} )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณParametro responsavel por disponibilidade de Campos relativos a inclusao ณ
		//ณde Transferencias Manuais                                                ณ
		//ณ.T. -> Campos ficam disponํveis para transfer๊ncia manual                ณ
		//ณ.F. -> Oculta os Campos                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lCampMovi
			aAdd( aCampos, { STR0130	, "C", TamSX3("JBE_CODCUR")[1]	, 0	, PesqPict("JBE","JBE_CODCUR")	, "", .F., "", lWhen, "", "J63" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAH_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAH","JAH_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0133	, "C", TamSX3("JBE_TURMA")[1]	, 0	, PesqPict("JBE","JBE_TURMA")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0131	, "C", TamSX3("JBE_PERLET")[1]	, 0	, PesqPict("JBE","JBE_PERLET")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JAR_DPERLE"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JAR","JAR_DPERLE")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { STR0132	, "C", TamSX3("JBE_HABILI")[1]	, 0	, PesqPict("JBE","JBE_HABILI")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JDK_DESC"	, "X3_TITULO")	, "C", 30 						, 0	, PesqPict("JDK","JDK_DESC")	, "", .F., "", .F., "", "" ,"","","",""} )
			aAdd( aCampos, { Posicione("SX3",2,"JBE_TPTRAN"	, "X3_TITULO")   , "C", TamSX3("JBE_TPTRAN")[1]	, 0	, PesqPict("JBE","JBE_TPTRAN")	, "", .T., "", lWhen, "", "FL" ,"","","",""} )
			aAdd( aCampos, { STR0138, "C", 1 						, 0	, PesqPict("JAH","JAH_STATUS")	, 'Pertence("12")', .F., "", lWhen, "", "","","","",iif(!cPerLet=="01","1=Veterano;2=Calouro","2=Calouro") } )
		endif
		
		if !lCampMovi
			if JCS->( FieldPos("JCS_CODIGO") ) > 0
				aAdd( aCampos, { Posicione("SX3",2,"JCS_CODIGO"	, "X3_TITULO")   , "C", TamSX3("JCS_CODIGO")[1]	, 0	, PesqPict("JCS","JCS_CODIGO")	, "", .T., "", lWhen, "", "J70" ,"","","",""} )
			endif
		endif
		aAdd( aCampos, { STR0134	, "M", 80						, 0	, 								, "", .F., "", lWhen, "", "" ,"","","",""} )
		
		lGrava := ACMovWnd( STR0096, aCampos, "304")
		lRetReq := ACVerifReq(MV_PAR10, "304", MV_PAR19,MV_PAR11)
		
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPegando Matricula Ativa do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACGetJBE( cNumRA, cCodCur, cPerLet, cHabili, cTurma, {"1"}, {"2"}, cSeq )
	nReq := JBE->( Recno() )
	
	if lRetReq
		
		if lGrava
			// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
			cQuery := "Select JC7_DISCIP, R_E_C_N_O_ REC "
			cQuery += "  from "+RetSQLName("JC7")
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
			cQuery += "   and JC7_NUMRA  = '"+JBE->JBE_NUMRA+"' "
			cQuery += "   and JC7_CODCUR = '"+JBE->JBE_CODCUR+"' "
			cQuery += "   and JC7_PERLET = '"+JBE->JBE_PERLET+"' "
			cQuery += "   and JC7_HABILI = '"+JBE->JBE_HABILI+"' "
			cQuery += "   and JC7_TURMA  = '"+JBE->JBE_TURMA +"' "
			cQuery += " group by JC7_DISCIP,R_E_C_N_O_"
			
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			while (cArqTrb)->( !eof() )
				if !Empty( (cArqTrb)->JC7_DISCIP )
					aAdd( aRecJC7, { (cArqTrb)->REC, "008", "9" } )
				endif
				(cArqTrb)->( dbSkip() )
			end
			(cArqTrb)->( dbCloseArea() )
			dbSelectArea("JBE")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFun็ใo que verifica o tipo de transfer๊ncia e efetua a manuten็ใo conforme sele็ใo do usuแrioณ
			//ณMV_PAR10 - Numero do Requerimento															ณ
			//ณMV_PAR11 - Curso Destino																		ณ
			//ณMV_PAR14 - Perํodo de Destino																ณ
			//ณMV_PAR13 - Turma de Destino																	ณ
			//ณMV_PAR16 - Habilita็ใo de Destino															ณ
			//ณMV_PAR20 - Observa็๕es																		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lWhen
				Aviso(STR0191,STR0279,{"OK"}) //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
			else
				if lCampMovi
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณnRecJBE   -> Recno da JBE             ณ
					//ณcTipoOper -> Tipo de Opera็ใo         ณ
					//ณcBEAtivo   -> Ativo na JBE            ณ
					//ณcBESituac -> Situa็ใo na JBE          ณ
					//ณcBETipo    -> Tipo na JBE             ณ
					//ณaRecJC7   -> Recno da JC7             ณ
					//ณcNumReq  -> Numero do Requerimento    ณ
					//ณcCurDes    -> Curso Vigente de Destinoณ
					//ณcPerDes    -> Perlet de Destino       ณ
					//ณcHabDes  -> Habilita็ใo               ณ
					//ณcTurDes   -> Turma Destino            ณ
					//ณcObs         -> Observa็๕es           ณ
					//ณcTpTran                               ณ
					//ณcTransf                               ณ
					//ณcAnalise                              ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{ nReq, "304", "3",,, aRecJC7, MV_PAR10, MV_PAR11, MV_PAR14, MV_PAR16, MV_PAR13, MV_PAR20, MV_PAR18, MV_PAR19 } )
					else
						ASetTransf( nReq, "304", "3",,, aRecJC7, MV_PAR10, MV_PAR11, MV_PAR14, MV_PAR16, MV_PAR13, MV_PAR20, MV_PAR18, MV_PAR19 )
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณEfetua valida็๕es conforme parโmetros passados - Se for selecionada a Anแlise de Gradeณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ExistBlock("ACTranMov")
						ExecBlock( "ACTranMov",.F.,.F.,{  nReq,"304","3",,,aRecJC7,,,,,,,,,MV_PAR11 } )
					else
						ASetTransf( nReq,"304","3",,,aRecJC7,MV_PAR10,,,,,,,,MV_PAR11)
					endif
					//******************************************************************************************************************
					// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
					// Relativos ao Estorno da Opera็ใo
					//******************************************************************************************************************
					If ExistBlock( "AcEstFina" )
						ExecBlock( "AcEstFina", .F., .F., { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
					Else
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณFun็ใo Padrใo do Sistemaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if PROCNAME(1) <> "ACGERSITU" // se for chamado da funcao acgersitu nao entra para excluir o boleto neste momento
							AC060EXBOL( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA )
						Endif
					endif
				endif
			endif
		endif
	else
		lRet := .F.
	endif
	
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณASetTransfบAutor  ณDenis D. Almeida    บ Data ณ  07/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTransfer๊ncias - Turma - Turno - Unidade - Curso            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ASetTransf(nRecJBE, cTipoOper, cBEAtivo, cBESituac, cBETipo, aRecJC7, cNumReq , cCurDes, cPerDes, cHabDes, cTurDes, cObs, cTpTran, cTransf, cAnalise)

Local lRet			:= .T.
Local cQuery		:= ""
Local cArqTrb		:= CriaTrab(,.F.)
Local cSeq			:= ""
Local i
Local aCurOri		:= {}
Local aAluOri   	:= {}
Local aAluDes   	:= {}
Local aRet      	:= {}
Local lVaga         := .F.
Local cNumra        := ""
Local cJHTNum       := ""

Local cPermuta   	:= ""
Local lTemGrade  	:= .F.
Local lSeek
Local lAnalise      := .F.
Local lCampMovi     := GetNewPar("MV_ACMOV",.F.)
Local lVerif
Local nA			:= 0
Local cTipo			:= ""
Local cSerie    	:= ""
Local cSituacao 	:= ""
Local cKitMat		:= ""
Local cPerAtu   	:= ""
Local cMemo1		:= ""                              
Local lManu         
Local lMoviment1    := .T.  
Local lACDefReq 	:= ExistBlock("ACDefReq")
    
Default cBEAtivo	:= ""
Default cBESituac	:= ""
Default cBETipo		:= ""
Default aRecJC7		:= {}
Default cNumReq		:= ""
Default cCurDes		:= ""
Default cPerDes		:= ""
Default cHabDes		:= ""
Default cTurDes		:= ""
Default cObs		:= ""
Default aRet		:= {}
Default cTpTran     := ""
Default cTransf     := ""
Default cAnalise    := ""  

if !Empty(cNumReq)
	aRet := ACScriptRet( cNumReq )
endif

CursorWait()

if lCampMovi
	if Empty(cNumReq)
		if Empty(cCurDes)
			Aviso(STR0008,STR0097,{STR0141})
			lRet := .F.
		endif
		if Empty(cPerDes)
			Aviso(STR0008,STR0098,{STR0141})
			lRet := .F.
		endif
		if Empty(cTurDes)
			Aviso(STR0008,STR0099,{STR0141})
			lRet := .F.
		endif
	endif
endif

if lRet
	if ( cTipoOper == "304" .and. cTransf == "1" )
		JCS->( dbSetOrder(1) )
		JCS->( dbSeek(xFilial("JCS") + cNumReq ) )
	endif
	
	JBE->( dbGoTo( nRecJBE ) )
	if JBE->( !eof() )
		
		for i := 1 to len( aRecJC7 )
			JC7->( dbGoTo( aRecJC7[i,1] ) )
			if JC7->( eof() )
				lRet := .F.
				exit
			endif
		next i
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se realmente existe Anแlise de Grade para o C๓digo em questใoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if !Empty(cAnalise)
			lAnalise := .T.
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSeleciona o C๓digo da Anแlise de Grade em questใo para posterior passagem de parโmetros ณ
			//ณpara efetivar as informa็๕es da Anแlise.                                                ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JCS->( dbSetOrder(5) )
			JCS->( dbSeek(xFilial("JCS") + cAnalise ) )
			// Verifica se existe registro na tabela JCS - Anแlise de Grade Curricular
			if JCS->( Found() )
				if JCS->JCS_STATUS # "2"
					if cTipoOper == "301" //Tranaferencia de Turma
						// Verifica se o Aluno ้ o correto
						if JBE->JBE_NUMRA # JCS->JCS_NUMRA
							MsgAlert(STR0100)
							lAnalise  := .F.
							lRet 	  := .F.
						endif
						// Verifica se o Curso Vigente ้ o mesmo
						if lRet
							if JBE->JBE_CODCUR # JCS->JCS_CURSO
								MsgAlert(STR0101)
								lAnalise  := .F.
								lRet 	  := .F.
							else
								if JBE->JBE_CODCUR == JCS->JCS_CURSO .and. JBE->JBE_TURMA == JCS->JCS_TURMA
									MsgAlert(STR0102)
									lAnalise  := .F.
									lRet 	  := .F.
								endif
								if lRet
									lTemGrade := .T.
									lRet 	  := .T.
								endif
							endif
						endif
					elseif cTipoOper $ "302/303"  //Tranaferencias de Unidade e Turno
						// Verifica se o Aluno ้ o correto
						if JBE->JBE_NUMRA # JCS->JCS_NUMRA
							MsgAlert(STR0103)
							lAnalise  := .F.
							lRet 	  := .F.
						endif
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica o Curso Padrใo de origem do Curso Vigenteณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if lRet
							if AcaCurPad(JBE->JBE_CODCUR) # AcaCurPad(JCS->JCS_CURSO)
								MsgAlert(STR0104)
								lAnalise  := .F.
								lRet 	  := .F.
							else
								lTemGrade := .T.
								lRet 	  := .T.
							endif
						endif
					elseif cTipoOper $ "304"  //Tranaferencias de Curso
						//Verifica se o Aluno ้ o mesmo da Window
						if JBE->JBE_NUMRA # JCS->JCS_NUMRA
							MsgAlert(STR0105)
							lAnalise  := .F.
							lRet 	  := .F.
						endif
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤhฟ
						//ณVerifica se existe lancamento de Notas para o Aluno na tabela JC7 bloqueando a Transfer๊nciaณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤhู
						if lRet
							if JBE->JBE_PERLET == "01" //Transferencia de Curso de Calouros
								if MsgNoYes(STR0106+JBE->JBE_PERLET+STR0107+;
									Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")+STR0108)
									lRet      := .T.
									lTemGrade := .T.
								else
									lRet      := .F.
									lTemGrade := .F.
								endif
							else
								if MsgNoYes(STR0109+JBE->JBE_PERLET+STR0107+;
									Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")+STR0110)
									lRet      := .T.
									lTemGrade := .T.
								else
									lRet      := .F.
									lTemGrade := .F.
								endif
							endif
						endif
					elseif cTipoOper $ "305"  //Reabertura de Matricula
						
						if Empty(cAnalise)
							Aviso(STR0153,STR0221,{"OK"}) //"Problema"###"A Anแlise de Grade nใo foi selecionada, o processamento nใo poderแ ser concluํdo !"
							Return
						endif
						
						//Verifica se o Aluno ้ o mesmo da Window
						if JBE->JBE_NUMRA # JCS->JCS_NUMRA
							MsgAlert(STR0105)
							lAnalise  := .F.
							lRet 	  := .F.
						endif
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณInicia todas a valida็๕es relativas a Reabertura de Matricula do Aluno    ณ
						//ณvisando compatibilizar informa็๕es resultantes da Anแlise de Grade Gerada.ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if lRet
							JAR->( dbSetOrder(1) )
							JAR->( dbSeek(xFilial("JAR")+JCS->JCS_CURSO+JCS->JCS_SERIE+JCS->JCS_HABILI) )
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณVerifica se existe vaga disponํvel no curso desejadoณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if !AcaVerJAR(JCS->JCS_CURSO, JCS->JCS_SERIE, JCS->JCS_HABILI, 4)
								MsgStop(STR0222) //"Nใo existe vaga disponํvel neste curso."
								Return .F.
							endif
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณValida็ใo de Vagasณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							JBO->( dbSetOrder(1) )
							JBO->( dbSeek(xFilial("JBO") + JCS->JCS_CURSO + JCS->JCS_SERIE + JCS->JCS_HABILI ) )
							
							while !JBO->( eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI== xFilial("JBO")+JCS->JCS_CURSO+JCS->JCS_SERIE+JCS->JCS_HABILI
								if AcaVerJBO(JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, JBO->JBO_TURMA, 4)
									lVaga := .T.
									exit
								endif
								JBO->( dbSkip() )
							end
							
							if !lVaga
								MsgStop(STR0223) //"Nใo existe vaga disponํvel em nenhuma turma deste curso."
								Return .F.
							endif
							
							cNumRA := JCS->JCS_NUMRA
							//////////////////////////////////////////////////////////////////////////////////////////////
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณ Procura o ultimo tipo de curso (1=Regula;2=Somente dependencia;3=Regular-Acao Judicial,  ณ
							//ณ antes de trancar/desistir da matricula                                                   ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							JBE->( dbSetOrder( 1 ) )
							JBE->( dbSeek( xFilial( "JBE" ) + cNumRA + JCS->JCS_CURSO ) )
							
							while JBE->( ! EoF() .and. JBE_FILIAL + JBE_NUMRA + JBE_CODCUR == xFilial("JBE") + cNumRA + JCS->JCS_CURSO )
								if JBE->JBE_ATIVO $ "125"	// 1=Sim;2=Nao;5=Formado
									cTipo   := JBE->JBE_TIPO
									cKitMat := JBE->JBE_KITMAT
									Exit
								endif
								JBE->( dbSkip() )
							end
							
							if Empty( cTipo ) .or. cTipo $ "25"
								cTipo := "1"
							endif
							
							if Empty( cKitMat )
								cKitMat := "2"
							endif
							
							Begin transaction
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณReserva a vagaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							ACReservAlun( JCS->JCS_NUMRA,JCS->JCS_CURSO, JCS->JCS_SERIE, JCS->JCS_HABILI, JCS->JCS_TURMA )
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCria o aluno no JBEณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							JBE->( dbSetOrder(1) )
							
							For nA := 1 To Val(JCS->JCS_SERIE)
								cSerie := StrZero(nA,TamSX3("JBE_PERLET")[1])
								
								if JBE->( dbSeek( xFilial("JBE")+cNumRA+JCS->JCS_CURSO+cSerie+JCS->JCS_HABILI ) )
									loop
								endif
								
								JAR->( dbSetOrder(1) )
								JAR->( dbSeek(xFilial("JAR")+JCS->JCS_CURSO+cSerie+JCS->JCS_HABILI ) )
								
								RecLock("JBE", .T.)
								JBE->JBE_FILIAL := xFilial("JBE")
								JBE->JBE_NUMRA  := cNumRA
								JBE->JBE_CODCUR := JCS->JCS_CURSO
								JBE->JBE_PERLET := cSerie
								JBE->JBE_HABILI := JCS->JCS_HABILI
								JBE->JBE_TURMA  := JBO->JBO_TURMA
								JBE->JBE_TIPO   := iif( cTipo # "1", cTipo, "1" )  // Periodo Letivo Normal
								If cSerie == JCS->JCS_SERIE
									JBE->JBE_SITUAC := if( Posicione("JB5",1,xFilial("JB5")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"01", "JB5_MATPAG") == "1" .and. Posicione("JAH",1,xFilial("JAH")+JCS->JCS_CURSO,"JAH_VALOR") == "1", "1", "2" )	// 1=PreMatricula; 2=Matricula
									JBE->JBE_ATIVO  := if( JBE->JBE_SITUAC == "1", "2", "1" )   // 1=Sim; 2=Nao
									nRecJBE := JBE->( Recno() )
								Else
									JBE->JBE_SITUAC := "2"  // 1=Pre-Matricula; 2=Matricula
									JBE->JBE_ATIVO  := "2"  // 1=Sim; 2=Nao
								EndIf
								JBE->JBE_DTMATR := dDataBase
								JBE->JBE_ANOLET := JAR->JAR_ANOLET
								JBE->JBE_PERIOD := JAR->JAR_PERIOD
								JBE->JBE_TPTRAN := "006"
								JBE->JBE_KITMAT := cKitMat
								JBE->(MsUnLock())
								
								If JBE->JBE_ATIVO <> "1"
									If TCCanOpen(RetSqlName("JJ2"))
										JJ2->( dbSetOrder( 1 ) )
							   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
							   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
												RecLock( "JJ2", .F. )	
												JJ2->JJ2_ATIVO  := "2"	
								   				JJ2->( MsUnlock() )
								   			   
								   				JJ2->(dbSkip())
								   			End
								   			
								   			cQuery1 := " UPDATE "
									   		cQuery1 += " " + RetSQLName("SE1") + " "
									   		cQuery1 += " SET E1_NUMPRO = '' "
											cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
											cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
										   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
										  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
										   	
											TcSqlExec( cQuery1 )
										   			
									    Endif
									Endif
								Endif
								JCT->( dbSetOrder(1) )	// JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_HABILI+JCT_DISCIP
								JCT->( dbSeek(xFilial("JCT")+JBH->JBH_NUM + cSerie + JCS->JCS_HABILI) )
								While !JCT->( eof() ) .and. JCT->JCT_NUMREQ == JCS->JCS_NUMREQ .and. JCT->JCT_PERLET == cSerie .and. JCT->JCT_HABILI == JCS->JCS_HABILI
									
									cSituacao := If( JCT->JCT_SITUAC == "003", "8", iif( JCT->JCT_SITUAC == "001", "A", "1" ) )
									nRecno := 0
									
									If JCT->JCT_SITUAC $ "010;002;006" .and. Val( JCT->JCT_PERLET ) < Val( JCS->JCS_SERIE )
										JC7->( dbSetOrder( 3 ) )
										JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + JCT->JCT_DISCIP ) )
										Do While JC7->( ! EoF() .and. JC7_NUMRA + JC7_DISCIP == cNumRA + JCT->JCT_DISCIP )
											If JC7->JC7_SITDIS $ "001;010;002;006" .and. JC7->JC7_SITUAC $ "345"
												nRecno := JCT->(Recno())
												cSituacao := JC7->JC7_SITUAC
											EndIf
											JC7->( dbSkip() )
										EndDo
									EndIF
									
									If nRecno > 0
										JCT->( dbGoto(nRecno) )
										JCT->(RecLock("JCT",.F.))
										JCT->JCT_MEDFIM := JC7->JC7_MEDFIM
										JCT->JCT_MEDCON := JC7->JC7_MEDCON
										JCT->(MsUnlock())
									EndIF
									
									JC7->( dbSetOrder(1) )
									JCO->( dbSetOrder(1) )
									JBL->( dbSetOrder(1) )	// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS
									JBL->( dbSeek(xFilial("JBL")+JCS->JCS_CURSO+JCT->JCT_PERLET+JCT->JCT_HABILI+JBE->JBE_TURMA+JCT->JCT_DISCIP) )
									
									While JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS == xFilial("JBL")+JCS->JCS_CURSO+JCT->JCT_PERLET+JCT->JCT_HABILI+JBE->JBE_TURMA+JCT->JCT_DISCIP )
										if JC7->( !dbSeek( xFilial("JC7")+cNumRA+JBE->( JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA )+JCT->JCT_DISCIP+JBL->( JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_HORA1 ) ) )
											RecLock("JC7", .T.)
											JC7->JC7_FILIAL := xFilial("JC7")
											JC7->JC7_NUMRA  := cNumRA
											JC7->JC7_CODCUR := JBE->JBE_CODCUR
											JC7->JC7_PERLET := JBE->JBE_PERLET
											JC7->JC7_HABILI := JBE->JBE_HABILI
											JC7->JC7_TURMA  := JBE->JBE_TURMA
											JC7->JC7_DISCIP := JCT->JCT_DISCIP
											JC7->JC7_SITDIS := JCT->JCT_SITUAC
											JC7->JC7_DIASEM := JBL->JBL_DIASEM
											JC7->JC7_CODHOR := JBL->JBL_CODHOR
											JC7->JC7_HORA1  := JBL->JBL_HORA1
											JC7->JC7_HORA2  := JBL->JBL_HORA2
											JC7->JC7_CODPRF := JBL->JBL_MATPRF
											JC7->JC7_CODPR2 := JBL->JBL_MATPR2
											JC7->JC7_CODPR3 := JBL->JBL_MATPR3
											JC7->JC7_CODPR4 := JBL->JBL_MATPR4
											JC7->JC7_CODPR5 := JBL->JBL_MATPR5
											JC7->JC7_CODPR6 := JBL->JBL_MATPR6
											JC7->JC7_CODPR7 := JBL->JBL_MATPR7
											JC7->JC7_CODPR8 := JBL->JBL_MATPR8
											JC7->JC7_CODLOC := JBL->JBL_CODLOC
											JC7->JC7_CODPRE := JBL->JBL_CODPRE
											JC7->JC7_ANDAR  := JBL->JBL_ANDAR
											JC7->JC7_CODSAL := JBL->JBL_CODSAL
											JC7->JC7_SITUAC := cSituacao
											JC7->JC7_MEDFIM := JCT->JCT_MEDFIM
											JC7->JC7_MEDCON := JCT->JCT_MEDCON
											JC7->JC7_CODINS := JCT->JCT_CODINS
											JC7->JC7_ANOINS := JCT->JCT_ANOINS
											if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
												JC7->JC7_TIPCUR := JCT->JCT_TIPCUR
											endif
											JC7->( MsUnLock() )
											
											if JC7->JC7_SITUAC == "8" .and. JCO->( !dbSeek( xFilial("JCO")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_DISCIP) ) )
												RecLock("JCO", .T.)
												JCO->JCO_FILIAL := xFilial("JCO")
												JCO->JCO_NUMRA  := JC7->JC7_NUMRA
												JCO->JCO_CODCUR := JC7->JC7_CODCUR
												JCO->JCO_PERLET := JC7->JC7_PERLET
												JCO->JCO_HABILI := JC7->JC7_HABILI
												JCO->JCO_DISCIP := JC7->JC7_DISCIP
												JCO->JCO_MEDFIM := JC7->JC7_MEDFIM
												JCO->JCO_MEDCON := JC7->JC7_MEDCON
												JCO->JCO_CODINS := JC7->JC7_CODINS
												JCO->JCO_ANOINS := JC7->JC7_ANOINS
												if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0 .and. JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
													JCO->JCO_TIPCUR := JC7->JC7_TIPCUR
												endif
												if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0 .and. JCT->( FieldPos( "JCT_MEMO1" ) ) > 0
													cMemo1 := JCT->( MSMM( JCT_MEMO1 ) )
													JCO->( MSMM(,TamSx3("JCO_JUSTIF")[1],,cMemo1,1,,,"JCO","JCO_MEMO1") )		// Justificativa de dispensa
												endif
												JCO->( MsUnLock() )
											endif
										endif
										JBL->( dbSkip() )
									end
									JCT->( dbSkip() )
								end
							Next nA
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณGera aproveitamentos na JCO para periodos futuros, que ainda nao estarao na JC7 do aluno.ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							cQuery := "select JCT_DISCIP, "
							cQuery += "       JCT_SITUAC, "
							cQuery += "       JCT_MEDFIM, "
							cQuery += "       JCT_MEDCON, "
							cQuery += "       JCT_CODINS, "
							cQuery += "       JCT_ANOINS, "
							
							if JCT->( FieldPos("JCT_TIPCUR") ) > 0
								cQuery += "   JCT_TIPCUR, "
							endif
							if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0 .and. JCT->( FieldPos( "JCT_MEMO1" ) ) > 0
								cQuery += "   JCT_MEMO1, "
							endif
							cQuery += "       JCT_HABILI, "
							cQuery += "       JCT_PERLET "
							cQuery += "  from "
							cQuery +=         RetSQLName("JCT")+" JCT "
							cQuery += " where JCT_FILIAL = '"+xFilial("JCT")+"' "
							cQuery += "   and JCT_CODIGO = '"+JCS->JCS_CODIGO+"' "
							cQuery += "   and JCT_SITUAC in ('003','011') "
							cQuery += "   and JCT_DISCIP not in ( select JCO_DISCIP "
							cQuery += "                             from "
							cQuery +=                                    RetSQLName("JCO")+" JCO "
							cQuery += "                            where JCO_FILIAL = '"+xFilial("JCO")+"' "
							cQuery += "                              and JCO_NUMRA  = '"+cNumRA+"' "
							cQuery += "                              and JCO_CODCUR = '"+JCS->JCS_CURSO+"' "
							cQuery += "                              and JCO_PERLET = '"+JCS->JCS_SERIE+"' "
							cQuery += "                              and JCO_HABILI = '"+JCS->JCS_HABILI+"' "
							cQuery += "                              and JCO_DISCIP = JCT_DISCIP "
							cQuery += "                              and D_E_L_E_T_ <> '*' ) "
							cQuery += "   and D_E_L_E_T_ <> '*' "
							
							cQuery := ChangeQuery( cQuery )
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
							
							JCO->( dbSetOrder(1) )	//JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_DISCIP
							while (cArqTrb)->( !eof() )
								if JCO->( !dbSeek( xFilial("JCO")+cNumRA+JCS->JCS_CURSO+(cArqTrb)->( JCT_PERLET+JCT_HABILI+JCT_DISCIP ) ) )
									RecLock("JCO", .T.)
									JCO->JCO_NUMRA  := cNumRA
									JCO->JCO_CODCUR := JCS->JCS_CURSO
									JCO->JCO_PERLET := (cArqTrb)->JCT_PERLET
									JCO->JCO_DISCIP := (cArqTrb)->JCT_DISCIP
									JCO->JCO_HABILI := (cArqTrb)->JCT_HABILI
									JCO->JCO_MEDFIM := (cArqTrb)->JCT_MEDFIM
									JCO->JCO_MEDCON := (cArqTrb)->JCT_MEDCON
									JCO->JCO_CODINS := (cArqTrb)->JCT_CODINS
									JCO->JCO_ANOINS := (cArqTrb)->JCT_ANOINS
									if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
										JCO->JCO_TIPCUR := (cArqTrb)->JCT_TIPCUR
									endif
									if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0 .and. JCT->( FieldPos( "JCT_MEMO1" ) ) > 0
										cMemo1 := (cArqTrb)->( MSMM( JCT_MEMO1 ) )
										JCO->( MSMM(,TamSx3("JCO_JUSTIF")[1],,cMemo1,1,,,"JCO","JCO_MEMO1") )		// Justificativa de dispensa
									endif
									JCO->( msUnlock() )
								endif
								(cArqTrb)->( dbSkip() )
							end
							
							JBE->( dbSetOrder( 1 ) )
							if JBE->( dbSeek( xFilial( "JBE" ) + cNumRA + JCS->JCS_CURSO ) )
								While JBE->( !EoF() .And. JBE_FILIAL + JBE_NUMRA + JBE_CODCUR == xFilial( "JBE" ) + cNumRA + JCS->JCS_CURSO )
									cPerAtu := JBE->JBE_PERLET
									JBE->( dbSkip() )
								EndDo
								
								if JBE->( dbSeek( xFilial( "JBE" ) + cNumRA + JCS->JCS_CURSO + cPerAtu ) )
									RecLock( "JBE", .F. )
									JBE->JBE_ATIVO  := "1"
									JBE->(MsUnlock())
								endif
								
							Endif							
							
							if nRecJBE == 0
								cQuery := "Select R_E_C_N_O_ as REC "
								cQuery += "  from " + RetSQLName("JBE")
								cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
								cQuery += "   and JBE_NUMRA  = '"+cNumRa+"' "
								cQuery += "   and JBE_CODCUR = '"+JCS->JCS_CURSO+"' "
								cQuery += "   and JBE_PERLET = '"+JCS->JCS_SERIE+"' "
								cQuery += "   and JBE_HABILI = '"+JCS->JCS_HABILI+"' "
								cQuery += "   and D_E_L_E_T_ <> '*' "
								cQuery += " order by JBE_DTMATR desc "
								cQuery := ChangeQuery( cQuery )
								dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJBE", .F., .F. )
								TCSetField( "QRYJBE", "REC" , "N", 10, 0 )
								if QRYJBE->( !eof() )
									nRecJBE := QRYJBE->REC
								endif
								QRYJBE->( dbCloseArea() )
								dbSelectArea("JBH")
							endif
							
							dbSelectArea("JBE")
							JBE->( dbGoTo( nRecJBE ) )
							if ! (JBE->JBE_TIPO $ "36")		// Regular-Acao Judicial
								if JBE->( AcBloq( JBE_NUMRA, JBE_CODCUR, StrZero(Val(JBE_PERLET)-1,2), JBE_HABILI, Posicione("JAR",1, xFilial("JAR")+JBE_CODCUR+StrZero(Val(JBE_PERLET)-1,2),"JAR_DPMAX") ) )
									RecLock("JBE",.F.)
									JBE->JBE_TIPO := iif( JBE->JBE_TIPO == "1", "2", iif( JBE->JBE_TIPO == "4", "5", JBE->JBE_TIPO ) ) // 1=Regular;2=Dependencia
									JBE->( msUnlock() )
									//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
									//ณListando Status da Disciplina anteriorณ
									//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
									JC7->( dbSetOrder(1) )
									JHT->( dbSetOrder(2) )
									JHT->( dbSeek(xFilial("JHT")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA ) )
									
									while JHT->( !eof() .and. JHT_FILIAL+JHT_NUMRA+JHT_CODCUR+JHT_PERLET+JHT_HABILI+JHT_TURMA == xFilial("JHT")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA )
										//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
										//ณPegando a ๚ltima Ocorr๊ncia para o Curso em questใoณ
										//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
										cJHTNum := JHT->JHT_NUM
										JHT->( dbSkip() )
									end
									
									if !Empty(cJHTNum)
										JHU->( dbSetOrder(1) )
										JHU->( dbSeek(xFilial("JHU")+cJHTNum ) )
										
										while JHU->( !eof() .and. JHU_FILIAL+JHU_NUM == xFilial("JHU")+cJHTNum )
											
											JC7->( dbSeek( xFilial("JC7")+ JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) ) )
											while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JBE->JBE_HABILI+JC7_TURMA == xFilial("JC7")+ JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) )
												If JC7->JC7_SITUAC $ "123456789A"
													RecLock("JC7",.F.)
													JC7->JC7_SITDIS := JHU->JHU_C7SITD
													JC7->JC7_SITUAC := JHU->JHU_C7SITU
													JC7->( msUnlock() )
												endif
												JC7->( dbSkip() )
											end
											JHU->( dbSkip() )
										end
									endif
									
								else
									JBE->( AcDesbloq( JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA ) )
									//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
									//ณListando Status da Disciplina anteriorณ
									//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
									JC7->( dbSetOrder(1) )
									JHT->( dbSetOrder(2) )
									JHT->( dbSeek(xFilial("JHT")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA ) )
									
									while JHT->( !eof() .and. JHT_FILIAL+JHT_NUMRA+JHT_CODCUR+JHT_PERLET+JHT_HABILI+JHT_TURMA == xFilial("JHT")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA )
										//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
										//ณPegando a ๚ltima Ocorr๊ncia para o Curso em questใoณ
										//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
										cJHTNum := JHT->JHT_NUM
										JHT->( dbSkip() )
									end
									
									if !Empty(cJHTNum)
										JHU->( dbSetOrder(1) )
										JHU->( dbSeek(xFilial("JHU")+cJHTNum ) )
										
										while JHU->( !eof() .and. JHU_FILIAL+JHU_NUM == xFilial("JHU")+cJHTNum )
											
											JC7->( dbSeek( xFilial("JC7")+ JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) ) )
											while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JBE->JBE_HABILI+JC7_TURMA == xFilial("JC7")+ JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) )
												If JC7->JC7_SITUAC $ "123456789A"
													RecLock("JC7",.F.)
													JC7->JC7_SITDIS := JHU->JHU_C7SITD
													JC7->JC7_SITUAC := JHU->JHU_C7SITU
													JC7->( msUnlock() )
												endif
												JC7->( dbSkip() )
											end
											JHU->( dbSkip() )
										end
									endif
									
								endif
							endif
													
							end transaction
							
							//////////////////////////////////////////////////////////////////////////////////////////////
							
						endif
					endif
				else
					MsgAlert(STR0111)
					lRet := .F.
				endif
			endif
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณUsado principalmente na Transferencia de Turmasณ
		//ณRA dos Alunos - Origem e Destino               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AaDD(aAluOri, JBE->JBE_NUMRA  )
		AaDD(aAluDes, JBE->JBE_NUMRA  )
		
		if lRet
			// Verifica se registro jแ existe validando posteriormente inclusใo ou alteracao do registro
			JHT->( dbSetOrder(2) )
			JHT->( dbSeek(xFilial("JHT")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA ) )
			
			begin transaction
			
			nLenSX8 := GetSX8Len()
			// Cabe็alho contendo informa็๕es sobre tipo de manuten็ใo efetuada para o Aluno em questใo - Hist๓rico
			RecLock( "JHT", .T. )
			JHT->JHT_FILIAL	:= xFilial("JHT")
			JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
			JHT->JHT_TIPO	:= cTipoOper
			JHT->JHT_NUMRA	:= JBE->JBE_NUMRA
			JHT->JHT_CODCUR	:= JBE->JBE_CODCUR
			JHT->JHT_PERLET	:= JBE->JBE_PERLET
			JHT->JHT_HABILI	:= JBE->JBE_HABILI
			JHT->JHT_TURMA	:= JBE->JBE_TURMA
			JHT->JHT_SEQ	:= if(JBE->( FieldPos("JBE_SEQ") ) > 0,JBE->JBE_SEQ,"")
			JHT->JHT_DATA	:= Date()
			JHT->JHT_HORA	:= Time()
			JHT->JHT_USER	:= cUserName
			JHT->JHT_NUMREQ	:= cNumReq
			if cTipoOper == "304" .and. !Empty(cNumReq) .and. cTransf == "1"
				JHT->JHT_CURDES	:= JCS->JCS_CURSO
				JHT->JHT_PERDES	:= JCS->JCS_SERIE
				JHT->JHT_HABDES	:= JCS->JCS_HABILI
				JHT->JHT_TURDES	:= JCS->JCS_TURMA
			elseif cTipoOper == "304" .and. !Empty(cNumReq) .and. cTransf == "2"
				JHT->JHT_CURDES	:= aRet[12]
				JHT->JHT_PERDES	:= aRet[14]
				JHT->JHT_HABDES	:= ""
				JHT->JHT_TURDES	:= ""
			else
				JHT->JHT_CURDES	:= cCurDes
				JHT->JHT_PERDES	:= cPerDes
				JHT->JHT_HABDES	:= cHabDes
				JHT->JHT_TURDES	:= cTurDes
			endif
			JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
			JHT->JHT_BESITU	:= JBE->JBE_SITUAC
			JHT->JHT_BETIPO	:= JBE->JBE_TIPO
			
			if !Empty( Alltrim( cObs ) )
				MSMM(,TamSx3("JHT_OBSERV")[1],, Alltrim( cObs ),1,,,"JHT","JHT_MEMO1")
			endif
			
			JHT->( msUnlock() )
			
			while GetSX8Len() > nLenSX8
				ConfirmSX8()
			end
			
			for i := 1 to len( aRecJC7 )
				JC7->( dbGoTo( aRecJC7[i,1] ) )
				
				cQuery := "Select Min( JHU_SEQDIS ) SEQ "
				cQuery += "  from "
				cQuery += RetSQLName("JHT")+" JHT, "
				cQuery += RetSQLName("JHU")+" JHU "
				cQuery += " where JHT_FILIAL = '"+xFilial("JHT")+"' and JHT.D_E_L_E_T_ = ' '"
				cQuery += "   and JHU_FILIAL = '"+xFilial("JHU")+"' and JHU.D_E_L_E_T_ = ' '"
				cQuery += "   and JHT_NUM    = JHU_NUM "
				cQuery += "   and JHT_NUMRA  = '"+JBE->JBE_NUMRA+"' "
				cQuery += "   and JHT_CODCUR = '"+JBE->JBE_CODCUR+"' "
				cQuery += "   and JHT_PERLET = '"+JBE->JBE_PERLET+"' "
				cQuery += "   and JHT_HABILI = '"+JBE->JBE_HABILI+"' "
				cQuery += "   and JHT_TURMA  = '"+JBE->JBE_TURMA+"' "
				/*if JBE->( FieldPos("JBE_SEQ") ) > 0 .and.
					cQuery += "   and JHT_SEQ    = '"+JBE->JBE_SEQ+"' "
				endif*/
				cQuery += "   and JHU_CODDIS = '"+JC7->JC7_DISCIP+"' "
				
				If Select(cArqTrb) > 0
					(cArqTrb)->(DbCloseArea())
					dbSelectArea("JBE")
				EndIf
				
				dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
				
				if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
					cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
				else
					cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
				endif
				(cArqTrb)->( dbCloseArea() )
				dbSelectAreA("JC7")			 // Sempre, depois de um dbCloseArea, coloque um dbSelectArea qualquer
				
				// Verifica se registro existe para posterior inclusao ou alteracao
				JHU->( dbSetOrder(1) )
				lSeek := JHU->( dbSeek( xFilial("JHU")+JHT->JHT_NUM+JC7->JC7_DISCIP ) )
				// Itens do tipo de manuten็ใo - Hist๓rico
				RecLock( "JHU", !lSeek)
				JHU->JHU_FILIAL	 := xFilial("JHU")
				JHU->JHU_NUM	 := JHT->JHT_NUM
				JHU->JHU_CODDIS	 := JC7->JC7_DISCIP
				JHU->JHU_SEQDIS	 := cSeq
				JHU->JHU_C7SITD	 := JC7->JC7_SITDIS
				JHU->JHU_C7SITU	 := JC7->JC7_SITUAC
				JHU->( msUnlock() )
				
				if !Empty( JC7->JC7_CURORI ) .and. aScan( aCurOri, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]+x[9]+x[10] == JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI ) } ) == 0
					aAdd( aCurOri, { JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CURORI, JC7->JC7_PERORI, JC7->JC7_HABORI, JC7->JC7_TURORI, JC7->JC7_DISORI, JC7->JC7_SITDIS } )
				endif
				
			next i
			
			end transaction
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existe informa็๕es relacionadas ao script do requerimentoณ
		//ณcaso contrแrio, efetua manuten็๕es เ partir de informa็๕es           ณ
		//ณpassadas pelo user nos campos Curso Destino - Perํodo Destino        ณ
		//ณTurma Destino e Habilita็ใo Destino etc.                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if cTipoOper $ "301/302/303/304/305"
			if Len(aRet) > 0  // No caso do requerimento ser selecionado
				if cTipoOper     == "301"
					lRet := ACTransfere( 1, 3, 4, 10, 1, 3, 4, 6, .F., 26 )    		// Transfer๊ncia de Turma
					if lACDefReq
						ExecBlock( "ACDefReq", .F., .F., { cNumReq,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA } )
					else
						// Posiciona na Tabela JBH para atualizar o status do requerimento
						JBH->( dbSetOrder(1) )
						JBH->( dbSeek(xFilial("JBH")+cNumReq ) )
						
						If JBH->JBH_STATUS $ "12"
							MsgStop(STR0112)
							lVerif := .F.
						EndIf
						
						if lVerif
							if lRet
								Reclock("JBH", .F.)
								JBH->JBH_STATUS := "1"
								JBH->( MsUnlock() )
								//Baixa Tamb้m o Status do Requerimento nos Departamentos
								JBI->( dbSetOrder(1) )
								JBI->( dbSeek(xFilial("JBI")+cNumReq) )
								
								while JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cNumReq )
									if !JBI->JBI_STATUS $ "12"      //Verifica se Status encontra-se diferente de
										Reclock("JBI", .F.)            //Deferido e Indeferido para atualiza็ใo automatica
										JBI->JBI_STATUS := "1"
										JBI->( MsUnlock() )
									endif
									JBI->( dbSkip() )
								end
							endif
						endif
					endif
				elseif cTipoOper == "302"
					lRet := ACTransfere( 14, 16, 17, 19, 1, 3, 4, 6, .F.) 		// Transfer๊ncia de Turno
					if lACDefReq
						ExecBlock( "ACDefReq", .F., .F., { cNumReq,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA } )
					else
						// Posiciona na Tabela JBH para atualizar o status do requerimento
						JBH->( dbSetOrder(1) )
						JBH->( dbSeek(xFilial("JBH")+cNumReq ) )
						
						If JBH->JBH_STATUS $ "12"
							MsgStop(STR0112)
							lVerif := .F.
						EndIf
						
						if lVerif
							if lRet
								Reclock("JBH", .F.)
								JBH->JBH_STATUS := "1"
								JBH->( MsUnlock() )
								//Baixa Tamb้m o Status do Requerimento nos Departamentos
								JBI->( dbSetOrder(1) )
								JBI->( dbSeek(xFilial("JBI")+cNumReq) )
								
								while JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cNumReq )
									if !JBI->JBI_STATUS $ "12"      //Verifica se Status encontra-se diferente de
										Reclock("JBI", .F.)            //Deferido e Indeferido para atualiza็ใo automatica
										JBI->JBI_STATUS := "1"
										JBI->( MsUnlock() )
									endif
									JBI->( dbSkip() )
								end
							endif
						endif
					endif
				elseif cTipoOper == "303"
					lRet := ACTransfere( 13, 15, 16, , 1, 3, 4, 6, .F.)   		// Transferencia de Unidade
					if lACDefReq
						ExecBlock( "ACDefReq", .F., .F., { cNumReq,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA } )
					else
						// Posiciona na Tabela JBH para atualizar o status do requerimento
						JBH->( dbSetOrder(1) )
						JBH->( dbSeek(xFilial("JBH")+cNumReq ) )
						
						If JBH->JBH_STATUS $ "12"
							MsgStop(STR0112)
							lVerif := .F.
						EndIf
						
						if lVerif
							if lRet
								Reclock("JBH", .F.)
								JBH->JBH_STATUS := "1"
								JBH->( MsUnlock() )
								//Baixa Tamb้m o Status do Requerimento nos Departamentos
								JBI->( dbSetOrder(1) )
								JBI->( dbSeek(xFilial("JBI")+cNumReq) )
								
								while JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cNumReq )
									if !JBI->JBI_STATUS $ "12"      //Verifica se Status encontra-se diferente de
										Reclock("JBI", .F.)            //Deferido e Indeferido para atualiza็ใo automatica
										JBI->JBI_STATUS := "1"
										JBI->( MsUnlock() )
									endif
									JBI->( dbSkip() )
								end
							endif
						endif
					endif
				elseif cTipoOper == "304"
					if !Empty(cTransf)
						// Posiciona na Tabela JBH para atualizar o status do requerimento
						JBH->( dbSetOrder(1) )
						JBH->( dbSeek(xFilial("JBH")+cNumReq ) )
						
						If JBH->JBH_STATUS $ "12"
							MsgStop(STR0112)
							lVerif := .F.
						EndIf
						
						if cTransf == "1"
							if lACDefReq
								ExecBlock( "ACDefReq", .F., .F., { cNumReq,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA } )
							else
								if lVerif
									lRet := ACTransfere( 12, 14,,, 1, 3, 4, 6 )    	  	    // Transfer๊ncia de Curso - Veterano
									if lRet
										Reclock("JBH", .F.)
										JBH->JBH_STATUS := "1"
										JBH->( MsUnlock() )
										//Baixa Tamb้m o Status do Requerimento nos Departamentos
										JBI->( dbSetOrder(1) )
										JBI->( dbSeek(xFilial("JBI")+cNumReq) )
										
										while JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cNumReq )
											if !JBI->JBI_STATUS $ "12"      //Verifica se Status encontra-se diferente de
												Reclock("JBI", .F.)            //Deferido e Indeferido para atualiza็ใo automatica
												JBI->JBI_STATUS := "1"
												JBI->( MsUnlock() )
											endif
											JBI->( dbSkip() )
										end
									endif
								endif
							endif
						else
							if lACDefReq
								ExecBlock( "ACDefReq", .F., .F., { cNumReq,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA } )
							else
								if lVerif
									lRet := ACTransfere( 12, 14,15,,1,3,4,6, .F., 17 )    	// Transfer๊ncia de Curso - Calouro
									if lRet
										Reclock("JBH", .F.)
										JBH->JBH_STATUS := "1"
										JBH->( MsUnlock() )
										//Baixa Tamb้m o Status do Requerimento nos Departamentos
										JBI->( dbSetOrder(1) )
										JBI->( dbSeek(xFilial("JBI")+cNumReq) )
										
										while JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cNumReq )
											if !JBI->JBI_STATUS $ "12"      //Verifica se Status encontra-se diferente de
												Reclock("JBI", .F.)            //Deferido e Indeferido para atualiza็ใo automatica
												JBI->JBI_STATUS := "1"
												JBI->( MsUnlock() )
											endif
											JBI->( dbSkip() )
										end
									endif
								endif
							endif
						endif
					else
						Aviso(STR0008, STR0113, {STR0141})
						lRet := .F.
					endif
				endif
			Else   // Em opera็๕es efetuadas manualmente pelo usuแrio
				if lRet
					if cTipoOper     == "301"							// Transfer๊ncia de Turma
						lManu := ACTranManu( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTran,, cNumReq,,,,,,cAnalise,cTipoOper,lMoviment1)
					elseif cTipoOper == "302"							// Transfer๊ncia de Turno
						lManu := ACTranManu( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTran,, cNumReq,,,,,,cAnalise,cTipoOper,lMoviment1)
					elseif cTipoOper == "303"							// Transferencia de Unidade
						if AcaCurPad(JBE->JBE_CODCUR) # AcaCurPad(cCurDes)
							Alert(STR0191,STR0258,{"OK"}) //"Aviso"###"Curso Padrใo selecionado difere do Curso Padrใo de Origem, a transfer๊ncia nใo poderแ ser realizada !"
							return
						endif
						lManu := ACTranManu( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTran,, cNumReq,,,,,,cAnalise,cTipoOper,lMoviment1)
					elseif cTipoOper == "304" 							// Transfer๊ncia de Curso
						lManu := ACTranManu( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTran,, cNumReq,,,,,,cAnalise,cTipoOper,lMoviment1)
					elseif cTipoOper == "305" 							// Reabertura de Matricula
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณRecria boletos para o Aluno em questใoณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						if !Empty(cAnalise) .and. lManu							
							AC680BOLET(JA2->JA2_PROSEL,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,JCS->JCS_CURSO,JCS->JCS_CURSO,1,JCS->JCS_SERIE,JBO->JBO_TURMA,,,,,,,JCS->JCS_HABILI)
						endif
					endif
				endif
			Endif
		endif
		
	else
		lRet := .F.
	endif
	
endif 

CursorArrow()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEfetua Refresh na Tela relativa ao Dossi๊ do Alunoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
if FunName() == "ACAA241"
	AC241Refr(2)
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVerifReqบAutor  ณDenis D. Almeida    บ Data ณ  10/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o Requerimento selecionado ้ coerente para com oบฑฑ
ฑฑบ          ณtipo de movimenta็ใo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVerifReq(cNumReq, cTipo, cTransf, cAnalise)
Local lRet    	:= .T.
Local cType   	:= ""

Default cTransf := ""
Default cAnalise := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNos Casos de transfer๊ncia de Cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cTipo == "304" .and. !Empty(cTransf)
	lRet := .T.
else
	if Empty(cNumReq) .and. cTipo == "304" .and. Empty(cAnalise)
		Aviso(STR0008, STR0114, {STR0141})
		lRet := .F.
	endif
endif

if !Empty(cNumReq)
	
	JBH->( dbSetOrder(1) )
	JBH->( dbSeek( xFilial("JBH") + cNumReq ) )
	
	cType := JBH->JBH_TIPO
	
	Do Case
		Case cTipo == "301" // Transfer๊ncia de Turma
			if !( Alltrim(cType) == "000026" )
				Aviso(STR0008,STR0115,{STR0141})
				lRet := .F.
			endif
		Case cTipo == "302" // Transfer๊ncia de Turno
			if !( Alltrim(cType) == "000027" )
				Aviso(STR0008,STR0116,{STR0141})
				lRet := .F.
			endif
		Case cTipo == "303" // Transfer๊ncia de Unidade
			if !( Alltrim(cType) == "000025" )
				Aviso(STR0008,STR0117,{STR0141})
				lRet := .F.
			endif
	EndCase
	
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACEstorna บAutor  ณDenis D. Almeida    บ Data ณ  06/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o Estorno das Opera็๕es de Trancamento Dispensa     บฑฑ
ฑฑบ          ณDesitencia etc.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACEstorna( cNumra, cCodCur, cPerlet, cHabili, cTurma, lRequerim, lVisualiza )

Local aArea		:= GetArea()
Local lRet    	:= .T. 
Local oDlg 
Local cNomeAl 	:= ""
Local aCurVigen := {}
Local cCurVigen := "" 
Local cCursoGe  := ""
Local i         := 0  
Local aTurno    := {}
Local cTurno    := "" 
Local aUnidade  := {}
Local cUnidade  := ""
Local oSay1,oGet2,oGNomeAluno,oSCursoVig,oCCursoVig,oSPerLetivo,oGPerLetivo,oSTurma,oGTurma,oGrpJHT,oGrpDetalhamento,oSTurno,oComTurno,oSUnidade,oComUnidade
Local lFiltrTot := GetNewPar("MV_ACFILT",.F.) //Efetua Filtros de Curso perํodo turma e habilita็ใo caso o parโmetro exista e esteja com valor .T.
Local lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Local lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))      
Local lExistJHS 	:= TCCanOpen(RetSqlName("JHS"))      
Local lExistJHR 	:= TCCanOpen(RetSqlName("JHR"))

Default lRequerim  := .F.
Default lVisualiza := .F.

Private oListJHU 
Private cListJHU  := ""
Private aListJHU  := {}
Private aListJHR  := {}
Private oListJHR         
Private oListJHT
Private cListJHT  := ""
Private aListJHT  := {}
Private aListJHS  := {}
Private oListJHS

aListJHS  := {}
aListJHR  := {}

If !lExistJHU .Or. !lExistJHT
	Aviso(STR0118, STR0119, {STR0141}, 2 )
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se chamada de rotina foi efetuada para Log de Requerimentosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRequerim
	If !lExistJHR .Or. !lExistJHS
		Aviso(STR0118, STR0119, {STR0141}, 2 )
	EndIf
endif

If Empty(cNumra)
	Aviso(STR0006, STR0120, {STR0141}, 2 )
	Return Nil
EndIf

dbSelectArea("JHU")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria MsDialog com informa็๕es relativas เ inclusao de Opera็๕esณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlg:= MSDIALOG():Create()
oDlg:cName := "oDlgEst"
oDlg:cCaption := STR0121	
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 648
oDlg:nHeight := 379
oDlg:lShowHint := .F.
oDlg:lCentered := .T. 

oSay1 := TSAY():Create(oDlg)
oSay1:cName := "oSay1"
oSay1:cCaption := STR0142
oSay1:nLeft := 10
oSay1:nTop := 39
oSay1:nWidth := 31
oSay1:nHeight := 17
oSay1:lShowHint := .F.
oSay1:lReadOnly := .F.
oSay1:Align := 0
oSay1:lVisibleControl := .T.
oSay1:lWordWrap := .F.
oSay1:lTransparent := .F.

oGet2 := TGET():Create(oDlg)
oGet2:cName := "oGet2"
oGet2:nLeft := 64
oGet2:nTop := 36
oGet2:nWidth := 122
oGet2:nHeight := 21
oGet2:lShowHint := .F.
oGet2:lReadOnly := .F.
oGet2:Align := 0
oGet2:lVisibleControl := .T.
oGet2:lPassword := .F.
oGet2:lHasButton := .F. 
oGet2:bSetGet := {|u| If(PCount()>0,cNumRA:=u,cNumRA) }
oGet2:cVariable := "cNumRA"
oGet2:Picture := PesqPict("JA2","JA2_NUMRA")
oGet2:bValid := {|| ExistCpo("JA2",cNumRA,1) }
oGet2:bWhen := {|| .F. }

cNomeAl := Posicione("JA2",1,xFilial("JA2")+cNumRA,"JA2_NOME")

oGNomeAluno := TGET():Create(oDlg)
oGNomeAluno:cName := "oGNomeAluno"
oGNomeAluno:nLeft := 188
oGNomeAluno:nTop := 36
oGNomeAluno:nWidth := 260
oGNomeAluno:nHeight := 21
oGNomeAluno:lShowHint := .F.
oGNomeAluno:lReadOnly := .F.
oGNomeAluno:Align := 0
oGNomeAluno:lVisibleControl := .T.
oGNomeAluno:lPassword := .F.
oGNomeAluno:lHasButton := .F.
oGNomeAluno:bSetGet := {|u| If(PCount()>0,cNomeAl:=u,cNomeAl) }
oGNomeAluno:cVariable := "cNomeAl"
oGNomeAluno:Picture := PesqPict("JA2","JA2_NOME")
oGNomeAluno:bWhen := {|| .F. }

oSCursoVig := TSAY():Create(oDlg)
oSCursoVig:cName := "oSCursoVig"
oSCursoVig:cCaption := STR0143
oSCursoVig:nLeft := 10
oSCursoVig:nTop := 60
oSCursoVig:nWidth := 52
oSCursoVig:nHeight := 17
oSCursoVig:lShowHint := .F.
oSCursoVig:lReadOnly := .F.
oSCursoVig:Align := 0
oSCursoVig:lVisibleControl := .T.
oSCursoVig:lWordWrap := .F.
oSCursoVig:lTransparent := .F.

if lFiltrTot
	// Listagem de Cursos Vigentes
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek(xFilial("JBE") + cNumRA + cCodCur + cPerlet + cHabili + cTurma) )
	
	while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE") + cNumRA + cCodCur + cPerlet + cHabili + cTurma )
		if cCursoGe <> JBE->JBE_CODCUR
			Aadd( aCurVigen,  JBE->JBE_CODCUR+" - "+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC") )
			i++
			cCursoGe := JBE->JBE_CODCUR
		endif
		JBE->( dbSkip() )
	end
else
	// Listagem de Cursos Vigentes
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek(xFilial("JBE") + cNumRA ) )
	
	while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA == xFilial("JBE") + cNumRA )
		if cCursoGe <> JBE->JBE_CODCUR
			Aadd( aCurVigen,  JBE->JBE_CODCUR+" - "+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC") )
			i++
			cCursoGe := JBE->JBE_CODCUR
		endif
		JBE->( dbSkip() )
	end
endif

oCCursoVig := TCOMBOBOX():Create(oDlg)
oCCursoVig:cName := "oCCursoVig"
oCCursoVig:nLeft := 64
oCCursoVig:nTop := 59
oCCursoVig:nWidth := 312
oCCursoVig:nHeight := 21
oCCursoVig:lShowHint := .F.
oCCursoVig:lReadOnly := .F.
oCCursoVig:Align := 0
oCCursoVig:lVisibleControl := .T.
oCCursoVig:nAt := 0
oCCursoVig:cVariable := "cCurVigen"
oCCursoVig:bSetGet := {|u| If(PCount()>0, cCurVigen:=u, cCurVigen) }
oCCursoVig:aItems := aCurVigen
oCCursoVig:nAt := 1
oCCursoVig:bWhen := {|| iif(i > 1, .T., .F.) }

oSPerLetivo := TSAY():Create(oDlg)
oSPerLetivo:cName := "oSPerLetivo"
oSPerLetivo:cCaption := STR0144
oSPerLetivo:nLeft := 393
oSPerLetivo:nTop := 60
oSPerLetivo:nWidth := 72
oSPerLetivo:nHeight := 17
oSPerLetivo:lShowHint := .F.
oSPerLetivo:lReadOnly := .F.
oSPerLetivo:Align := 0
oSPerLetivo:lVisibleControl := .T.
oSPerLetivo:lWordWrap := .F.
oSPerLetivo:lTransparent := .F.

oGPerLetivo := TGET():Create(oDlg)
oGPerLetivo:cName := "oGPerLetivo"
oGPerLetivo:nLeft := 465
oGPerLetivo:nTop := 59
oGPerLetivo:nWidth := 36
oGPerLetivo:nHeight := 21
oGPerLetivo:lShowHint := .F.
oGPerLetivo:lReadOnly := .F.
oGPerLetivo:Align := 0
oGPerLetivo:lVisibleControl := .T.
oGPerLetivo:lPassword := .F.
oGPerLetivo:lHasButton := .F.
oGPerLetivo:bSetGet := {|u| If(PCount()>0,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_PERLET"):=u,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_PERLET")) }
oGPerLetivo:cVariable := "cPerLet"
oGPerLetivo:Picture := PesqPict("JBE","JBE_PERLET")
oGPerLetivo:bWhen := {|| .F. }

oSTurma := TSAY():Create(oDlg)
oSTurma:cName := "oSTurma"
oSTurma:cCaption := STR0145
oSTurma:nLeft := 504
oSTurma:nTop := 60
oSTurma:nWidth := 30
oSTurma:nHeight := 17
oSTurma:lShowHint := .F.
oSTurma:lReadOnly := .F.
oSTurma:Align := 0
oSTurma:lVisibleControl := .T.
oSTurma:lWordWrap := .F.
oSTurma:lTransparent := .F.

oGTurma := TGET():Create(oDlg)
oGTurma:cName := "oGTurma"
oGTurma:nLeft := 538
oGTurma:nTop := 59
oGTurma:nWidth := 37
oGTurma:nHeight := 21
oGTurma:lShowHint := .F.
oGTurma:lReadOnly := .F.
oGTurma:Align := 0
oGTurma:lVisibleControl := .T.
oGTurma:lPassword := .F.
oGTurma:lHasButton := .F.
oGTurma:bSetGet := {|u| If(PCount()>0,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA"):=u,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA")) }
oGTurma:cVariable := "cTurma"
oGTurma:Picture := PesqPict("JBE","JBE_TURMA")
oGTurma:bWhen := {|| .F. }

oGrpJHT := TGROUP():Create(oDlg)
oGrpJHT:cName := "oGrpJHT"
oGrpJHT:cCaption := iif(!lRequerim,STR0146,STR0280) //"Hist๓rico de Solita็๕es - Requerimento"
oGrpJHT:nLeft := 4
oGrpJHT:nTop := 118
oGrpJHT:nWidth := 308
oGrpJHT:nHeight := 223
oGrpJHT:lShowHint := .F.
oGrpJHT:lReadOnly := .F.
oGrpJHT:Align := 0
oGrpJHT:lVisibleControl := .T.

oGrpDetalhamento := TGROUP():Create(oDlg)
oGrpDetalhamento:cName := "oGrpDetalhamento"
oGrpDetalhamento:cCaption := iif(!lRequerim,STR0147,STR0281) //"Detalhamento por Solicita็ใo - Fluxo"
oGrpDetalhamento:nLeft := 314
oGrpDetalhamento:nTop := 118
oGrpDetalhamento:nWidth := 324
oGrpDetalhamento:nHeight := 223
oGrpDetalhamento:lShowHint := .F.
oGrpDetalhamento:lReadOnly := .F.
oGrpDetalhamento:Align := 0
oGrpDetalhamento:lVisibleControl := .T.

oSTurno := TSAY():Create(oDlg)
oSTurno:cName := "oSTurno"
oSTurno:cCaption := STR0148
oSTurno:nLeft := 10
oSTurno:nTop := 84
oSTurno:nWidth := 47
oSTurno:nHeight := 17
oSTurno:lShowHint := .F.
oSTurno:lReadOnly := .F.
oSTurno:Align := 0
oSTurno:lVisibleControl := .T.
oSTurno:lWordWrap := .F.
oSTurno:lTransparent := .F.

// Sele็ใo de Turnos
Aadd( aTurno, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_TURNO")+" - "+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_TURNO"),.F.))
oComTurno := TCOMBOBOX():Create(oDlg)
oComTurno:cName := "oComTurno"
oComTurno:nLeft := 64
oComTurno:nTop := 82
oComTurno:nWidth := 171
oComTurno:nHeight := 21
oComTurno:lShowHint := .F.
oComTurno:lReadOnly := .F.
oComTurno:Align := 0
oComTurno:lVisibleControl := .T.
oComTurno:nAt := 0
oComTurno:cVariable := "cTurno"
oComTurno:bSetGet := {|u| If(PCount()>0, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JAH_TURNO"):=u, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JAH_TURNO")) }
oComTurno:aItems := aTurno
oComTurno:nAt := 1
oComTurno:bWhen := {|| .F. }

oSUnidade := TSAY():Create(oDlg)
oSUnidade:cName := "oSUnidade"
oSUnidade:cCaption := STR0149
oSUnidade:nLeft := 238
oSUnidade:nTop := 84
oSUnidade:nWidth := 48
oSUnidade:nHeight := 17
oSUnidade:lShowHint := .F.
oSUnidade:lReadOnly := .F.
oSUnidade:Align := 0
oSUnidade:lVisibleControl := .T.
oSUnidade:lWordWrap := .F.
oSUnidade:lTransparent := .F.

// Sele็ใo de Unidade
Aadd( aUnidade, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_UNIDAD")+" - "+Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_UNIDAD"),"JA3_DESLOC"))
oComUnidade := TCOMBOBOX():Create(oDlg)
oComUnidade:cName := "oComUnidade"
oComUnidade:nLeft := 282
oComUnidade:nTop := 82
oComUnidade:nWidth := 231
oComUnidade:nHeight := 21
oComUnidade:lShowHint := .F.
oComUnidade:lReadOnly := .F.
oComUnidade:Align := 0
oComUnidade:lVisibleControl := .T.
oComUnidade:nAt := 0
oComUnidade:cVariable := "cUnidade"
oComUnidade:bSetGet := {|u| If(PCount()>0, cUnidade:=u, cUnidade) }
oComUnidade:aItems := aUnidade
oComUnidade:nAt := 1
oComUnidade:bWhen := {|| .F. }  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe chamada nใo foi efetuada pela rotina de Logs padrใo.Nใo Requerimentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRequerim
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a ListBox com Hist๓rico de Opera๕es efetuadas .                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 066,004 LISTBOX oListJHT VAR cListJHT Fields HEADER;
	ACVerSX3C("JHT_NUM"),;
	ACVerSX3C("JHT_TIPO"),;
	ACVerSX3C("JHT_CODCUR"),;
	ACVerSX3C("JHT_PERLET"),;
	ACVerSX3C("JHT_HABILI"),;
	ACVerSX3C("JHT_TURMA"),;
	ACVerSX3C("JHT_DATA"),;
	ACVerSX3C("JHT_HORA"),;
	ACVerSX3C("JHT_USER"),;
	ACVerSX3C("JHT_BEATIV"),;
	ACVerSX3C("JHT_BESITU"),;
	ACVerSX3C("JHT_BETIPO") SIZE 150,100 OF oDlg PIXEL
	
	oListJHT:SetArray(aListJHT)
	oListJHT:bLine := { || { aListJHT[oListJHT:nAt,01]	,;
	aListJHT[oListJHT:nAt,02],;
	aListJHT[oListJHT:nAt,03],;
	aListJHT[oListJHT:nAt,04],;
	aListJHT[oListJHT:nAt,05],;
	aListJHT[oListJHT:nAt,06],;
	aListJHT[oListJHT:nAt,07],;
	aListJHT[oListJHT:nAt,08],;
	aListJHT[oListJHT:nAt,09],;
	aListJHT[oListJHT:nAt,10],;
	aListJHT[oListJHT:nAt,11],;
	aListJHT[oListJHT:nAt,12] }}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a ListBox com o Detalhamento do Hist๓rico de Opera๕es efetuadas .   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 066,159 LISTBOX oListJHU VAR cListJHU Fields HEADER;
	ACVerSX3C("JHU_NUM"),;
	ACVerSX3C("JHU_CODDIS"),;
	ACVerSX3C("JHU_C7SITD"),;
	ACVerSX3C("JHU_C7SITU"),;
	STR0219,; //"Desc.Componente"
	STR0259,; //"Nota Ant."
	STR0260,; //"Falta Ant"
	STR0261,; //"Tipo Nota"
	STR0262 SIZE 155,100 OF oDlg PIXEL //"Tipo Falta"
	
	aAdd( aListJHU, {"","","","","","","","",""} )
	oListJHU:SetArray(aListJHU)
	oListJHU:bLine := { || { aListJHU[oListJHU:nAt,01]	,;
	aListJHU[oListJHU:nAt,02],;
	aListJHU[oListJHU:nAt,03],;
	aListJHU[oListJHU:nAt,04],;
	aListJHU[oListJHU:nAt,05],;
	aListJHU[oListJHU:nAt,06],;
	aListJHU[oListJHU:nAt,07],;
	aListJHU[oListJHU:nAt,08],;
	aListJHU[oListJHU:nAt,09]}}    	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista todas opera็๕es existentes no curso perํodo letivo turma, para o aluno em questใoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACListOper( cNumRA,cCurVigen,cPerLet,cTurma, @aListJHT, @oListJHT, @aListJHU, @oListJHU, .F., lVisualiza )
	
else // Nos casos onde a chamada ้ para a rotina de Log de Requerimentos
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a ListBox com Hist๓rico de Opera๕es efetuadas .                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 066,004 LISTBOX oListJHS VAR cListJHS Fields HEADER;
	ACVerSX3C("JHS_NUM"),; 
	ACVerSX3C("JHS_NREQUE"),;
	ACVerSX3C("JHS_DESC"),;
	ACVerSX3C("JHS_VERSAO"),;
	ACVerSX3C("JHS_TIPSOL"),;	
	ACVerSX3C("JHS_DATA"),;
	ACVerSX3C("JHS_HORA"),;
	ACVerSX3C("JHS_USERLO"),;
	ACVerSX3C("JHS_QUANT"),;
	ACVerSX3C("JHS_STATUS"),;
	ACVerSX3C("JHS_TPOPER") SIZE 150,100 OF oDlg PIXEL
	
	aAdd( aListJHS, {"","","","","","","","","","",""} )
	oListJHS:SetArray(aListJHS)
	oListJHS:bLine := { || { aListJHS[oListJHS:nAt,01]	,;
	aListJHS[oListJHS:nAt,02],;
	aListJHS[oListJHS:nAt,03],;
	aListJHS[oListJHS:nAt,04],;
	aListJHS[oListJHS:nAt,05],;
	aListJHS[oListJHS:nAt,06],;
	aListJHS[oListJHS:nAt,07],;
	aListJHS[oListJHS:nAt,08],;
	aListJHS[oListJHS:nAt,09],;
	aListJHS[oListJHS:nAt,10],;
	aListJHS[oListJHS:nAt,11]}}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a ListBox com o Detalhamento do Hist๓rico de Opera๕es efetuadas .   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 066,159 LISTBOX oListJHR VAR cListJHR Fields HEADER;
	ACVerSX3C("JHR_NUM"),;
	ACVerSX3C("JHR_ORDEM"),;
	ACVerSX3C("JHR_CODDEP"),;
	"Descri็ใo",;
	ACVerSX3C("JHR_DTENT"),;
	ACVerSX3C("JHR_HRENT"),; 
	ACVerSX3C("JHR_DTSAI"),;
	ACVerSX3C("JHR_HRSAI"),;
	ACVerSX3C("JHR_STATUS"),;
	ACVerSX3C("JHR_PROTOC") SIZE 155,100 OF oDlg PIXEL
	
	aAdd( aListJHR, {"","","","","","","","","",""} )
	oListJHR:SetArray(aListJHR)
	oListJHR:bLine := { || { aListJHR[oListJHR:nAt,01]	,;
	aListJHR[oListJHR:nAt,02],;
	aListJHR[oListJHR:nAt,03],;
	aListJHR[oListJHR:nAt,04],;
	aListJHR[oListJHR:nAt,05],;
	aListJHR[oListJHR:nAt,06],;
	aListJHR[oListJHR:nAt,07],;
	aListJHR[oListJHR:nAt,08],;
	aListJHR[oListJHR:nAt,09],;
	aListJHR[oListJHR:nAt,10]}} 	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista todas opera็๕es existentes no curso perํodo letivo turma, para o aluno em questใoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACListOper( cNumRA,cCurVigen,cPerLet,cTurma, aListJHT, oListJHT, aListJHU, oListJHU, lRequerim, lVisualiza )
endif

oDlg:bInit := {|| EnchoiceBar(oDlg, { || oDlg:End() }, { || oDlg:End() }) }
oDlg:Activate()
RestArea(aArea)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVerSX3C บAutor  ณDenis D. Almeida    บ Data ณ  28/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPega Descri็ใo do Campo Existente no SX3                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educaional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                       
Static Function ACVerSX3C( cCampo )

Local cDescri := ""

dbSelectArea( "SX3" )
dbSetOrder( 2 )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Pega Valor existente na variavel cCampo para posterior Montagem de Telaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( cCampo ) ) 
   cDescri := SX3->X3_TITULO
endif

Return cDescri

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACListOperบAutor  ณDenis D. Almeida    บ Data ณ  07/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista todas opera็๕es disponํveis conforme filtro parassado บฑฑ
ฑฑบ          ณpelo parโmetro                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACListOper( cNumra, cCurVigen, cPeriod, cTurma, aListJHT, oListJHT, aListJHU, oListJHU, lRequerim, lVisualiza )

Local lRet  	:= .T.
Local cType 	:= ""
Local aSx3Box 	:= RetSx3Box( Posicione("SX3", 2, "JBE_ATIVO", "X3CBox()" ),,, 1 )
Local aSx3Box2 	:= RetSx3Box( Posicione("SX3", 2, "JBE_SITUAC", "X3CBox()" ),,, 1 )  
Local aSx3Box3 	:= RetSx3Box( Posicione("SX3", 2, "JBH_STATUS", "X3CBox()" ),,, 1 )
Local cDescAt   := ""
Local cDescSt   := "" 
Local cDescJBH  := ""
Local bFiltro   := {|| .T. }

Default lRequerim := .F.

if !lRequerim
if Alltrim(cCurVigen) == "-" 
    cCurVigen := StrTran(cCurVigen,"-","")
endif

JHT->( dbSetOrder(2) )
JHT->( dbSeek(xFilial("JHT")+Alltrim(cNumRA) ))

aListJHT := {}
while JHT->( !eof() .and. JHT_FILIAL+Alltrim(JHT_NUMRA) == xFilial("JHT")+Alltrim(cNumRA) )
	Do Case
		Case JHT->JHT_TIPO == "201"
			cType := STR0122
		Case JHT->JHT_TIPO == "202"
			cType := STR0123
		Case JHT->JHT_TIPO == "203"
			cType := STR0124
		Case JHT->JHT_TIPO == "204"
			cType := STR0125
		Case JHT->JHT_TIPO == "301"
			cType := STR0126
		Case JHT->JHT_TIPO == "302"
			cType := STR0127
		Case JHT->JHT_TIPO == "303"
			cType := STR0128
		Case JHT->JHT_TIPO == "304"
			cType := STR0129
		Case JHT->JHT_TIPO == "305"
			cType := STR0224 //"Rabertura de Matricula"
		Case JHT->JHT_TIPO == "307"
			cType := STR0225				 //"Manuten็ใo Anแlise"
			Case JHT->JHT_TIPO == "308"
				cType := STR0263 //"Aloca็ใo"
			Case JHT->JHT_TIPO == "309"
				cType := STR0264 //"Notas"
			Case JHT->JHT_TIPO == "310"
				cType := STR0265 //"Matricula"
			Case JHT->JHT_TIPO == "311"
				cType := STR0266 //"Financeiro"
			Case JHT->JHT_TIPO == "312"
				cType := STR0267 //"Faltas"
			Case JHT->JHT_TIPO == "313"
				cType := STR0268 //"Requerimentos"
	EndCase
	cDescAt    := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = JHT->JHT_BEATIV } )][3] ))	// Ativo.
	cDescSt    := Upper(AllTrim( aSx3Box2[Ascan( aSx3Box2, { |aBox| aBox[2] = JHT->JHT_BESITU } )][3] ))	// descricao da situacao.	
	
	Aadd( aListJHT, { JHT->JHT_NUM,;
	cType,;
	Posicione("JAH",1,xFilial("JAH")+JHT->JHT_CODCUR,"JAH_DESC"),;
	JHT->JHT_PERLET,;
	JHT->JHT_HABILI,;
	JHT->JHT_TURMA,;
	JHT->JHT_DATA,;
	JHT->JHT_HORA,;
	JHT->JHT_USER,;
	Lower(cDescAt),;
	Lower(cDescSt),;
	Tabela("FW",JHT->JHT_BETIPO,.F.) } )
	JHT->( dbSkip() )	
end
aListJHT := aSort( aListJHT,,, { |x,y| x[1] > y[1] } )

if Len(aListJHT) > 0
     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	 //ณChama a fun็ใo recursivamente - chamada pela primeira vezณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ACFilDetal(aListJHT[oListJHT:nAt][1],cNumRA,Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),lRequerim)
	
	oListJHT:SetArray(aListJHT) 
	oListJHT:bChange   := {|| ACFilDetal(aListJHT[oListJHT:nAt][1],cNumRA,Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),lRequerim) }
	oListJHT:blDblClick := { || if(!lVisualiza,ACRollBack( aListJHT[oListJHT:nAt][1], .T. ),Aviso(STR0191,STR0282,{"OK"})) } //"Aviso"###"Nao ้ permitido o Estorno de Opera็๕es pois sua permissใo somente ้ de Visualiza็ใo !"
	oListJHT:bLine := { || { aListJHT[oListJHT:nAt,01]	,;
	aListJHT[oListJHT:nAt,02],;
	aListJHT[oListJHT:nAt,03],;
	aListJHT[oListJHT:nAt,04],;
	aListJHT[oListJHT:nAt,05],;
	aListJHT[oListJHT:nAt,06],;
	aListJHT[oListJHT:nAt,07],;
	aListJHT[oListJHT:nAt,08],;
	aListJHT[oListJHT:nAt,09],;
	aListJHT[oListJHT:nAt,10],;
	aListJHT[oListJHT:nAt,11],;
	aListJHT[oListJHT:nAt,12] }}
	oListJHT:Refresh()
else
	aAdd( aListJHT, {"","","","","","","","","","","",""} )
	oListJHT:SetArray(aListJHT)
	oListJHT:bLine := { || { aListJHT[oListJHT:nAt,01]	,;
	aListJHT[oListJHT:nAt,02],;
	aListJHT[oListJHT:nAt,03],;
	aListJHT[oListJHT:nAt,04],;
	aListJHT[oListJHT:nAt,05],;
	aListJHT[oListJHT:nAt,06],;
	aListJHT[oListJHT:nAt,07],;
	aListJHT[oListJHT:nAt,08],;
	aListJHT[oListJHT:nAt,09],;
	aListJHT[oListJHT:nAt,10],;
	aListJHT[oListJHT:nAt,11],;
	aListJHT[oListJHT:nAt,12] }}
	oListJHT:Refresh()
endif
else
	JHS->( dbSetOrder(2) )
	JHS->( dbSeek(xFilial("JHS")+Alltrim(cNumRA) ))
	
	aListJHS := {}
	while JHS->( !eof() .and. JHS_FILIAL+Alltrim(JHS_CODIDE) == xFilial("JHS")+Alltrim(cNumRA) )
	    Do Case
	    	Case JHS->JHS_TIPSOL == "1"
	    		cType := STR0269 //"Funcionario"
	    	Case JHS->JHS_TIPSOL == "2"
	    		cType := STR0142 //"Aluno"
	    	Case JHS->JHS_TIPSOL == "3"
	    		cType := STR0270 //"Cadidato"
	    	Case JHS->JHS_TIPSOL == "4"
	    		cType := STR0233 //"Externo"
	    EndCase 	    
	    cDescJBH := AllTrim( aSx3Box3[Ascan( aSx3Box3, { |aBox| aBox[2] = JHS->JHS_STATUS } )][3] )
	    
		Aadd( aListJHS, { JHS->JHS_NUM,;
		JHS->JHS_NREQUE,;		
		Posicione("JBF",1,xFilial("JBF")+JHS->JHS_TIPO,"JBF_DESC"),;
		JHS->JHS_VERSAO,;
		cType,;		
		JHS->JHS_DATA,;
		JHS->JHS_HORA,;
		JHS->JHS_USERLO,;
		JHS->JHS_QUANT,;
		cDescJBH,;		
		JHS->JHS_TPOPER } )
		JHS->( dbSkip() )
	end
	aListJHS := aSort( aListJHS,,, { |x,y| x[1]+x[2] > y[1]+y[2] } )
	if Len(aListJHS) > 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณChama a fun็ใo recursivamente - chamada pela primeira vezณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ACFilDetal(aListJHS[oListJHS:nAt][1],cNumRA,Space(Tamsx3("JBE_CODCUR")[1]),lRequerim)		
		oListJHS:SetArray(aListJHS)
		oListJHS:bChange   := {|| ACFilDetal(aListJHS[oListJHS:nAt][1],cNumRA,Space(Tamsx3("JBE_CODCUR")[1]),lRequerim ) }		
		oListJHS:bLine := { || { aListJHS[oListJHS:nAt,01]	,;
		aListJHS[oListJHS:nAt,02],;
		aListJHS[oListJHS:nAt,03],;
		aListJHS[oListJHS:nAt,04],;
		aListJHS[oListJHS:nAt,05],;
		aListJHS[oListJHS:nAt,06],;
		aListJHS[oListJHS:nAt,07],;
		aListJHS[oListJHS:nAt,08],;
		aListJHS[oListJHS:nAt,09],;
		aListJHS[oListJHS:nAt,10],;
		aListJHS[oListJHS:nAt,11]}}
		oListJHS:Refresh()
	else
		aAdd( aListJHS, {"","","","","","","","","","",""} )
		oListJHS:SetArray(aListJHS)
		oListJHS:bLine := { || { aListJHS[oListJHS:nAt,01]	,;
		aListJHS[oListJHS:nAt,02],;
		aListJHS[oListJHS:nAt,03],;
		aListJHS[oListJHS:nAt,04],;
		aListJHS[oListJHS:nAt,05],;
		aListJHS[oListJHS:nAt,06],;
		aListJHS[oListJHS:nAt,07],;
		aListJHS[oListJHS:nAt,08],;
		aListJHS[oListJHS:nAt,09],;
		aListJHS[oListJHS:nAt,10],;
		aListJHS[oListJHS:nAt,11]}}
		oListJHS:Refresh()
	endif
endif

Return lRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACFilDetalบAutor  ณDenis D. Almeida    บ Data ณ  07/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra detalhamento referente ao Historico de Operacoes     บฑฑ
ฑฑบ          ณJHT e JHU                                                   บฑฑ
ฑฑบ          ณDispensas Trancamentos Desistencias et...                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACFilDetal( cControle,cNumRA,cCursoV,lReq)

Local lRet 		:= .T.
Local aSx3Box 	:= RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local cDescSt   := ""
Local cCursoVig := Posicione("JHT",1,xFilial("JHT")+cControle,"JHT_CODCUR")
Local cManuten  := ""
Local aSx3Box4 	:= RetSx3Box( Posicione("SX3", 2, "JBI_STATUS", "X3CBox()" ),,, 1 )
Local cDescJBI  := ""                          
Local lExistJI3 := TCCanOpen(RetSqlName("JI3"))  

Default lReq     := .F.
//Nos casos onde a chamada da fun็ใo nใo ้ efetuada pela rotina de Requerimentos
if !lReq
	//Gera manuten็ใo do Aluno
	cManuten := ""
	
if lExistJI3
   dbSelectArea("JI3")
endif

JHU->( dbSetOrder(1) )
JHU->( dbSeek(xFilial("JHU")+cControle ))

aListJHU := {}
while JHU->( !eof() .and. JHU_FILIAL+JHU_NUM == xFilial("JHU")+cControle  )
	cDescSt    := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = JHU->JHU_C7SITU } )][3] ))
	aAdd( aListJHU, { JHU->JHU_NUM,;
	Posicione("JAE",1,xFilial("JAE")+JHU->JHU_CODDIS,"JAE_DESC"),;
	Lower(Tabela("F3",JHU->JHU_C7SITD,.F.)),;
	Lower(cDescSt),;
		Iif(lExistJI3,Posicione("JI3",2,xFilial("JI3")+cCursoVig+JHU->JHU_COMP,"JI3_DESC"),""),;
		iif(JHU->(FieldPos("JHU_NOTANT")) > 0,JHU->JHU_NOTANT,0),;
		iif(JHU->(FieldPos("JHU_FALANT")) > 0,JHU->JHU_FALANT,0),;
		iif(JHU->(FieldPos("JHU_TPNOTA")) > 0,JHU->JHU_TPNOTA,""),;
		iif(JHU->(FieldPos("JHU_TPFALT")) > 0,JHU->JHU_TPFALT,"")} )
	JHU->( dbSkip() )
end

if Len(aListJHU) > 0
	oListJHU:SetArray(aListJHU)
	oListJHU:bLine := { || { aListJHU[oListJHU:nAt,01]	,;
	aListJHU[oListJHU:nAt,02],;
	aListJHU[oListJHU:nAt,03],;
	aListJHU[oListJHU:nAt,04],; 
		aListJHU[oListJHU:nAt,05],;
		aListJHU[oListJHU:nAt,06],;
		aListJHU[oListJHU:nAt,07],;
		aListJHU[oListJHU:nAt,08],;
		aListJHU[oListJHU:nAt,09]}}
	oListJHU:Refresh()
else
		Aadd( aListJHU, {"","","","","","","","",""} )
		oListJHU:SetArray(aListJHU)
		oListJHU:bLine := { || { aListJHU[oListJHU:nAt,01]	,;
		aListJHU[oListJHU:nAt,02],;
		aListJHU[oListJHU:nAt,03],;
		aListJHU[oListJHU:nAt,04],;
		aListJHU[oListJHU:nAt,05],;
		aListJHU[oListJHU:nAt,06],;
		aListJHU[oListJHU:nAt,07],;
		aListJHU[oListJHU:nAt,08],;
		aListJHU[oListJHU:nAt,09] }}
	oListJHU:Refresh()
endif
else //Caso as chamadas sejam efetuadas pela rotina de Log de Requerimento   
	JHR->( dbSetOrder(1) )
	JHR->( dbSeek(xFilial("JHR")+cControle ))	
	aListJHR := {}
	while JHR->( !eof() .and. JHR_FILIAL+JHR_NUM == xFilial("JHR")+cControle  )	
		Do Case
			Case Alltrim(JHR->JHR_PROTOC) == "N"
				cManuten := STR0271 //"Nใo Sofreu Manuten็ใo"
			Case Alltrim(JHR->JHR_PROTOC) == "S"
				cManuten := STR0272 //"Sofreu Manuten็ใo"
		EndCase			
		cDescJBI := AllTrim( aSx3Box4[Ascan( aSx3Box4, { |aBox| aBox[2] = JHR->JHR_STATUS } )][3] )
		
		aAdd( aListJHR, { JHR->JHR_NUM,;
		JHR->JHR_ORDEM,;
		JHR->JHR_CODDEP,; 
		Posicione("JBJ",1,xFilial("JBJ")+JHR->JHR_CODDEP,"JBJ_DESC"),;
		JHR->JHR_DTENT,;
		JHR->JHR_HRENT,;
		JHR->JHR_DTSAI,;
		JHR->JHR_HRSAI,;
		cDescJBI,;
		cManuten } )
		JHR->( dbSkip() )
	end
	
	if Len(aListJHR) > 0
		oListJHR:SetArray(aListJHR)
		oListJHR:bLine := { || { aListJHR[oListJHR:nAt,01]	,;
		aListJHR[oListJHR:nAt,02],;
		aListJHR[oListJHR:nAt,03],;
		aListJHR[oListJHR:nAt,04],;
		aListJHR[oListJHR:nAt,05],;
		aListJHR[oListJHR:nAt,06],;
		aListJHR[oListJHR:nAt,07],;
		aListJHR[oListJHR:nAt,08],;
		aListJHR[oListJHR:nAt,09],;
		aListJHR[oListJHR:nAt,10]}}
		oListJHR:Refresh()
	else
		Aadd( aListJHR, {"","","","","","","","","",""} )
		oListJHR:SetArray(aListJHR)
		oListJHR:bLine := { || { aListJHR[oListJHR:nAt,01]	,;
		aListJHR[oListJHR:nAt,02],;
		aListJHR[oListJHR:nAt,03],;
		aListJHR[oListJHR:nAt,04],;
		aListJHR[oListJHR:nAt,05],;
		aListJHR[oListJHR:nAt,06],;
		aListJHR[oListJHR:nAt,07],;
		aListJHR[oListJHR:nAt,08],;
		aListJHR[oListJHR:nAt,09],;
		aListJHR[oListJHR:nAt,10] }}
		oListJHR:Refresh()
	endif
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACImgLoad ณ Autor ณ Fabio F. Pessoa		 ณ Data ณ28/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Monta janela com uma imagem lida a partir de um campo      ณฑฑ
ฑฑณ          ณ indicado.                                                  ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ E necessario que ao chamar essa funcao voce esteja         ณฑฑ
ฑฑณ          ณ posicionado no registro que deseja promover a alteracao.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACImgLoad(ExpC1, ExpC2, ExpL1, ExpC3)                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 := cAlias   -> Alias que o campo pertence			  ณฑฑ
ฑฑณ          ณ ExpC2 := cCampo   -> Campo que contem o nome da imagem	  ณฑฑ
ฑฑณ          ณ ExpL1 := lGrava   -> Define se o campo sera gravado por    ณฑฑ
ฑฑณ          ณ                      essa funcao                           ณฑฑ
ฑฑณ          ณ ExpC3 := cDescAux -> Permite completar o titulo da tela comณฑฑ
ฑฑณ          ณ                      alguma outra informacao               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ oImage:cBmpFile -> Permite colocar o titulo da tela        ณฑฑ
ฑฑณ          ณ                    adequado ao contexto                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional e Gestao de Acervos                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACImgLoad(cAlias, cCampo, lGrava, cDescAux)
Local oDlgFoto								// Objeto do form
Local oImage								// Objeto da imagem
Local oScrollBox							// Objeto ScrollBox
Local cRet			:= ""					// Nome da imagem mainupada e/ou gravada no repositorio

Default cAlias		:= "JA2"				// Cadastro de alunos - Alias do GE que contem o campo foto do aluno
Default cCampo		:= "JA2_BITMAP"			// Campo do GE que contem a foto do aluno
Default lGrava 		:= .T. 					// Essa funcao deve gravar a manipulacao da imagem
Default cDescAux 	:= STR0043 				// Descricao auxiliar - Foto - Permite colocar o titulo da tela adequado ao contexto

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao da existencia do campo											ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If &(cAlias)->( FieldPos(cCampo) ) <= 0
                                                                                         
	// STR0030 Atencao
	// STR0056 + STR057 Para utilizacao dessa funcionalidade e necessario criar o campo xxx no arquivo yyy
	MsgAlert(STR0056 + cCampo + STR0057 + cAlias, STR0030)
	Return cRet
	
EndIf

DEFINE MSDIALOG oDlgFoto FROM 12,40 TO 30,90 TITLE cDescAux

	@ 00,00 SCROLLBOX oScrollBox SIZE ((oDlgFoto:nHeight /2) - 80), ((oDlgFoto:nWidth/2) - 190) OF oDlgFoto VERTICAL HORIZONTAL BORDER
	oScrollBox:Align := CONTROL_ALIGN_ALLCLIENT
	                                       
	@ 00,00 REPOSITORY oImage SIZE 100,80 OF oScrollBox PIXEL NOBORDER
	oImage:blClicked	:= { || ACImgPopUp( oDlgFoto, oImage, cAlias, cCampo, lGrava ), cRet := oImage:cBmpFile }
	oImage:lStretch 	:= .T.
	oImage:lAutosize	:= .T.
	
ACTIVATE MSDIALOG oDlgFoto ON INIT ( ShowBitmap( oImage, &(cAlias+ "->" + cCampo), _IMAGEDEF ) )
                    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna o nome da imagem manipulada e/ou gravada no repositorio             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACImgPopUp  ณAutor ณ Fabio F. Pessoa		 ณ Data ณ28/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Monta o menu para troca da imagem						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACImgPopUp(ExpO1, ExpO2, ExpC1, ExpC2, ExpL1)         	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpO1 := oDlg   -> Dialog que contem a foto 				  ณฑฑ
ฑฑณ          ณ ExpO2 := oImage -> Objeto que contem a imagem			  ณฑฑ
ฑฑณ          ณ ExpC1 := cAlias -> Alias que o campo pertence			  ณฑฑ
ฑฑณ          ณ ExpC2 := cCampo -> Campo que contem/contera o nome da      ณฑฑ
ฑฑณ          ณ                    imagem.                                 ณฑฑ
ฑฑณ          ณ ExpL1 := lGrava -> Define se o campo com a imagem sera     ณฑฑ
ฑฑณ          ณ                    gravado apos ser manipulado             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional e Gestao de Acervos                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACImgPopUp(oDlg, oImage, cAlias, cCampo, lGrava)
Local oMenu 						             												// Objeto do menu
Local aMenu				:= {}																	// Array contendo as opcoes de menu
Local nFor				:= 0							  										// Contador
Local lDisabledRemove 	:= IIf(!Empty(oImage:cBmpFile).And.oImage:cBmpFile<>_IMAGEDEF,.T.,.F.)	// Desabilita a opcao de remover imagem se nao tiver imagem
Local lStretch          := IIf(oImage:lStretch,.T.,.F.)											// Stretch habilitado ou desabilitado
               
// STR0045 Alterar Imagem...
// STR0046 Remover Imagem
// STR0054 Padrao
// STR0055 Redimensiona
aAdd( aMenu, { STR0045                        , {|| ACImgIns  (oImage, cAlias   , cCampo, lGrava) }, "BMP_DOCUMENTOS", "AAA", .T.            } )
aAdd( aMenu, { STR0046                        , {|| ACImgRemov(oImage, cAlias   , cCampo, lGrava) }, "BMP_DOCUMENTOS", "BBB", lDisabledRemove} )
aAdd( aMenu, { IIf(lStretch, STR0054, STR0055), {|| ACImgStret(oImage, @lStretch                ) }, "BMP_DOCUMENTOS", "CCC", lDisabledRemove} )

MENU oMenu POPUP

	For nFor:= 1 To Len(aMenu)
	
	        MenuAddItem(              ;
                       aMenu[nFor, 1],;
                           /*<cMsg>*/,;
                      /*<.checked.>*/,;
	                   aMenu[nFor, 5],;
	                /*aMenu[nFor,2]*/,;
	                   /*<cBmpFile>*/,;
	                   aMenu[nFor, 3],;
                                oMenu,;
	                   aMenu[nFor, 2],;
	                     /*<nState>*/,;
	                   /*<nVirtKey>*/,;
	                     /*<.help.>*/,;
	                    /*<nHelpId>*/,;
	                  /*[<{uWhen}>]*/,;
	                    /*<.break.>*/,;
	                   )

	Next nFor

ENDMENU

ACTIVATE POPUP oMenu AT oDlg:nWidth+50, oDlg:nTop+200

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ   ACImgIns  ณAutor ณ Fabio F. Pessoa		 ณ Data ณ28/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Vincula uma imagem ao objeto e grava-o no repositorio de	  ณฑฑ
ฑฑณ          ณ imagens.                                                   ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ Dependendo do valor do parametro logico, grava no alias.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACImgIns(ExpO1, ExpC1, ExpC2, ExpL1)                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpO1 := oImage -> Objeto que deve ter a imagem atualizada ณฑฑ
ฑฑณ          ณ ExpC1 := cAlias -> Alias que o campo pertence			  ณฑฑ
ฑฑณ          ณ ExpC2 := cCampo -> Campo que contem/contera o nome da      ณฑฑ
ฑฑณ          ณ                    imagem.                                 ณฑฑ
ฑฑณ          ณ ExpL1 := lGrava -> Define se o campo com o nome da imagem  ณฑฑ
ฑฑณ          ณ                    sera gravado apos ser manipulado        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional e Gestao de Acervos                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACImgIns(oImage, cAlias, cCampo, lGrava)
Local nMaskDef		:= 2 							// Mascara JPEG como default
Local cDirAtu		:= ""                           // Diretoria atual
Local cFile 		:= ""							// path + arquivo
Local lInsertImage	:= .T.							// Foi concluida a insercao da imagem?
Local lRet 	 		:= .T.							// Retorno da funcao
Local cDrive		:= Space(255)					// Drive onde esta o arquivo
Local cDir	 	    := Space(255)					// Diretorio onde esta o arquivo
Local cMask 		:= STR0048 + "(*.BMP) |*.bmp|" + STR0049 + "(*.JPG) |*.jpg|"	// Arquivos Bitmap + Formato de intercโmbio de arquivos JPEG

cFile := cGetFile( cMask, STR0047, @nMaskDef, cDirAtu, .T., )		// Selecione arquivo...

If Empty(cFile)
	lRet := .F.
Else

	SplitPath(cFile, @cDrive, @cDir) 			// Quebra o path em partes (diretorio, drive etc)
	cDirAtu := Alltrim(cDrive) + Alltrim(cDir)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se for no servidor acrescenta a string SERVIDOR								ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If IsFileServer( cDirAtu )
		cDirAtu := STR0044 + cDirAtu   			// SERVIDOR
	EndIf

	cFile := oImage:InsertBmp(cFile,, @lInsertImage)
	If !Empty(cFile)
	
		oImage:LoadBmp(cFile)
		oImage:Refresh()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Avalia se essa funcao deve gravar o campo com o nome dessa imagem inserida  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lGrava
			RecLock(cAlias, .F.)
			&(cCampo) := cFile
			MsUnlock()
		EndIf
		
	EndIf
	
EndIf

Return lRet
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACImgRemov  ณAutor ณ Fabio F. Pessoa		 ณ Data ณ28/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Desvincula uma imagem do objeto e exclui, dependendo da 	  ณฑฑ
ฑฑณ          ณ escolha do usuario a imagem do repositorio.                ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ Dependendo do valor do parametro logico, grava no alias    ณฑฑ
ฑฑณ          ณ indicado o valor branco no campo.						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACImgRemov(ExpO1, ExpC1, ExpC2, ExpL1)                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpO1 := oImage -> Objeto que deve ter a imagem atualizada ณฑฑ
ฑฑณ          ณ ExpC1 := cAlias -> Alias que o campo pertence			  ณฑฑ
ฑฑณ          ณ ExpC2 := cCampo -> Campo que contem/contera o nome da      ณฑฑ
ฑฑณ          ณ                    imagem.                                 ณฑฑ
ฑฑณ          ณ ExpL1 := lGrava -> Define se o campo com a imagem sera     ณฑฑ
ฑฑณ          ณ                    gravado apos ser manipulado             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional e Gestao de Acervos                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACImgRemov(oImage, cAlias, cCampo, lGrava)
Local cFile	:= oImage:cBmpFile					// Nome da imagem atual

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seleciona uma imagem simulando nenhuma selecao                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oImage:LoadBmp(_IMAGEDEF)
oImage:Refresh()        

// STR0030 Atencao
// STR0050 Deseja realmente apagar a foto 
// STR0051  do repositorio de imagens?
// STR0052 Atualizando o repositorio de imagens
// STR0053 Aguarde
If cFile <> _IMAGEDEF .And. MsgYesNo(STR0050 + cFile + STR0051, STR0030)
	
	oImage:DeleteBmp(cFile)
	oImage:Refresh()
		
	MsgRun(STR0052, STR0053, { || CursorWait(), oImage:Pack(), CursorArrow() } )
		
EndIf

If lGrava
	RecLock(cAlias, .F.)
	&(cCampo) := ""
	MsUnlock()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ  ACImgStret   ณAutor ณ Fabio F. Pessoa     ณ Data ณ29/01/06ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Redimensiona o tamanho da imagem.                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACImgStret(ExpO1, ExpL1)                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpO1 := oImage -> Objeto que deve ter a imagem atualizada ณฑฑ
ฑฑณ          ณ ExpL1 := Indica se havera ou nao o stretch (ajuste) da 	  ณฑฑ
ฑฑณ          ณ          da imagem.                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional e Gestao de Acervos                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACImgStret(oImage, lStretch)

oImage:lStretch := IIf(lStretch, .F., .T.)
lStretch 		:= oImage:lStretch

If oImage:lStretch
	oImage:Align := 5
	oImage:lAutoSize := .F.
Else
	oImage:Align := 0
	oImage:lAutoSize := .T.
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCALCCompบAutor  ณWILKER A VALLADARES บ Data ณ  29/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณArmazena em um array a disciplinas pertencentes a um        บฑฑ
ฑฑบ          ณcomponente                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Numero do RA                                       บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑบ          ณ ExpC3 - Periodo Letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 - Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 - Turma                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - ExpA1[n,1] - Codigo do Componente                  บฑฑ
ฑฑ           ณ         ExpA1[n,2] - Media Calculada (zero-nao calculou)   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบUso       ณ ACAXFUNA.PRW - CALCULO DA MEDIA ACAMEDPAI()                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function ACCALCComp( cNumra, cCodCur, cPerlet, cHabili, cTurma )
Local cQuery      := ""
Local lCumpriu    := .F.
Local aCompNC     := {} // componentes nao cumpriu
Local aComp       := {} // todos os componentes
Local aRet        := {} // retorno da funcao { codigo do componente, media calculada }
Local nInd        := 0  // indice do for
Local cCodAnt     := "" // codigo do componente anterior
Local nMedia      := 0  // media calculada, zero= nao calcula
Local cNomeArq   := "UpdGE04.LOG"
Local nPos		  := 0
Local cComp		  := ""
Local aAreaJAS	  := JAS->( GetArea() )
Local aAreaJC7	  := JC7->( GetArea() )
Local aFilDis 	  := {}
Local cCurPesq 	  := ""
Local cPerPesq 	  := ""
Local cHabPesq 	  := ""
Local cTurPesq 	  := ""
Local cChvAnt     := ""

AcaLogTab( cNomeArq, "ACCalcComp", "Inicio da query", "RA " + cNumRA  )

// inicializa o array aComp's
AADD( aComp,   { "", "", "", "", "", "", "", "", "", "", "" } ) // disciplinas ok
AADD( aCompNC, { "", "", "", "", "", "", "", "", "" } ) // disciplinas nao cumpridas
                                  
cQuery := " SELECT DISTINCT JC7_NUMRA NUMRA, JC7_DISCIP DISCIP, JC7_CODCUR CODCUR, JC7_PERLET PERLET, JC7_HABILI HABILI, JC7_TURMA TURMA, JC7_OUTCUR OUTCUR, JC7_OUTPER OUTPER, JC7_OUTHAB OUTHAB, JC7_OUTTUR OUTTUR "
cQuery += " ,JAS_COMP COMP "
cQuery += " ,(  SELECT COUNT(*) AS CONTA FROM " + RetSqlName("JC7") + " JC7 "
cQuery += "     WHERE JC7_FILIAL = '" + xFilial("JC7") + "'"
cQuery += "     AND JC7_NUMRA = '"+ cNumra + "'"
cQuery += "     AND JC7_CODCUR = JAS_CODCUR "
cQuery += "   	AND JC7_DISCIP = JAS.JAS_CODDIS "  
cQuery += "     AND JC7_SITUAC IN ( '2', '3', '4', '5', '8' ) "  
cQuery += "     AND D_E_L_E_T_ = ' ' "
cQuery += "  ) TOTAL "
cQuery += " FROM " + RetSqlName("JC7") + " JC7, " 
cQuery += "      " + RetSqlName("JAS") + " JAS, "
cQuery += "      " + RetSqlName("JI6") + " JI6  "
cQuery += "  WHERE JC7_FILIAL = '" + xFilial("JC7") + "'"
cQuery += "    AND JC7_FILIAL = JAS_FILIAL "
cQuery += "    AND JC7_FILIAL = JI6_FILIAL "
cQuery += "    AND JC7_NUMRA  = '"+ cNumra + "'"
cQuery += "    AND JC7_CODCUR = JAS_CODCUR "
cQuery += "    AND JC7_PERLET = JAS_PERLET "
cQuery += "    AND JAS_CODCUR = JI6_CODCUR "
cQuery += "    AND JC7_HABILI = JAS_HABILI "
cQuery += "    AND JC7_NUMRA  = JI6_NUMRA  "
cQuery += "    AND JC7_DISCIP = JAS_CODDIS "
cQuery += "    AND JAS_COMP   = JI6_COMP "
cQuery += "    AND JC7.D_E_L_E_T_ =	' ' "
cQuery += "    AND JAS.D_E_L_E_T_ =	' ' "
cQuery += "    AND JI6.D_E_L_E_T_ =	' ' "
cQuery += "  UNION "
cQuery += " SELECT DISTINCT JC7_NUMRA NUMRA, JC7_DISCIP DISCIP, JC7_CODCUR CODCUR, JC7_PERLET PERLET, JC7_HABILI HABILI, JC7_TURMA TURMA, JC7_OUTCUR OUTCUR, JC7_OUTPER OUTPER, JC7_OUTHAB OUTHAB, JC7_OUTTUR OUTTUR "
cQuery += " ,(  SELECT DISTINCT JAS_COMP "
cQuery += "     FROM  " + RetSqlName("JC7") + " JC71, " + RetSqlName("JAS") + " JAS, " + RetSqlName("JI6") + " JI6 "
cQuery += "     WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "     AND JC71.JC7_FILIAL = JAS_FILIAL "
cQuery += "     AND JC71.JC7_FILIAL = JI6_FILIAL "
cQuery += "     AND JC71.JC7_NUMRA  = JC7.JC7_NUMRA "
cQuery += "     AND JC71.JC7_CODCUR = JC7.JC7_CODCUR "
cQuery += "     AND JC71.JC7_PERLET = JC7.JC7_PERLET "
cQuery += "     AND JC71.JC7_HABILI = JC7.JC7_HABILI "
cQuery += "     AND JC71.JC7_TURMA  = JC7.JC7_TURMA "
cQuery += "     AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
cQuery += "     AND JC71.JC7_CURORI = JAS_CODCUR  "
cQuery += "     AND JC71.JC7_PERORI = JAS_PERLET "
cQuery += "     AND JC71.JC7_HABORI = JAS_HABILI "
cQuery += "     AND JC71.JC7_DISCIP = JAS_CODDIS "
cQuery += "     AND JC71.JC7_NUMRA  = JI6_NUMRA "
cQuery += "     AND JAS_CODCUR = JI6_CODCUR "
cQuery += "     AND JAS_COMP = JI6_COMP "
cQuery += "     AND JC71.D_E_L_E_T_ = ' ' "
cQuery += "     AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "     AND JI6.D_E_L_E_T_ = ' ' "
cQuery += " ) JAS_COMP "
cQuery += " ,(  SELECT COUNT(*) AS CONTA FROM " + RetSqlName("JC7") + " JC7 "
cQuery += "     WHERE JC7_FILIAL = '" + xFilial("JC7") + "'"
cQuery += "     AND JC7_NUMRA = '"+ cNumra + "'"
cQuery += "     AND JC7_OUTCUR = JAS_CODCUR "
cQuery += "   	AND JC7_DISCIP = JAS.JAS_CODDIS "  
cQuery += "     AND JC7_SITUAC IN ( '2', '3', '4', '5', '8' ) "  
cQuery += "     AND D_E_L_E_T_ = ' ' "
cQuery += "  ) TOTAL "
cQuery += " FROM " + RetSqlName("JC7") + " JC7, " 
cQuery += "      " + RetSqlName("JAS") + " JAS "
cQuery += "  WHERE JC7_FILIAL = '"+ xFilial("JC7") +"'"
cQuery += "    AND JC7_FILIAL = JAS_FILIAL "
cQuery += "    AND JC7_NUMRA  = '"+ cNumra+ "'"
cQuery += "    AND JC7_OUTCUR = JAS_CODCUR "
cQuery += "    AND JC7_OUTPER = JAS_PERLET "
cQuery += "    AND JC7_OUTHAB = JAS_HABILI "
cQuery += "    AND JC7_DISCIP = JAS_CODDIS "
cQuery += "    AND JC7.D_E_L_E_T_ =	' ' "
cQuery += "    AND JAS.D_E_L_E_T_ =	' ' "
cQuery += "  ORDER BY CODCUR, DISCIP, PERLET DESC "

cQuery := ChangeQuery( cQuery )
                             
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "COMP", .F., .F. )
TCSetField( "COMP", "TOTAL"  , "N", 10, 0 )                            

AcaLogTab( cNomeArq, "ACCalcComp", "Fim da query", "RA " + cNumRA  )

AcaLogTab( cNomeArq, "ACCalcComp", "Inicio do 1o While", "RA " + cNumRA  )

dbSelectArea("JC7")

While ! COMP->( Eof() )
	
	
	if cChvAnt == COMP->CODCUR+COMP->DISCIP //Soh passa pelo curso+disciplina diferentes
		COMP->( dbskip() )
		loop
	endif
	
	cChvAnt := COMP->CODCUR+COMP->DISCIP

	lCumpriu := COMP->TOTAL > 0 
	cComp := COMP->COMP
	If Empty(cComp)
		//Qdo aluno estiver cursando disciplina optativa em outro curso, pega o componente da disciplina do curso origem
		cComp := Posicione("JAS",5,xFilial("JAS")+ COMP->DISCIP + COMP->CODCUR, "JAS_COMP" ) //JAS_FILIAL, JAS_CODDIS, JAS_CODCUR, JAS_PERLET, JAS_HABILI, R_E_C_N_O_, D_E_L_E_T_
 	EndIf
	
	if ! lCumpriu // adiciona no array de componentes que possui ressalvas...
		AADD( aCompNC, { cComp, alltrim( COMP->DISCIP ), COMP->CODCUR, COMP->PERLET, COMP->HABILI, COMP->TURMA, COMP->OUTCUR, COMP->OUTPER, COMP->OUTHAB, COMP->OUTTUR } )   
	else
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso cumpriu esta disciplina adiciono no array aComp que guardarแ           ณ
		//ณtodas as ocorrencias que estao ok.                                          ณ
		//ณAo final sera feito um levantamento se todas as disciplinas foram cumpridas.ณ
		//ณCaso OK, calcular a media do componente                                     ณ
		//ณ                                                                            ณ
		//ณNa 2a posicao do array aComp, iremos guardar a lista das disciplinas        ณ
		//ณque fazem parte do componente, em formato de querystring para ser           ณ
		//ณutilizado em query                                                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		npos := aScan( aComp, {|x| x[1] == cComp } )
		
		if npos == 0 // nao existe nenhuma ocorrencia deste componente no array, adiciono!
			AADD( aComp, { cComp, "'"+ alltrim( COMP->DISCIP )+"'", COMP->CODCUR, COMP->PERLET, COMP->HABILI, COMP->TURMA, COMP->OUTCUR, COMP->OUTPER, COMP->OUTHAB, COMP->OUTTUR, COMP->DISCIP } )
		else
			aComp[nPos][2] := aComp[nPos][2] + ", '" + alltrim( COMP->DISCIP )+ "'"
			if !Empty(COMP->OUTCUR)
				aComp[nPos][7] := COMP->OUTCUR
				aComp[nPos][8] := COMP->OUTPER
				aComp[nPos][9] := COMP->OUTHAB
				aComp[nPos][10] := COMP->OUTTUR
			endif
		endif
		
	endif
	
	COMP->( dbskip() )
	
End

COMP->( dbclosearea() )                                                      

AcaLogTab( cNomeArq, "ACCalcComp", "Fim do 1o While", "RA " + cNumRA  )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCom os arrays carregados, verifico se todas as disciplinas do componenteณ
//ณforam cursadas                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
AcaLogTab( cNomeArq, "ACCalcComp", "Inicio do 1o ForNext", "RA " + cNumRA  )

for nInd := 1 to len( aComp )
	
	if cCodAnt <> aComp[nInd][1] .and. !Empty(aComp[nInd][1]) // verifico se o componente ja foi processado
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifico se alguma disciplina deste componente tem disciplinas a cumprirณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if aScan( aCompNC, { |x| x[1] == aComp[nInd][1] } ) > 0 // possui ocorrencia, nao calcula a media
			AADD( aRet, { aComp[nInd][1] , 0, .F., aComp[nInd][3], aComp[nInd][4], aComp[nInd][5], aComp[nInd][7], aComp[nInd][8], aComp[nInd][9], aComp[nInd][11] } ) // array de retorno (aRet) com o componente e media zerada sem apontamento de Notas
		else // posso calcular a media
			nMedia := ACMedComp( cNumra, aComp[nInd][3], aComp[nInd][4], aComp[nInd][5], aComp[nInd][6], aComp[nInd][2], aComp[nInd][7], aComp[nInd][8], aComp[nInd][9], aComp[nInd][10])
			AADD( aRet, { aComp[nInd][1], nMedia, Nil, aComp[nInd][3], aComp[nInd][4], aComp[nInd][5], aComp[nInd][7], aComp[nInd][8], aComp[nInd][9], aComp[nInd][11] } )
		endif                                       
		
	endif
	
	cCodAnt := aComp[nInd][1]
	
next nInd                                                                            

AcaLogTab( cNomeArq, "ACCalcComp", "Fim do 1o ForNext", "RA " + cNumRA  )

//**********************************************************************************************************************************
// Os Componentes que estao com a Media Zerada, verifica se existe apontamento para a Disciplina:
// Caso Positivo: Posteriormente o Componente ficara com a Situacao igual 3 - Reprovado por Nota
// Caso Negativo: Posteriormente o Componente ficara com a Situacao igual 1 - Cursando
//**********************************************************************************************************************************
AcaLogTab( cNomeArq, "ACCalcComp", "Inicio do 2o ForNext", "RA " + cNumRA  )

for nInd := 1 to len( aCompNC )
	
	if aScan( aRet, { |x| x[1] == aCompNC[nInd][1] } ) > 0
	   
		Loop
	endif
	
	if !Empty(aCompNC[nInd][2]	)                   
		AcaLogTab( cNomeArq, "AC290CMA", "Inicio", "RA " + cNumRA  )
		
		if !Empty(aCompNC[nInd][7]) //OUT. CUR.
			cCurPesq 	  := aCompNC[nInd][7]
			cPerPesq 	  := aCompNC[nInd][8]
			cHabPesq 	  := aCompNC[nInd][9]
			cTurPesq 	  := aCompNC[nInd][10]
        else  //COD. CUR.
			cCurPesq 	  := aCompNC[nInd][3]
			cPerPesq 	  := aCompNC[nInd][4]
			cHabPesq 	  := aCompNC[nInd][5]
			cTurPesq 	  := aCompNC[nInd][6]
        endif

		if AC290CMA( cNumra, cCurPesq, cPerPesq, cHabPesq, cTurPesq, aCompNC[nInd][2] )
			AADD( aRet, { aCompNC[nInd][1] , 0, .T., aCompNC[nInd][3], aCompNC[nInd][4], aCompNC[nInd][5], aCompNC[nInd][7], aCompNC[nInd][8], aCompNC[nInd][9], aCompNC[nInd][2] } ) // array de retorno (aRet) com o componente e media zerada com apontamento de Notas	
		else
			AADD( aRet, { aCompNC[nInd][1] , 0, .F., aCompNC[nInd][3], aCompNC[nInd][4], aCompNC[nInd][5], aCompNC[nInd][7], aCompNC[nInd][8], aCompNC[nInd][9], aCompNC[nInd][2] } ) // array de retorno (aRet) com o componente e media zerada sem apontamento de Notas			
		Endif                                                                   
		AcaLogTab( cNomeArq, "AC290CMA", "Fim", "RA " + cNumRA  )
	endif
	
next nInd

AcaLogTab( cNomeArq, "AC290CMA", "Fim do 2o ForNext", "RA " + cNumRA  )

JAS->( RestArea(aAreaJAS) )
JC7->( RestArea(aAreaJC7) )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณACMedComp บAutor  ณWILKER A VALLADARES บ Data ณ  29/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a media das disciplinas passadas como parametro     บฑฑ
ฑฑบ          ณSeu uso ้ para calculo de medias de componentes             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Numero do RA                                       บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑบ          ณ ExpC3 - Periodo Letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 - Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 - Query string contendo codigos de disciplinas       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpN1 - Media calculada                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAXFUNA.PRW - CALCULO DA MEDIA ACAMEDPAI()                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACMedComp( cNumra, cCodCur, cPerlet, cHabili, cTurma, cQryDiscip, cOutCur, cOutPer, cOutHab, cOutTur )
Local cQuery  := "" // armazena as disciplinas com a media final
Local nMedia  := 0  // resultado - retorno ( MEDIA )
Local nPesos  := 0  // armazena o total de pesos que foram utilizados na media
Local cAnter  := "" // variavel de controle para pegar apenas os ultimos periodos
Local cNomeArq   := "UpdGE04.LOG"
                   
if ! Empty( cQryDiscip )

	AcaLogTab( cNomeArq, "ACMedComp", "Inicio da query", "RA " + cNumRA  )
	
	cQuery := "	SELECT Z.JC7_DISCIP DISCIP,JC7.JC7_MEDFIM MEDFIM, JAS_PESO PESO "
	cQuery += "	FROM " 
	cQuery += "   "+ RetSqlName("JC7") + " JC7, "
	cQuery += "   "+ RetSqlName("JAS") + " JAS,  "
	cQuery += "		( SELECT  JC7_DISCIP, MAX(R_E_C_N_O_) as R_E_C_N_O_ "
	cQuery += "		    FROM " + RetSqlName("JC7")
	cQuery += "		   WHERE JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "		     AND JC7_NUMRA = '"+cNumra+"' "
	cQuery += "		     AND JC7_CODCUR = '"+cCodCur+"' "
	cQuery += "		     AND JC7_DISCIP IN (" + cQryDiscip + ") "
	cQuery += "		     AND D_E_L_E_T_ = ' ' "
	cQuery += "		GROUP BY JC7_DISCIP ) Z "
	cQuery += "	WHERE "
	cQuery += "	  JC7.R_E_C_N_O_ = Z.R_E_C_N_O_"
	cQuery += "   AND JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   AND JC7.JC7_CODCUR = JAS_CODCUR "
	cQuery += "   AND JC7.JC7_DISCIP = JAS_CODDIS "
	cQuery += "   AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += "	ORDER BY Z.R_E_C_N_O_  DESC"
	
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "MEDIA", .F., .F. )

	AcaLogTab( cNomeArq, "ACMedComp", "Fim da query", "RA " + cNumRA  )
	AcaLogTab( cNomeArq, "ACMedComp", "Inicio do While", "RA " + cNumRA  )
	While ! MEDIA->( Eof() )
	
	    if cAnter <> MEDIA->DISCIP
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula a media das disciplinasณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nMedia += MEDIA->MEDFIM * iif( MEDIA->PESO == 0, 1, MEDIA->PESO )
			nPesos += iif( MEDIA->PESO == 0, 1, MEDIA->PESO )
			
			cAnter := MEDIA->DISCIP
		 
		
		endif
		
		MEDIA->( dbskip() )
	End
	
	MEDIA->( dbclosearea() )
	
	nMedia := nMedia / nPesos
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLฟ
	//ณVerificar se existe ponto de entrada de arredondamento de media.ณ
	//ณO quarto parametro .T. indica que eh arredondamento de m้dia,   ณ
	//ณsendo .F. indica arredondamento de nota                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLู
	if ExistBlock( "ACAA290A" )
		nMedia := U_ACAA290A( nMedia, cCodCur, cPerLet, .T. )
	endif

	AcaLogTab( cNomeArq, "ACMedComp", "Fim do While", "RA " + cNumRA  )
endif
	
Return nMedia

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVerStComบAutor  ณWILKER A VALLADARES บ Data ณ  29/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica quantas situacoes existem na JC7 mediante parame-  บฑฑ
ฑฑบ          ณtro opcao                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Numero do RA                                       บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑบ          ณ ExpC3 - Codigo do Componente                               บฑฑ
ฑฑบ          ณ ExpC4 - Opcao ( 1 - Verifica cursando / 2- Ver. Reprovado )บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpN1 - Total de ocorrencias por tipo                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAXFUNA.PRW - CALCULO DA MEDIA ACAMEDPAI()                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function ACVerStCom( cNumra, cCodCur, cComp, cOpcao, lOutCur, cOutCur, cOutPer, cOutHab )
Local cQuery := ""
Local nSoma  := 0
Local cNomeArq   := "UpdGE04.LOG"

Default lOutCur := .F.
                                                                                                  
AcaLogTab( cNomeArq, "ACVerStCom", "Inicio", "RA " + cNumRA  )
cQuery := " SELECT DISTINCT JAS_CODDIS, "
cQuery += " ( "
cQuery += " SELECT COUNT(*) AS CONTA FROM " + RetSqlName("JC7")
cQuery += " WHERE JC7_FILIAL = '" + xFilial("JC7") + "'"
cQuery += " AND JC7_NUMRA = '" + cNumra + "'"
cQuery += " AND JC7_CODCUR = '" + cCodCur + "'"
cQuery += " AND JC7_DISCIP = JAS.JAS_CODDIS "  // amarra com a query externa
if cOpcao == "1" // como cursando
	cQuery += " AND JC7_SITUAC IN ( '1', '7','6','9', 'A') " //cursando#trancado#exame#cancelado#a cursar
elseif 	cOpcao == "2" // como reprovado
	cQuery += " AND JC7_SITUAC IN ( '3', '5') " //reprovado por nota#reprov. Exame
elseif 	cOpcao == "3" // como reprovado Por Falta
	cQuery += " AND JC7_SITUAC = '4' " //reprovado por falta
endif

if lOutCur //Se o aluno estah cursando a disciplina em outro curso
	cQuery += " AND JC7_OUTCUR = '" + cOutCur + "'"
	cQuery += " AND JC7_OUTPER = '" + cOutPer + "'"
	cQuery += " AND JC7_OUTHAB = '" + cOutHab + "'"
endif

cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += " ) AS TOTAL "

cQuery += " FROM " + RetSqlName("JI6") + " JI6, " + RetSqlName("JAS") + " JAS "
cQuery += " WHERE JI6_FILIAL = '" + xFilial("JI6") + "'"
cQuery += " AND JI6_NUMRA = '" + cNumra + "'"
cQuery += " AND JI6_CODCUR = '" + cCodCur + "'"
cQuery += " AND JI6_COMP = '"+ cComp + "'"
cQuery += " AND JI6.D_E_L_E_T_ = ' ' "
cQuery += " AND JAS_FILIAL = '" + xFilial("JAS") + "'"
cQuery += " AND JAS_CODCUR = JI6_CODCUR "
cQuery += " AND JAS_COMP = JI6_COMP "
cQuery += " AND JAS.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "VERSIT", .F., .F. )
TCSetField( "VERSIT", "TOTAL"  , "N", 10, 0 )

While ! VERSIT->( Eof() )
 nSoma := nSoma + VERSIT->TOTAL

 VERSIT->( dbskip() )
End

VERSIT->( dbclosearea() )                                              

AcaLogTab( cNomeArq, "ACVerStCom", "Fim", "RA " + cNumRA  )
Return nSoma
            
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunoณ ACAGRDHORAALU ณ Autor ณ FABIO PEREIRA RIBEIRO ณ Data ณ21/01/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Consulta de Grade de Aulas do aluno                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ ACAXFUNA.PRW - Academico                					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
/*/
Function ACGRDHORAALU(cRa,cCurVig,cPerletivo,cHabilitacao,cTurmas)

Local lRet          := .T.
Local aArea	  		:= GetArea()
Local cCpoVar 		:= "JBE_NUMRA|JBE_CODCUR|JBE_PERLET|JBE_HABILI|JBE_TURMA"	// Campos para criacao de variaveis de memoria
Local aExibe  		:= {"JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_TURMA","JBE_HABILI","JBE_DHABIL"}  // Campos exibidos na Enchoice()
Local aAltera 		:= {}				// Campo editavel da Enchoice()
Local nOpca   		:= 0  								// Recebe o valor de saida da DIALOG - Quando "1"
Local nOpc	  		:= 3
Local cAlias  		:= "JBE"
Local nReg    		:= 0
Local cArqTrb 		:= CriaTrab(,.F.)
Local cQuery  		:= ""             
Local aRecJBE       := {}
Local cNumRa        := ""
Local cCodCur		:= ""
Local oDlgCur              // Janela de dados
Local nA        	:= 0
Local cCpo			:= ""
Local aCpoBrw   	:= {}
Local oFolderGrade
Local aButtons 		:= {}   
Local cNome 		:= Posicione( "JA2", 1, xFilial( "JA2" ) + cRa, "JA2_NOME" )     //Nome do aluno
Local cCurPad		:= Posicione( "JAH", 1, xFilial( "JAH" ) + cCurVig, "JAH_CURSO" ) //Cod. Curso Padrao
Local cDescCurPad  	:= Posicione( "JAF", 1, xFilial( "JAF" ) + cCurPad, "JAF_DESC" ) //Descr. Curso padrao 
Local cVerCurPad  	:= Posicione( "JAF", 1, xFilial( "JAF" ) + cCurPad, "JAF_VERSAO" ) //Versao do Curso padrao 
Local cDescCurVig  	:= Posicione( "JAH", 1, xFilial( "JAH" ) + cCurVig, "JAH_DESC" ) //Descr. do Curso Vigente   
Local aPosEnch      := {} 
Local aCpoEnc		:= {"JC7_NUMRA", "JC7_NOME", "JC7_CODCUR"}
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Armazena os dias da semana que cada Folder representa.                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aTitles   := {	STR0058,; //"Segunda"
						STR0059,; //"Terca"
						STR0060,; //"Quarta"
						STR0061,; //"Quinta"
						STR0062,; //"Sexta"
						STR0063,; //"Sabado"
						STR0064 } //"Domingo"

Local aDiaSemana :=  {  "2",;  // Segunda
"3",;  // Terca
"4",;  // Quarta
"5",;  // Quinta
"6",;  // Sexta
"7",;  // Sabado
"1" }  // Domingo

Local aPages := { "HEADER","HEADER","HEADER","HEADER","HEADER","HEADER","HEADER" }


Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsSeg	:= {}
Private aColsTer	:= {}
Private aColsQua	:= {}
Private aColsQui	:= {}
Private aColsSex	:= {}
Private aColsSab	:= {}
Private aFolderOK   := {}
Private aColsDom	:= {}
Private aSize	    := MsAdvSize(,.F.,430)
Private aObjects    := {}
Private aPosObj     := {}
Private aTela[0][0],aGets[0]
Private oMarkSegunda
Private oMarkTerca
Private oMarkQuarta
Private oMarkQuinta
Private oMarkSexta
Private oMarkSabado
Private oMarkDomingo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInsere a chamada para o relat๓rio de Horแriosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aButtons, { 'PROJETPMS', {|| ACAR230() }, STR0150 , STR0151 } )	// Documentos - "Docum."

if Empty(cRa) .or. Empty(cCurVig) .or. Empty(cPerletivo)
	MsgAlert(STR0273) //"Identifica็ใo do Aluno / Curso / Perํodo nใo informados ! Nใo serแ possํvel prosseguir !"
	lRet := .F.
endif

if lRet
	// Chamada da rotina de armazenamento de dados...
	Processa( { || ACAHORAALU( cRa,cCurVig,cPerletivo,cHabilitacao,cTurmas ) }, STR0065 )	// Selecionando Grade de Aulas do Aluno
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SRA")
	While !Eof() .and. SX3->X3_ARQUIVO == "SRA"
		If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. aScan( aCpoEnc, Alltrim(SX3->X3_CAMPO)) > 0
			DbSelectArea("SRA")
			If SX3->X3_CONTEXT == "V"
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO),CriaVar(Trim(SX3->X3_CAMPO)))
			Else
				cCpo := ("SRA->"+Trim(SX3->X3_CAMPO))
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO),&cCpo)
			EndIf
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Define os campos que serao mostrados na MsSelect da Grade de Aulas do    ณ
	//ณ Aluno.                                                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCpoBrw := {{ "CURSO",,   STR0066 , "@!"    },; //"Curso"
	{ "DCURSO" ,, STR0067 , "@!"    },; //"Descricao"
	{ "PERIODO",, STR0068 , "@!"    },; //"Periodo Letivo"
	{ "HABILI",,  STR0069 , "@!"    },; //"Habilitacao"
	{ "DHABIL",,  STR0070 , "@!"    },; //"Descricao"
	{ "TURNO",,   STR0071 , "@!"    },; //"Turno"
	{ "DTURNO",,  STR0072 , "@!"    },; //"Descri็ใo do Turno"
	{ "HORA1" ,,  STR0073 , "99:99" },; //"Hora 1"
	{ "HORA2" ,,  STR0074 , "99:99" },; //"Hora 2"
	{ "DISCIP",,  STR0075 , "@!"    },; //"Disciplina"
	{ "DDISCIP",, STR0076 , "@!"    },; //"Descricao"
	{ "MATPRF",,  STR0077 , "@!"    },; //"Codigo do Professor"
	{ "NOME",,    STR0078 , "@!"    },; //"Nome"
	{ "TURMA",,   STR0079 , "@!"    },; //"Turma"
	{ "LOC",,     STR0080 , "@!"    },;  //"Local"
	{ "DESLOC",,  STR0081 , "@!"    },; //"Descri็ใo do Local"
	{ "PREDIO",,  STR0082 , "@!"    },; //"Codigo do Predio"
	{ "DESPRE",,  STR0083 , "@!"    },; //"Descri็ใo do Predio"
	{ "ANDAR",,   STR0084 , "@!"    },; //"Andar"
	{ "SALA",,    STR0085 , "@!"    },; //"Sala"
	{ "DATA1",,   STR0086 , "@!"    },;  //"Data Inicial"
	{ "DATA2",,   STR0087 , "@!"    }}  //"Data Final"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Calcula as dimensoes dos objetos.                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AAdd( aObjects, { 100, 60,.T.,.T. } )
	AAdd( aObjects, { 100,100,.T.,.T.,.T. } )
	
	aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T. )
	
	INCLUI := .T.         //Deixa em ponto de 7
	//Variแveis utilizadas para montagem da Enchoice
	cNumRa      := cRa
	cCodCur		:= cCurVig
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o ponteiro dos arquivos.                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
	cQuery := "Select JBE_CODCUR, JBE_NUMRA,Max( R_E_C_N_O_ ) REC "
	cQuery += "  from "+RetSQLName("JBE")
	cQuery += " where JBE_FILIAL  = '"+xFilial("JBE")+"' and D_E_L_E_T_ = ' ' "
	cQuery += "   and JBE_NUMRA   = '"+cRa+"' "
	cQuery += "   and JBE_CODCUR  = '"+cCurVig+"' "
	cQuery += "   and JBE_PERLET  = '"+cPerletivo+"' "
	cQuery += "   and JBE_HABILI  = '"+cHabilitacao+"' "
	cQuery += "   and JBE_TURMA   = '"+cTurmas+"' "
	cQuery += "   and JBE_ATIVO   = '1' "
	cQuery += "   and JBE_SITUAC  = '2' "
	cQuery += "   group by JBE_CODCUR,JBE_NUMRA "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	
	while (cArqTrb)->( !eof() )
		if !Empty( (cArqTrb)->JBE_CODCUR )
			aAdd( aRecJBE, { (cArqTrb)->REC, (cArqTrb)->JBE_CODCUR, (cArqTrb)->JBE_NUMRA } )
		endif
		(cArqTrb)->( dbSkip() )
	end
	(cArqTrb)->( dbCloseArea() )
	dbSelectArea("JBE")
	//Ordena o Array conforme valores passados
	aRecJBE := aSort( aRecJBE,,, {|x,y| x[2]+x[3] > y[2]+y[3]} )
	
	if Len(aRecJBE) > 0
		nReg    := aRecJBE[1,1]
	endif
	
	DbSelectArea("JBE")
	JBE->( dbGoTo( nReg ) )
	
	//Variแveis de Mem๓ria
	AcaMemory(cAlias,cCpoVar)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta tela com as Disciplinas cursadas pelo alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE MSDIALOG oDlgCur TITLE STR0151 FROM 00,00 TO aSize[6],aSize[5] PIXEL
    ACMontEnch(oDlgCur)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta o Objeto Folder.                                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oFolderGrade := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlgCur,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Consistencia a cada mudanca de pasta do Objeto Folder                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oFolderGrade:bSetOption := { |nAtu| AC40MdDia(nAtu, oFolderGrade:nOption, oDlgCur, oFolderGrade, aDiaSemana)}
	
	For nA := 1 To Len(oFolderGrade:aDialogs)
		oFolderGrade:aDialogs[nA]:oFont := oDlgCur:oFont
	Next nA
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno na Segunda-feira.             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkSegunda := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[1] + "')","A040FiltroGrd( '" + aDiaSemana[1] + "')",oFolderGrade:aDialogs[1])
	
	oMarkSegunda:oBrowse:Refresh()
	oMarkSegunda:bAval               := {|| .T. }
	oMarkSegunda:oBrowse:lhasMark    := .T.
	oMarkSegunda:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno na Terca-feira.               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkTerca := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[2] + "')","A040FiltroGrd( '" + aDiaSemana[2] + "')",oFolderGrade:aDialogs[2])
	
	oMarkTerca:oBrowse:Refresh()
	oMarkTerca:bAval               := {|| .T. }
	oMarkTerca:oBrowse:lhasMark    := .T.
	oMarkTerca:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno na Quarta-feira.              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkQuarta := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[3] + "')","A040FiltroGrd( '" + aDiaSemana[3] + "')",oFolderGrade:aDialogs[3])
	
	oMarkQuarta:oBrowse:Refresh()
	oMarkQuarta:bAval               := {|| .T. }
	oMarkQuarta:oBrowse:lhasMark    := .T.
	oMarkQuarta:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno na Quinta-feira.              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkQuinta := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[4] + "')","A040FiltroGrd( '" + aDiaSemana[4] + "')",oFolderGrade:aDialogs[4])
	
	oMarkQuinta:oBrowse:Refresh()
	oMarkQuinta:bAval               := {|| .T. }
	oMarkQuinta:oBrowse:lhasMark    := .T.
	oMarkQuinta:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno na Sexta-feira.               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkSexta := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[5] + "')","A040FiltroGrd( '" + aDiaSemana[5] + "')",oFolderGrade:aDialogs[5])
	
	oMarkSexta:oBrowse:Refresh()
	oMarkSexta:bAval               := {|| .T. }
	oMarkSexta:oBrowse:lhasMark    := .T.
	oMarkSexta:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno no Sabado.                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkSabado := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[6] + "')","A040FiltroGrd( '" + aDiaSemana[6] + "')",oFolderGrade:aDialogs[6])
	
	oMarkSabado:oBrowse:Refresh()
	oMarkSabado:bAval               := {|| .T. }
	oMarkSabado:oBrowse:lhasMark    := .T.
	oMarkSabado:oBrowse:lCanAllmark := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ MarkBrowse com a grade curricular do aluno no Domingo.                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMarkDomingo := MsSelect():New("TR1",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[7] + "')","A040FiltroGrd( '" + aDiaSemana[7] + "')",oFolderGrade:aDialogs[7])
	
	oMarkDomingo:oBrowse:Refresh()
	oMarkDomingo:bAval               := {|| .T. }
	oMarkDomingo:oBrowse:lhasMark    := .T.
	oMarkDomingo:oBrowse:lCanAllmark := .F.
	
	M->JBE_NUMRA  := cNumra
	M->JBE_CODCUR := cCodCur
	M->JBE_DCURSO := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC")
	M->JBE_PERLET := cPerletivo
	M->JBE_HABILI := cHabilitacao
	M->JBE_DHABIL := Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")
	M->JBE_TURMA  := cTurmas
	
	ACTIVATE MSDIALOG oDlgCur ON INIT EnchoiceBar(oDlgCur, { || oDlgCur:End() }, { || oDlgCur:End() },,aButtons)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Apaga arquivos tempor rios							         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectarea("TR1")
	DbCloseArea()
	
	RetIndex("JC7")
	RetIndex("JBL")
	RetIndex("JAF")
	RetIndex("JAH")
	RetIndex("JAR")
	RetIndex("JAE")
	RetIndex("JA3")
	RetIndex("JA4")
	
endif

Return Nil                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ AC040Proc ณ Autor ณ Fแbio Pereira Ribeiro ณData ณ 21/01/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Consulta de Grade de Aulas do Aluno                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Academico                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ 																	 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤดฑฑ

 */
Function ACAHORAALU(cRa,cCurVig,cPerletivo,cHabilitacao,cTurmas)

Local nA        := 0						// operacao foi confirmada
Local _aCampos	:= {}
Local _cArqTmp	:= ""
Local cQuery    := ""
Local cInd1TR1  := ""

ProcRegua( 3 )

IncProc()

// Cria Arquivo de Trabalho
Aadd(_aCampos,{"DIASEM"       ,"C",006,0})
Aadd(_aCampos,{"HORA1"        ,"C",005,0})
Aadd(_aCampos,{"HORA2"        ,"C",005,0})
Aadd(_aCampos,{"CURSO"        ,"C",TamSX3("JAH_CODIGO")[1],0})
Aadd(_aCampos,{"DCURSO"       ,"C",030,0})
Aadd(_aCampos,{"PERIODO"      ,"C",002,0})
Aadd(_aCampos,{"HABILI"       ,"C",TamSX3("JAR_HABILI")[1],0})
Aadd(_aCampos,{"TURMA"        ,"C",TamSX3("JBL_TURMA")[1],0})
Aadd(_aCampos,{"DISCIP"       ,"C",TamSX3("JAE_CODIGO")[1],0})
Aadd(_aCampos,{"DDISCIP"      ,"C",TamSX3("JAE_DESC")[1],0})
Aadd(_aCampos,{"LOC"          ,"C",006,0})
Aadd(_aCampos,{"DESLOC"       ,"C",030,0})
Aadd(_aCampos,{"PREDIO"       ,"C",006,0})
Aadd(_aCampos,{"DESPRE"       ,"C",030,0})
Aadd(_aCampos,{"ANDAR"        ,"C",003,0})
Aadd(_aCampos,{"SALA"         ,"C",006,0})
Aadd(_aCampos,{"DATA1"        ,"D",TamSX3("JBL_DATA1")[1],0})
Aadd(_aCampos,{"DATA2"        ,"D",TamSX3("JBL_DATA2")[1],0})
Aadd(_aCampos,{"DHABIL"       ,"C",TamSX3("JDK_DESC")[1],0})
Aadd(_aCampos,{"TURNO"        ,"C",TamSX3("JAH_TURNO")[1],0})
Aadd(_aCampos,{"DTURNO"       ,"C",TamSX3("JAH_DTURNO")[1],0})
Aadd(_aCampos,{"MATPRF"       ,"C",TamSX3("JBL_MATPRF")[1],0})
Aadd(_aCampos,{"NOME"         ,"C",TamSX3("RA_NOME")[1],0})

If !Empty(Select("TR1"))
	dbSelectArea("TR1")
	dbCloseArea()
EndIf

_cArqTmp := CriaTrab(_aCampos,.T.)
dbUseArea( .T.,, _cArqTmp, "TR1", .F., .F. )
cInd1TR1 := CriaTrab(Nil, .F.)
IndRegua ( "TR1",cInd1TR1,"DIASEM+HORA1+HORA2",,,STR0088)  //"Selecionando Registros TR1... "

IncProc()

cQuery := " select distinct "
cQuery += "        jc7.jc7_diasem diasem, "
cQuery += "        jc7.jc7_hora1 hora1, "
cQuery += "        jc7.jc7_hora2 hora2, "
cQuery += "        jah.jah_codigo curso, "
cQuery += "        jah.jah_desc dcurso, "
cQuery += "        jc7.jc7_perlet periodo , "
cQuery += "        jc7.jc7_habili habili, "
cQuery += "        jc7.jc7_turma turma, "
cQuery += "        jc7.jc7_discip discip, "       
cQuery += "        jc7.jc7_codloc loc, "
cQuery += "        jc7.jc7_codpre predio , "
cQuery += "        jc7.jc7_andar andar, "
cQuery += "        jc7.jc7_codsal sala, "
cQuery += "        jah.jah_turno turno, "
cQuery += "        jc7.jc7_codprf matprf, "
cQuery += "        jae.jae_desc ddiscip, "
cQuery += "        ja3.ja3_desloc desloc,  "      
cQuery += "        ja4.ja4_despre despre, "
cQuery += "        jbl.jbl_data1 data1, "
cQuery += "        jbl.jbl_data2 data2,    "  
cQuery += "        jc7.jc7_codcur     "
cQuery += "   from "+RetSqlName("JC7")+" jc7,  "
cQuery += "        "+RetSqlName("JAH")+" jah, "
cQuery += "        "+RetSqlName("JAE")+" jae, "
cQuery += "        "+RetSqlName("JAF")+" jaf, "
cQuery += "        "+RetSqlName("JA3")+" ja3,  "
cQuery += "        "+RetSqlName("JA4")+" ja4, "
cQuery += "        "+RetSqlName("JBL")+" jbl, "
cQuery += "        "+RetSqlName("JAR")+" jar,   "
cQuery += "        "+RetSqlName("JBE")+" jbe    " 
cQuery += " where  jc7.jc7_filial = '"+xFilial("JC7")+"' "
cQuery += "   and  jc7.d_e_l_e_t_ = ' '  "      
cQuery += "   and  jaf.jaf_filial = '"+xFilial("JAF")+"'   "    
cQuery += "   and  jaf.d_e_l_e_t_ = ' ' "
cQuery += "   and  jae.jae_filial = '"+xFilial("JAE")+"'  "       
cQuery += "   and  jae.d_e_l_e_t_ = ' ' " 
cQuery += "   and  jbe.jbe_filial = '"+xFilial("JBE")+"'  "       
cQuery += "   and  jbe.d_e_l_e_t_ = ' ' "
cQuery += "   and  ja3.ja3_filial = '"+xFilial("JA3")+"' "
cQuery += "   and  ja3.d_e_l_e_t_ = ' '  "
cQuery += "   and  ja4.ja4_filial = '"+xFilial("JA4")+"'  "
cQuery += "   and  ja4.d_e_l_e_t_ = ' ' "
cQuery += "   and  jbl.jbl_filial = '"+xFilial("JBL")+"' "
cQuery += "   and  jbl.d_e_l_e_t_ = ' '  "
cQuery += "   and  jar.jar_filial = '"+xFilial("JAR")+"' "
cQuery += "   and  jar.d_e_l_e_t_ = ' '   "
cQuery += "   and  jc7.jc7_codcur = jah.jah_codigo "
cQuery += "   and  jc7.jc7_discip = jae.jae_codigo "
cQuery += "   and  jc7.jc7_codloc = ja3.ja3_codloc  "
cQuery += "   and  jc7.jc7_codloc = ja4.ja4_codloc  "
cQuery += "   and  jc7.jc7_codpre = ja4.ja4_codpre  "
cQuery += "   and  jah.jah_curso  = jaf.jaf_cod "
cQuery += "   and  jc7.jc7_codcur = jbl.jbl_codcur "
cQuery += "   and  jc7.jc7_perlet = jbl.jbl_perlet "
cQuery += "   and  jc7.jc7_turma  = jbl.jbl_turma "  
cQuery += "   and  jc7.jc7_codcur = jbe.jbe_codcur "
cQuery += "   and  jc7.jc7_perlet = jbe.jbe_perlet "
cQuery += "   and  jc7.jc7_turma  = jbe.jbe_turma "
cQuery += "   and  jc7.jc7_discip = jbl.jbl_coddis "
cQuery += "   and  jc7.jc7_codprf = jbl.jbl_matprf "
cQuery += "   and  jc7.jc7_codcur = jar.jar_codcur "
cQuery += "   and  jc7.jc7_perlet = jar.jar_perlet "
cQuery += "   and  jc7.jc7_habili = jar.jar_habili "
cQuery += "   and  jbl.jbl_codcur = jbe.jbe_codcur "
cQuery += "   and  jbl.jbl_perlet = jbe.jbe_perlet "
cQuery += "   and  jbl.jbl_turma  = jbe.jbe_turma "  
cQuery += "   and  jar.jar_codcur = jbe.jbe_codcur "
cQuery += "   and  jar.jar_perlet = jbe.jbe_perlet "
cQuery += "   and  jar.jar_habili = jbe.jbe_habili "  
cQuery += "   and  jc7.jc7_habili = jbe.jbe_habili "
cQuery += "   and  jc7.jc7_numra  = '"+cRa+"' "
cQuery += "   and  jc7.jc7_codcur = '"+cCurVig+"' " 
cQuery += "   and  jc7.jc7_perlet = '"+cPerletivo+"' " 
cQuery += "   and  jc7.jc7_habili = '"+cHabilitacao+"' " 
cQuery += "   and  jc7.jc7_turma  = '"+cTurmas+"' "
cQuery += "   and  jbl.jbl_data1 <> ' ' "  
cQuery += "   and  jbe.jbe_ativo  = '1' "
cQuery += "   and  jbe.jbe_situac = '2' "
cQuery += "   union "
cQuery += " select  "
cQuery += "        jc7.jc7_diasem diasem, "
cQuery += "        jc7.jc7_hora1 hora1, "
cQuery += "        jc7.jc7_hora2 hora2, "
cQuery += "        jah.jah_codigo curso, "
cQuery += "        jah.jah_desc dcurso, "
cQuery += "        jc7.jc7_perlet periodo , "
cQuery += "        jc7.jc7_habili habili, "
cQuery += "        jc7.jc7_turma turma, "
cQuery += "        jc7.jc7_discip discip, "       
cQuery += "        jc7.jc7_codloc loc, "
cQuery += "        jc7.jc7_codpre predio, "
cQuery += "        jc7.jc7_andar andar, "
cQuery += "        jc7.jc7_codsal sala, "
cQuery += "        jah.jah_turno turno, "
cQuery += "        jc7.jc7_codprf matprf, "
cQuery += "        jae.jae_desc ddiscip, "
cQuery += "        ja3.ja3_desloc desloc,  "      
cQuery += "        ja4.ja4_despre despre, "
cQuery += "        jbl.jbl_data1 data1, "
cQuery += "        jbl.jbl_data2 data2,    "
cQuery += "        jc7.jc7_codcur     "  
cQuery += "   from "+RetSqlName("JC7")+" jc7,  "
cQuery += "        "+RetSqlName("JAH")+" jah, "
cQuery += "        "+RetSqlName("JAE")+" jae, "
cQuery += "        "+RetSqlName("JAF")+" jaf, "
cQuery += "        "+RetSqlName("JA3")+" ja3,  "
cQuery += "        "+RetSqlName("JA4")+" ja4, "
cQuery += "        "+RetSqlName("JBL")+" jbl, "
cQuery += "        "+RetSqlName("JAR")+" jar,   "
cQuery += "        "+RetSqlName("JBE")+" jbe    " 
cQuery += " where  jc7.jc7_filial = '"+xFilial("JC7")+"' "
cQuery += "   and  jc7.d_e_l_e_t_ = ' '  "      
cQuery += "   and  jaf.jaf_filial = '"+xFilial("JAF")+"'   "    
cQuery += "   and  jaf.d_e_l_e_t_ = ' ' "
cQuery += "   and  jae.jae_filial = '"+xFilial("JAE")+"'  "       
cQuery += "   and  jae.d_e_l_e_t_ = ' ' "
cQuery += "   and  ja3.ja3_filial = '"+xFilial("JA3")+"' "
cQuery += "   and  ja3.d_e_l_e_t_ = ' '  "
cQuery += "   and  ja4.ja4_filial = '"+xFilial("JA4")+"'  "
cQuery += "   and  ja4.d_e_l_e_t_ = ' ' "
cQuery += "   and  jbl.jbl_filial = '"+xFilial("JBL")+"' "
cQuery += "   and  jbl.d_e_l_e_t_ = ' '  "
cQuery += "   and  jar.jar_filial = '"+xFilial("JAR")+"' "
cQuery += "   and  jar.d_e_l_e_t_ = ' '   "
cQuery += "   and  jbe.jbe_filial = '  '  "       
cQuery += "   and  jbe.d_e_l_e_t_ = ' ' "
cQuery += "   and  jc7.jc7_codcur = jah.jah_codigo "
cQuery += "   and  jc7.jc7_discip = jae.jae_codigo "
cQuery += "   and  jc7.jc7_codloc = ja3.ja3_codloc  "
cQuery += "   and  jc7.jc7_codloc = ja4.ja4_codloc  "
cQuery += "   and  jc7.jc7_codpre = ja4.ja4_codpre  "
cQuery += "   and  jah.jah_curso  = jaf.jaf_cod "
cQuery += "   and  jc7.jc7_codcur = jbl.jbl_codcur "
cQuery += "   and  jc7.jc7_perlet = jbl.jbl_perlet "
cQuery += "   and  jc7.jc7_turma  = jbl.jbl_turma "
cQuery += "   and  jc7.jc7_discip = jbl.jbl_coddis "
cQuery += "   and  jc7.jc7_codprf = jbl.jbl_matprf "
cQuery += "   and  jc7.jc7_codcur = jar.jar_codcur "
cQuery += "   and  jc7.jc7_perlet = jar.jar_perlet "
cQuery += "   and  jc7.jc7_habili = jar.jar_habili "
cQuery += "   and  jc7.jc7_codcur = jbe.jbe_codcur "
cQuery += "   and  jc7.jc7_perlet = jbe.jbe_perlet "
cQuery += "   and  jc7.jc7_turma  = jbe.jbe_turma " 
cQuery += "   and  jc7.jc7_habili = jbe.jbe_habili "
cQuery += "   and  jbl.jbl_codcur = jbe.jbe_codcur "
cQuery += "   and  jbl.jbl_perlet = jbe.jbe_perlet "
cQuery += "   and  jbl.jbl_turma  = jbe.jbe_turma "  
cQuery += "   and  jar.jar_codcur = jbe.jbe_codcur "
cQuery += "   and  jar.jar_perlet = jbe.jbe_perlet "
cQuery += "   and  jar.jar_habili = jbe.jbe_habili "  
cQuery += "   and  jc7.jc7_numra  = '"+cRa+"' "
cQuery += "   and  jc7.jc7_codcur = '"+cCurVig+"' " 
cQuery += "   and  jc7.jc7_perlet = '"+cPerletivo+"' " 
cQuery += "   and  jc7.jc7_habili = '"+cHabilitacao+"' " 
cQuery += "   and  jc7.jc7_turma  = '"+cTurmas+"' "
cQuery += "   and  jbl.jbl_data1  = ' '   "
cQuery += "   and  jbe.jbe_ativo  = '1' "
cQuery += "   and  jbe.jbe_situac = '2' "
cQuery += " group by jc7.jc7_diasem , "
cQuery += "        jc7.jc7_hora1 , "
cQuery += "        jc7.jc7_hora2 , "
cQuery += "        jah.jah_codigo , "
cQuery += "        jah.jah_desc , "
cQuery += "        jc7.jc7_perlet , "
cQuery += "        jc7.jc7_habili , "
cQuery += "        jc7.jc7_turma , "
cQuery += "        jc7.jc7_discip ,  "      
cQuery += "        jc7.jc7_codloc , "
cQuery += "        jc7.jc7_codpre , "
cQuery += "        jc7.jc7_andar , "
cQuery += "        jc7.jc7_codsal , "
cQuery += "        jah.jah_turno , "
cQuery += "        jc7.jc7_codprf, "
cQuery += "        jae.jae_desc, "
cQuery += "        ja3.ja3_desloc, "       
cQuery += "        ja4.ja4_despre, "
cQuery += "        jbl.jbl_data1, "
cQuery += "        jbl.jbl_data2,   "   
cQuery += "        jc7.jc7_codcur   "
cQuery += " Order by PERIODO DESC" 

cQuery := ChangeQuery(cQuery)                                                                        
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
TcSetField("TMP","DATA1","D")
TcSetField("TMP","DATA2","D")  
         
// Nao e possivel exibir uma query num Browse (mbrowse, msselect, ...)
TMP->(DbGoTop())
While ! TMP->(Eof())
	TR1->(RecLock("TR1",.T.))
	For nA := 1 to TR1->(Fcount())
	   if TR1->(FieldName(nA))=="DHABIL"
	     TR1->DHABIL := Iif(TMP->HABILI # "",Posicione("JDK",1,xFilial("JDK") + TMP->HABILI,"JDK_DESC")," ") 
	   elseif TR1->(FieldName(nA))=="DTURNO" 
	     TR1->DTURNO := Iif(TMP->TURNO # "", Tabela("F5",TMP->TURNO, .F.) ," ") 	                     
	  elseif TR1->(FieldName(nA))=="NOME" 
	     TR1->NOME := Iif(TMP->MATPRF # "",Posicione("SRA",1,xFilial("SRA") + TMP->MATPRF,"RA_NOME")," ") 
 	   elseif TR1->(FieldName(nA))=="TURNO" 
		 TR1->TURNO := TMP->TURNO
 	   elseif TR1->(FieldName(nA))=="MATPRF" 
		 TR1->MATPRF := TMP->MATPRF
	   elseif TR1->(FieldName(nA))=="DDISCIP" 
	     TR1->DDISCIP := Iif(TMP->DISCIP # "",Posicione("JAE",1,xFilial("JAE") + TMP->DISCIP,"JAE_DESC")," ") 
	   elseif TR1->(FieldName(nA))=="DESLOC" 
	     TR1->DESLOC := Iif(TMP->LOC # "",Posicione("JA3",1,xFilial("JA3") + TMP->LOC,"JA3_DESLOC")," ") 
	   elseif TR1->(FieldName(nA))=="DESPRE" 
	     TR1->DESPRE := Iif(TMP->PREDIO # "",Posicione("JA4",1,xFilial("JA4") + TMP->PREDIO,"JA4_DESPRE")," ") 
 	   else
		 TR1->(FieldPut(nA,TMP->(FieldGet(nA))))	 
	   endif
	Next nA
	TR1->(MsUnlock())
	TMP->(dbSkip())
End

DbSelectArea("TMP")
DbCloseArea()

IncProc()

Return( NIL ) 



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ AC40MdDia   ณ Autor ณ Marcos Cesar       ณ Data ณ 15/01/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Valida a troca de folders na Grade Curricular.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC40MdDia(ExpN1,ExpN2,ExpO1,ExpO2,ExpA1)                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpN1 = Opcao do aRotina.                                  ณฑฑ
ฑฑณ          ณ ExpN2 = Pasta do Folder que esta posicionada.              ณฑฑ
ฑฑณ          ณ ExpO1 = Objeto da Dialog da Grade Curricular.              ณฑฑ
ฑฑณ          ณ ExpO2 = Objeto do Folder da Grade Curricular.              ณฑฑ
ฑฑณ          ณ ExpA1 = Array com os dias da semana de cada Folder.        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Acac040                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AC40MdDia(nIndo, nEstou, oDlg, oFolderGrade, aDiaSemana)

Local lRet := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza os objetos.                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFolderGrade:nOption := nIndo

dbSelectArea("TR1")
dbGoTop()

If oFolderGrade:nOption == 1
	oMarkSegunda:oBrowse:SetFilter("DIASEM", aDiaSemana[1], aDiaSemana[1])
	oMarkSegunda:oBrowse:Default()
	oMarkSegunda:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 2
	oMarkTerca:oBrowse:SetFilter("DIASEM", aDiaSemana[2], aDiaSemana[2])
	oMarkTerca:oBrowse:Default()
	oMarkTerca:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 3
	oMarkQuarta:oBrowse:SetFilter("DIASEM",aDiaSemana[3],aDiaSemana[3])
	oMarkQuarta:oBrowse:Default()
	oMarkQuarta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 4
	oMarkQuinta:oBrowse:SetFilter("DIASEM",aDiaSemana[4],aDiaSemana[4])
	oMarkQuinta:oBrowse:Default()
	oMarkQuinta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 5
	oMarkSexta:oBrowse:SetFilter("DIASEM",aDiaSemana[5],aDiaSemana[5])
	oMarkSexta:oBrowse:Default()
	oMarkSexta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 6
	oMarkSabado:oBrowse:SetFilter("DIASEM",aDiaSemana[6],aDiaSemana[6])
	oMarkSabado:oBrowse:Default()
	oMarkSabado:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 7
	oMarkDomingo:oBrowse:SetFilter("DIASEM",aDiaSemana[7],aDiaSemana[7])
	oMarkDomingo:oBrowse:Default()
	oMarkDomingo:oBrowse:Refresh()
EndIf

oFolderGrade:Refresh(.T.)
oDlg:Refresh()

nEstou := nIndo

Return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGerSitu บAutor  ณDenis D. Almeida    บ Data ณ  09/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada das rotinas de Trancamento,Cancelamento,Desist๊ncia,บฑฑ
ฑฑบ          ณObito, para posterior implementa็ใo de rotina de Estorno    บฑฑ
ฑฑฬออออออออออุออออออออออหอออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบParametrosณlWeb      บSe a chamada ้ efetuada pela WEB				  บฑฑ
ฑฑบ          ณnType     บTipo de Opera็ใo							 	  บฑฑ
ฑฑบ          ณ          บ1 - Trancamento							 	  บฑฑ
ฑฑบ          ณ          บ2 - Cancelamento							 	  บฑฑ
ฑฑบ          ณ          บ3 - Desist๊ncia							 	  บฑฑ
ฑฑบ          ณ          บ4 - Obito							 	  		  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGerSitu(lWeb,nType)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Variแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aArea		:= GetArea()
Local lRet		:= .T.
Local cNumRA	:= ""
Local cCurso	:= ""
Local cHabili   := ""
Local cTurma	:= ""
Local cPerLet	:= ""  
Local cDtBloq 	:= GetNewPar("MV_GACDTBL","31/12/49")
Local lGACAtivo := GetMv("MV_GACATIV")
Local lAtivoCur := .F.    
Local aJbeAnt	:= {}              
Local aJc7Ant	:= {}    
Local nInd		:= 0
Local cSeek 	:= ""
Local lEstorna	:= .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPega os dados do Script do Requerimentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(M->JBH_NUM)
	aRet := ACScriptRet( M->JBH_NUM )
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณJoga valores nas variแveis correspondentesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cNumRA	:= Padr(M->JBH_CODIDE ,TamSx3("JA2_NUMRA")[1])
cCurso	:= Padr(aRet[1]  	  ,TamSx3("JBE_CODCUR")[1])
cHabili := Padr(aRet[4]       ,TamSx3("JBE_HABILI")[1])
cTurma	:= Padr(aRet[6]       ,TamSx3("JBE_TURMA")[1])
cPerLet	:= Padr(aRet[3]       ,TamSx3("JBE_PERLET")[1])
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se chamada do Requerimento foi efetuada via Webณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lWeb := IIf(lWeb == NIL, .F., lWeb)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica qual Tipo de Opera็ใo serแ efetuadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

DbSelectArea("JBE")
JBE->(Dbsetorder (1))
DbSelectArea("JC7")
JC7->(Dbsetorder (1))

If nType != 4  
	cSeek := cNumRA+cCurso+cPerLet+cHabili+cTurma
Else
	cSeek := cNumRA
Endif

JBE->(Dbseek( xfilial("JBE")+ cSeek ))
While JBE->(!EOF()) .and. iif(nType != 4,JBE->(xfilial("JBE")+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA),xfilial("JBE")+JBE->JBE_NUMRA) == xfilial("JBE")+cSeek
	aADD(aJbeAnt,{JBE->(RECNO()),JBE->JBE_ATIVO,JBE->JBE_SITUAC,JBE->JBE_MENSAG})
	JBE->(Dbskip())
End   
JC7->(Dbseek( xfilial("JC7")+ cSeek ))
While JC7->(!EOF()) .and. iif(nType != 4,JC7->(xfilial("JC7")+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA),xfilial("JC7")+JC7->JC7_NUMRA) == xfilial("JC7")+cSeek
	aADD(aJc7Ant,{JC7->(RECNO()),JC7->JC7_SITDIS,JC7->JC7_SITUAC})
	JC7->(Dbskip())
End

Do Case
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTrancamento de Matriculaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case nType == 1
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se as Tabelas JHT e JHU (Logs e Estorno de Opera็๕es) encontram-se cadastradas no Dicionแrio de Dadosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !TCCanOpen(RetSqlName("JHU")) .Or. !TCCanOpen(RetSqlName("JHT"))
			Aviso(STR0118, STR0152, {STR0141}, 2 ) //"As tabelas relativas ao Log para posterior Estorno de Opera็๕es nใo encontram-se cadastradas no Dicionแrio de Dados.O fluxo continuarแ, por้m, as opera็๕es ligadas a Estorno nใo poderใo ser efetuadas !"
		else
			//lRet := U_SEC0005a()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChama rotina componentizada que efetua o Trancamento de Matricula do Aluno em questใoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lRet
				ACTranca( cNumRA, cCurso, cPerLet, cHabili, cTurma,,,,,, .T. )
			endif
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCancelamento de Matriculaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case nType == 2
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se as Tabelas JHT e JHU (Logs e Estorno de Opera็๕es) encontram-se cadastradas no Dicionแrio de Dadosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !TCCanOpen(RetSqlName("JHU")) .Or. !TCCanOpen(RetSqlName("JHT"))
			Aviso(STR0118, STR0152, {STR0141}, 2 ) //"As tabelas relativas ao Log para posterior Estorno de Opera็๕es nใo encontram-se cadastradas no Dicionแrio de Dados.O fluxo continuarแ, por้m, as opera็๕es ligadas a Estorno nใo poderใo ser efetuadas !"
		else
			//lRet := U_SEC0006a()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChama rotina componentizada que efetua o Cancelamento de Matricula do Aluno em questใoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lRet
				ACCancela( cNumRA, cCurso, cPerLet, cHabili, cTurma,,,,,, .T. )
			endif
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDesistencia de Matriculaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case nType == 3
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se as Tabelas JHT e JHU (Logs e Estorno de Opera็๕es) encontram-se cadastradas no Dicionแrio de Dadosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !TCCanOpen(RetSqlName("JHU")) .Or. !TCCanOpen(RetSqlName("JHT"))
			Aviso(STR0118, STR0152, {STR0141}, 2 ) //"As tabelas relativas ao Log para posterior Estorno de Opera็๕es nใo encontram-se cadastradas no Dicionแrio de Dados.O fluxo continuarแ, por้m, as opera็๕es ligadas a Estorno nใo poderใo ser efetuadas !"
		else
		   //	lRet := U_SEC0007a()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChama rotina componentizada que efetua a Desistencia de Matricula do Aluno em questใoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lRet
				ACDesiste( cNumRA, cCurso, cPerLet, cHabili, cTurma,,,,, .T. )
			endif
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณObito do Alunoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case nType == 4
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se as Tabelas JHT e JHU (Logs e Estorno de Opera็๕es) encontram-se cadastradas no Dicionแrio de Dadosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !TCCanOpen(RetSqlName("JHU")) .Or. !TCCanOpen(RetSqlName("JHT"))
			Aviso(STR0118, STR0152, {STR0141}, 2 ) //"As tabelas relativas ao Log para posterior Estorno de Opera็๕es nใo encontram-se cadastradas no Dicionแrio de Dados.O fluxo continuarแ, por้m, as opera็๕es ligadas a Estorno nใo poderใo ser efetuadas !"
		else
			//lRet := U_SEC0025a()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChama rotina componentizada que efetua o Obito do Aluno em questใoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lRet
				ACObito( cNumRA,,,,.T. )
			endif
		endif
EndCase

If lGACAtivo
                                                                                 
                                           
Dbselectarea("JBE")

JBE->(dbsetorder(3))

If !JBE->(dbseek(xFilial("JBE")+ "8"+ cNumRa))
	lAtivoCur	:=  Iif(JBE->(dbseek(xFilial("JBE")+ "5"+ cNumRa)), .T., JBE->(dbseek(xFilial("JBE")+ "1"+ cNumRa)))
EndIf

 If !lAtivoCur
	Dbselectarea("JA2")
	JA2->( dbSetOrder( 1 ) )
	JA2->( dbSeek( xFilial("JA2") + cNumRA))
	cCliente := JA2->JA2_CLIENT
	cLoja	 := JA2->JA2_LOJA
	JA2->(DbClosearea())  
	
	Dbselectarea("JMO")
	JMO->( dbSetOrder( 1 ) )
	If JMO->(dbSeek(xFilial("JMO")+cCliente+cLoja))
		RecLock("JMO", .F.)
		JMO->JMO_STATUS := '2'
		JMO->JMO_DTBLOQ := CTOD(cDtBloq)
		JMO->(MsUnlock())
	EndIf
 
 EndIf	
EndIf
 
//******************************************************************************************************************
// Ponto de Entrada responsแvel pela regra Financeira do Cliente para retorno dos Tํtulos Financeiros do Aluno,
// Relativos ao Estorno da Opera็ใo
//******************************************************************************************************************
If ExistBlock( "AcEstFina" )
	ExecBlock( "AcEstFina", .F., .F., { cNumRA, cCurso, cPerLet, cHabili, cTurma } ) 
ElseIf MsgNoYes("Deseja efetuar a exclusใo dos tํtulos เ vencer de forma automแtica? Caso contrแrio, serแ efetuada de forma manual! ") 
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFun็ใo Padrใo do Sistemaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    AC060EXBOL( cNumRA, cCurso, cPerLet, cHabili, cTurma )
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEfetua chamada para rotina de Compatibiliza็ใo de boletosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    ACVBoletTr( cNumra,cCurso,cPerLet,cTurma )
    
Endif

If nType != 4
	lEstorna := !AcTitAbr(cNumRA,aRet[1],aRet[3],.F.)	
Else	
	lEstorna := !AcTitAbr(cNumRA,aRet[1],aRet[3],.F.,.T.)	
Endif

If lEstorna

	For nInd := 1 to Len(aJbeAnt)
		JBE->(DbGoto(aJbeAnt[nInd][1]))
		RecLock( "JBE", .F. )		
		JBE->JBE_ATIVO  := aJbeAnt[nInd][2]		
		JBE->JBE_SITUAC := aJbeAnt[nInd][3] 
		JBE->JBE_MENSAG := aJbeAnt[nInd][4] 
		JBE->( MsUnlock() )						
	Next	

	For nInd := 1 to Len(aJc7Ant)
		JC7->(DbGoto(aJc7Ant[nInd][1]))
		RecLock( "JC7", .F. )		
		JC7->JC7_SITDIS := aJc7Ant[nInd][2]		
		JC7->JC7_SITUAC := aJc7Ant[nInd][3] 
		JC7->( MsUnlock() )						
	Next	
	
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRestaura a Areaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RestArea(aArea)

Return lRet    



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVBoletTrบAutor  ณDenis D. Almeida    บ Data ณ  12/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInterface diferenciada que promove valida็๕es necessแrias   บฑฑ
ฑฑบ          ณpadr๕es para baixa ou liquida็ใo de Boletos                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVBoletTr( cNumra,cCurV,cPerL,cTurm )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Variแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aArea		:= GetArea()
Local oDlgBol
Local lRet      := .T.
Local cNomeAl 	:= ""
Local cPerLet   := ""
Local cTurma    := ""
Local aCurVigen := {}
Local cCurVigen := ""
Local cCursoGe  := ""
Local i         := 0
Local aTurno    := {}
Local cTurno    := ""
Local aUnidade  := {}
Local cUnidade  := ""
Local oSay1,oGet2,oGNomeAluno,oSCursoVig,oCCursoVig,oSPerLetivo,oGPerLetivo,oSTurma,oGTurma,oGrpSE1,oGrpDetalhamento,oSTurno,oComTurno,oSUnidade,oComUnidade
Local aButtons  := { { 'BRANCO', { || ACLegBol() }, STR0184 , STR0185 }} //"Boletos X Status"###"Legenda"
Local oBtLiq
Local nOpca     := 0
Local aPrefixo

Default cCurV 	:= ""
Default cPerL 	:= ""
Default cTurm 	:= ""

Private oListSE1
Private aListSE1  := {}
Private cListSE1  := ""
Private nValorTot := 0
Private nDescSald := 0
Private cNumComp  := ""
Private aValDel   := {}
Private nSaldTot   := 0
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMovimenta็๕es Bancแriasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aValSE5 := {}

If Empty(cNumra)
	Aviso(STR0006, STR0120, {STR0141}, 2 )
	Return Nil
EndIf

dbSelectArea("SE1")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria MsDialog com informa็๕es relativas เ inclusao de Opera็๕esณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgBol:= MSDIALOG():Create()
oDlgBol:cName := "oDlgBolEst"
oDlgBol:cCaption := STR0186 //"Estorno Financeiro X Movimenta็๕es"
oDlgBol:nLeft := 0
oDlgBol:nTop := 0
oDlgBol:nWidth := 648
oDlgBol:nHeight := 379
oDlgBol:lShowHint := .F.
oDlgBol:lCentered := .T.

oSay1 := TSAY():Create(oDlgBol)
oSay1:cName := "oSay1"
oSay1:cCaption := STR0142
oSay1:nLeft := 10
oSay1:nTop := 39
oSay1:nWidth := 31
oSay1:nHeight := 17
oSay1:lShowHint := .F.
oSay1:lReadOnly := .F.
oSay1:Align := 0
oSay1:lVisibleControl := .T.
oSay1:lWordWrap := .F.
oSay1:lTransparent := .F.

oGet2 := TGET():Create(oDlgBol)
oGet2:cName := "oGet2"
oGet2:nLeft := 64
oGet2:nTop := 36
oGet2:nWidth := 122
oGet2:nHeight := 21
oGet2:lShowHint := .F.
oGet2:lReadOnly := .F.
oGet2:Align := 0
oGet2:lVisibleControl := .T.
oGet2:lPassword := .F.
oGet2:lHasButton := .F.
oGet2:bSetGet := {|u| If(PCount()>0,cNumRA:=u,cNumRA) }
oGet2:cVariable := "cNumRA"
oGet2:Picture := PesqPict("JA2","JA2_NUMRA")
oGet2:bValid := {|| ExistCpo("JA2",cNumRA,1) }
oGet2:bWhen := {|| .F. }

cNomeAl := Posicione("JA2",1,xFilial("JA2")+cNumRA,"JA2_NOME")

oGNomeAluno := TGET():Create(oDlgBol)
oGNomeAluno:cName := "oGNomeAluno"
oGNomeAluno:nLeft := 188
oGNomeAluno:nTop := 36
oGNomeAluno:nWidth := 260
oGNomeAluno:nHeight := 21
oGNomeAluno:lShowHint := .F.
oGNomeAluno:lReadOnly := .F.
oGNomeAluno:Align := 0
oGNomeAluno:lVisibleControl := .T.
oGNomeAluno:lPassword := .F.
oGNomeAluno:lHasButton := .F.
oGNomeAluno:bSetGet := {|u| If(PCount()>0,cNomeAl:=u,cNomeAl) }
oGNomeAluno:cVariable := "cNomeAl"
oGNomeAluno:Picture := PesqPict("JA2","JA2_NOME")
oGNomeAluno:bWhen := {|| .F. }

oSCursoVig := TSAY():Create(oDlgBol)
oSCursoVig:cName := "oSCursoVig"
oSCursoVig:cCaption := STR0143
oSCursoVig:nLeft := 10
oSCursoVig:nTop := 60
oSCursoVig:nWidth := 52
oSCursoVig:nHeight := 17
oSCursoVig:lShowHint := .F.
oSCursoVig:lReadOnly := .F.
oSCursoVig:Align := 0
oSCursoVig:lVisibleControl := .T.
oSCursoVig:lWordWrap := .F.
oSCursoVig:lTransparent := .F.

// Listagem de Cursos Vigentes
JBE->( dbSetOrder(3) )
JBE->( dbSeek(xFilial("JBE") +  "1" +cNumRA ) )

while JBE->( !eof() .and. JBE_FILIAL + JBE_ATIVO + JBE_NUMRA == xFilial("JBE") + "1" + cNumRA )
	if cCursoGe <> JBE->JBE_CODCUR
		Aadd( aCurVigen,  JBE->JBE_CODCUR+" - "+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC") )
		i++
		cCursoGe := JBE->JBE_CODCUR
	endif
	JBE->( dbSkip() )
end

if Len(aCurVigen) == 0
   Aadd( aCurVigen,  STR0187 ) //"Nใo Existe Matricula ativa para o Aluno em questใo"
endif

oCCursoVig := TCOMBOBOX():Create(oDlgBol)
oCCursoVig:cName := "oCCursoVig"
oCCursoVig:nLeft := 64
oCCursoVig:nTop := 59
oCCursoVig:nWidth := 312
oCCursoVig:nHeight := 21
oCCursoVig:lShowHint := .F.
oCCursoVig:lReadOnly := .F.
oCCursoVig:Align := 0
oCCursoVig:lVisibleControl := .T.
oCCursoVig:nAt := 0
oCCursoVig:cVariable := "cCurVigen"
oCCursoVig:bSetGet := {|u| If(PCount()>0, cCurVigen:=u, cCurVigen) }
oCCursoVig:aItems := aCurVigen
oCCursoVig:nAt := 1
oCCursoVig:bWhen := {|| iif(i > 1, .T., .F.) }

oSPerLetivo := TSAY():Create(oDlgBol)
oSPerLetivo:cName := "oSPerLetivo"
oSPerLetivo:cCaption := STR0144
oSPerLetivo:nLeft := 393
oSPerLetivo:nTop := 60
oSPerLetivo:nWidth := 72
oSPerLetivo:nHeight := 17
oSPerLetivo:lShowHint := .F.
oSPerLetivo:lReadOnly := .F.
oSPerLetivo:Align := 0
oSPerLetivo:lVisibleControl := .T.
oSPerLetivo:lWordWrap := .F.
oSPerLetivo:lTransparent := .F.

oGPerLetivo := TGET():Create(oDlgBol)
oGPerLetivo:cName := "oGPerLetivo"
oGPerLetivo:nLeft := 465
oGPerLetivo:nTop := 59
oGPerLetivo:nWidth := 36
oGPerLetivo:nHeight := 21
oGPerLetivo:lShowHint := .F.
oGPerLetivo:lReadOnly := .F.
oGPerLetivo:Align := 0
oGPerLetivo:lVisibleControl := .T.
oGPerLetivo:lPassword := .F.
oGPerLetivo:lHasButton := .F.
oGPerLetivo:bSetGet := {|u| If(PCount()>0,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_PERLET"):=u,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_PERLET")) }
oGPerLetivo:cVariable := "cPerLet"
oGPerLetivo:Picture := PesqPict("JBE","JBE_PERLET")
oGPerLetivo:bWhen := {|| .F. }

oSTurma := TSAY():Create(oDlgBol)
oSTurma:cName := "oSTurma"
oSTurma:cCaption := STR0145
oSTurma:nLeft := 504
oSTurma:nTop := 60
oSTurma:nWidth := 30
oSTurma:nHeight := 17
oSTurma:lShowHint := .F.
oSTurma:lReadOnly := .F.
oSTurma:Align := 0
oSTurma:lVisibleControl := .T.
oSTurma:lWordWrap := .F.
oSTurma:lTransparent := .F.

oGTurma := TGET():Create(oDlgBol)
oGTurma:cName := "oGTurma"
oGTurma:nLeft := 538
oGTurma:nTop := 59
oGTurma:nWidth := 37
oGTurma:nHeight := 21
oGTurma:lShowHint := .F.
oGTurma:lReadOnly := .F.
oGTurma:Align := 0
oGTurma:lVisibleControl := .T.
oGTurma:lPassword := .F.
oGTurma:lHasButton := .F.
oGTurma:bSetGet := {|u| If(PCount()>0,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA"):=u,Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA")) }
oGTurma:cVariable := "cTurma"
oGTurma:Picture := PesqPict("JBE","JBE_TURMA")
oGTurma:bWhen := {|| .F. }

oGrpSE1 := TGROUP():Create(oDlgBol)
oGrpSE1:cName := "oGrpSE1"
oGrpSE1:cCaption := STR0188 //"Situa็ใo Financeira"
oGrpSE1:nLeft := 4
oGrpSE1:nTop := 118
oGrpSE1:nWidth := 630
oGrpSE1:nHeight := 200
oGrpSE1:lShowHint := .F.
oGrpSE1:lReadOnly := .F.
oGrpSE1:Align := 0
oGrpSE1:lVisibleControl := .T.

oSTurno := TSAY():Create(oDlgBol)
oSTurno:cName := "oSTurno"
oSTurno:cCaption := STR0148
oSTurno:nLeft := 10
oSTurno:nTop := 84
oSTurno:nWidth := 47
oSTurno:nHeight := 17
oSTurno:lShowHint := .F.
oSTurno:lReadOnly := .F.
oSTurno:Align := 0
oSTurno:lVisibleControl := .T.
oSTurno:lWordWrap := .F.
oSTurno:lTransparent := .F.

// Sele็ใo de Turnos
Aadd( aTurno, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_TURNO")+" - "+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_TURNO"),.F.))
oComTurno := TCOMBOBOX():Create(oDlgBol)
oComTurno:cName := "oComTurno"
oComTurno:nLeft := 64
oComTurno:nTop := 82
oComTurno:nWidth := 171
oComTurno:nHeight := 21
oComTurno:lShowHint := .F.
oComTurno:lReadOnly := .F.
oComTurno:Align := 0
oComTurno:lVisibleControl := .T.
oComTurno:nAt := 0
oComTurno:cVariable := "cTurno"
oComTurno:bSetGet := {|u| If(PCount()>0, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JAH_TURNO"):=u, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JBE_CODCUR")[1]),"JAH_TURNO")) }
oComTurno:aItems := aTurno
oComTurno:nAt := 1
oComTurno:bWhen := {|| .F. }

oSUnidade := TSAY():Create(oDlgBol)
oSUnidade:cName := "oSUnidade"
oSUnidade:cCaption := STR0149
oSUnidade:nLeft := 238
oSUnidade:nTop := 84
oSUnidade:nWidth := 48
oSUnidade:nHeight := 17
oSUnidade:lShowHint := .F.
oSUnidade:lReadOnly := .F.
oSUnidade:Align := 0
oSUnidade:lVisibleControl := .T.
oSUnidade:lWordWrap := .F.
oSUnidade:lTransparent := .F.

// Sele็ใo de Unidade
Aadd( aUnidade, Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_UNIDAD")+" - "+Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+Substr(cCurVigen,1,TamSX3("JAH_CODIGO")[1]),"JAH_UNIDAD"),"JA3_DESLOC"))
oComUnidade := TCOMBOBOX():Create(oDlgBol)
oComUnidade:cName := "oComUnidade"
oComUnidade:nLeft := 282
oComUnidade:nTop := 82
oComUnidade:nWidth := 231
oComUnidade:nHeight := 21
oComUnidade:lShowHint := .F.
oComUnidade:lReadOnly := .F.
oComUnidade:Align := 0
oComUnidade:lVisibleControl := .T.
oComUnidade:nAt := 0
oComUnidade:cVariable := "cUnidade"
oComUnidade:bSetGet := {|u| If(PCount()>0, cUnidade:=u, cUnidade) }
oComUnidade:aItems := aUnidade
oComUnidade:nAt := 1
oComUnidade:bWhen := {|| .F. }
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a ListBox com Hist๓rico de Opera๕es efetuadas .                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 066,004 LISTBOX oListSE1 VAR cListSE1 Fields HEADER "",;
ACVerSX3C("E1_PREFIXO"),;
ACVerSX3C("E1_NUM"),;
ACVerSX3C("E1_NATUREZ"),;
ACVerSX3C("E1_EMISSAO"),;
ACVerSX3C("E1_VENCTO"),;
ACVerSX3C("E1_VENCREA"),;
ACVerSX3C("E1_VALOR"),;
ACVerSX3C("E1_BAIXA"),;
ACVerSX3C("E1_SALDO"),;
ACVerSX3C("E1_VALJUR"),;
ACVerSX3C("E1_VLMULTA"),;
ACVerSX3C("E1_VLBOLSA"),;
ACVerSX3C("E1_VLFIES"),;
ACVerSX3C("E1_VALLIQ")SIZE 310,090 OF oDlgBol PIXEL

if aPrefixo == nil
	aPrefixo := ACPrefixo()
endif

SE1->(dbSetOrder(18))	// Ordem: RA + Vencimento + Prefixo
SE5->(dbSetOrder(7))	// Ordem: Prefixo + Numero + Parcela + Tipo + Cliente + Loja + Seq.

SE1->(dbSeek(xFilial("SE1") + cNumra))
While SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_NUMRA == cNumra .And. ! SE1->(Eof())
	If Alltrim(Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])) = AllTrim(cCurV)
		//If GetNewPar("MV_ACEXBOL","2") == "1" //.and. ( ! ExistBlock( "AC060DLB" ) .or. ExecBlock( "AC060DLB", .F., .F., { .T. } ) )
		SE5->(dbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
		While SE5->( !Eof() ) .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
			Aadd( aValSE5, { SE5->E5_DATA,SE5->E5_TIPO,SE5->E5_VALOR,SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_HISTOR,SE5->E5_PREFIXO, SE5->E5_NUMERO } )
			SE5->(dbSkip())
		EndDo
		Aadd( aListSE1, { 	SE1->E1_PREFIXO,;
		SE1->E1_NUM,;
		SE1->E1_NATUREZ,;
		Transform(SE1->E1_EMISSAO,PesqPict("SE1","E1_EMISSAO")),;
		Transform(SE1->E1_VENCTO,PesqPict("SE1","E1_VENCTO")),;
		Transform(SE1->E1_VENCREA,PesqPict("SE1","E1_VENCREA")),;
		Transform(SE1->E1_VALOR,PesqPict("SE1","E1_VALOR")),;
		Transform(SE1->E1_BAIXA,PesqPict("SE1","E1_BAIXA")),;
		Transform(SE1->E1_SALDO,PesqPict("SE1","E1_SALDO")),;
		Transform(SE1->E1_VALJUR,PesqPict("SE1","E1_VALJUR")),;
		Transform(SE1->E1_VLMULTA,PesqPict("SE1","E1_VLMULTA")),;
		Transform(SE1->E1_VLBOLSA,PesqPict("SE1","E1_VLBOLSA")),;
		Transform(SE1->E1_VLFIES,PesqPict("SE1","E1_VLFIES")),;
		Transform(SE1->E1_VALOR+SE1->E1_VLMULTA+SE1->E1_VALJUR,PesqPict("SE1","E1_VALLIQ")) } )
		//EndIf
	EndIf
	SE1->(dbSkip())
EndDo
aListSE1 := aSort( aListSE1,,, {|x,y| x[2] > y[2]} )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foram encontrados valoes na tabela SE1 (Tํtulos), caso contrario,ณ
//ณpreenche o Listbox com valores em branco.                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if Len(aListSE1) == 0
	Aadd(aListSE1, {"","","","","","","","","","","","","",""} )
endif

oListSE1:SetArray(aListSE1)
oListSE1:bLine := { || { iif( aListSE1[oListSE1:nAt,09]==aListSE1[oListSE1:nAt,07],oGreen,iif(Val(aListSE1[oListSE1:nAt,09]) == 0,oRed,oBlue)),;
aListSE1[oListSE1:nAt,01]	,;
aListSE1[oListSE1:nAt,02],;
aListSE1[oListSE1:nAt,03],;
aListSE1[oListSE1:nAt,04],;
aListSE1[oListSE1:nAt,05],;
aListSE1[oListSE1:nAt,06],;
aListSE1[oListSE1:nAt,07],;
aListSE1[oListSE1:nAt,08],;
aListSE1[oListSE1:nAt,09],;
aListSE1[oListSE1:nAt,10],;
aListSE1[oListSE1:nAt,11],;
aListSE1[oListSE1:nAt,12],;
aListSE1[oListSE1:nAt,13],;
aListSE1[oListSE1:nAt,14] }}

@ 160,158 BUTTON STR0189 SIZE 50,10 ACTION; //"Baixa Total"
ATransBol(aListSE1[oListSE1:nAt,01],;
aListSE1[oListSE1:nAt,02],;
aListSE1[oListSE1:nAt,03],;
aListSE1[oListSE1:nAt,04],;
aListSE1[oListSE1:nAt,05],;
aListSE1[oListSE1:nAt,06],;
Val(StrTran(aListSE1[oListSE1:nAt,07],".","")),;
aListSE1[oListSE1:nAt,08],;
Val(StrTran(aListSE1[oListSE1:nAt,09],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,10],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,11],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,12],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,13],".","")),1) OF oDlgBol PIXEL  // "Liquidar Tํtulos"

@ 160,210 BUTTON STR0190 SIZE 50,10 ACTION; //"Baixa Parcial"
ATransBol(aListSE1[oListSE1:nAt,01],;
aListSE1[oListSE1:nAt,02],;
aListSE1[oListSE1:nAt,03],;
aListSE1[oListSE1:nAt,04],;
aListSE1[oListSE1:nAt,05],;
aListSE1[oListSE1:nAt,06],;
Val(StrTran(aListSE1[oListSE1:nAt,07],".","")),;
aListSE1[oListSE1:nAt,08],;
Val(StrTran(aListSE1[oListSE1:nAt,09],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,10],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,11],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,12],".","")),;
Val(StrTran(aListSE1[oListSE1:nAt,13],".","")),2) OF oDlgBol PIXEL  // "Liquidar Tํtulos" 

oDlgBol:bInit := {|| EnchoiceBar(oDlgBol, { || nOpca := 1,oDlgBol:End() }, { || oDlgBol:End() },,aButtons) }
oDlgBol:Activate()

if nOpca == 1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChamada da rotina de Grava็ใo de Dadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Begin Transaction
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava todas altera็๕es efetuadas no ListBoxณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACGravaBlT(aListSE1)
	
	End Transaction
endif
RestArea(aArea)

Return lRet 
  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATransBol บAutor  ณDenis D. Almeida    บ Data ณ  12/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua transa็๕es com Boletos antes de efetuar algum tipo deบฑฑ
ฑฑบ          ณmovimenta็ใo                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ATransBol(cPrefixo,cNum,cNaturez,dEmissao,dVenc,dVencR,nValor,dBaixa,nSaldo,nValJur,nMult,nVlBolsa,nFies,nType)

Local lRet       := .T.
Local oDlgConsCons,oGrpPrinc,oSTitulo,oGTitulo,oSEmiss,oGet5,oSay6,oGVencim,oSVencimen,oSCliente,oGCliente,oSNome,oGNom,oGrpBaixa,oSBanco,oSAgencia,oSConta,oGrpValor,oGetBanco,oGetAgencia,oGetConta,oGetHist,oSay26,oSOrig,oGetVlOrigin,oSMulta,oSPerman,oGetMulta,oGetPerman,oSBaixa,oGetVlBaixa,oSBtnOK,oSBtnC
Local cCliente   := ""
Local cNome      := ""
Local cSaldo     := Space(Tamsx3("E1_SALDO")[1])
Local cBanco     := ""
Local cAgencia   := ""
Local cConta     := ""
Local nOpc       := 2   //Nใo efetua troca no array
Local nPos       := 0
Local nPos2      := 0
Local nPosDel    := 0
Local nSald      := Space(Tamsx3("E1_SALDO")[1])
Local nValJu     := Space(Tamsx3("E1_JUROS")[1])
Local nMul       := Space(Tamsx3("E1_VLMULTA")[1])
Local nValorAnt  := 0
Local nMultaReal := 0
Local nJurReal   := 0

Default dEmissao   := dDatabase
Default dVenc      := dDatabase
Default dVencR     := dDatabase
Default nValor     := 0
Default dBaixa     := dDatabase
Default nSaldo     := 0
Default nValJur    := 0
Default nMult      := 0
Default nVlBolsa   := 0
Default nFies      := 0

if cNumComp <> cNum
	nDescSald := 0
	nValorTot := 0
	nSaldTot  := 0
	if Len(aValDel) > 0
		nPosDel   := Ascan( aValDel , { |x| AllTrim(x[2]) == Alltrim(cNum) } )
		if nPosDel > 0
			nDescSald := aValDel[nPosDel,3] //Saldo Anterior
			nSaldTot  := nDescSald
			nValorTot := nValor+aValDel[nPosDel,4]+aValDel[nPosDel,5]
		endif
	endif
	cNumComp  := cNum
endif

DbSelectArea("SE1")

if nSaldo == 0 .and. nType # 3
	if nType # 3
		Aviso(STR0191,STR0192,{"OK"}) //"Aviso"###"Tํtulos baixados nใo devem sofrer altera็๕es, para isto cancele a Baixa do mesmo e prosiga com as opera็๕es !"
		lRet := .F.
	elseif nType == 3 .and. nSaldo # 0
		Aviso(STR0191,STR0193,{"OK"}) //"Aviso"###"O Estorno da Baixa s๓ pode ser efetuado em Tํtulos com Status Baixado !"
		lRet := .F.
	endif
else
	if nType == 3 .and. nSaldo # 0
		Aviso(STR0191,STR0193,{"OK"}) //"O Estorno da Baixa s๓ pode ser efetuado em Tํtulos com Status Baixado !" //"Aviso"
		lRet := .F.
	else
		if Empty(dEmissao) .or. Empty(dVenc) .or. Empty(nValor) .or. Empty(dVencR)
			Aviso(STR0191,STR0194,{"OK"}) //"Aviso"###"Os valores passados estใo incorretos, retorne e passe os valores conforme documenta็ใo da rotina descrita no DEM !"
			lRet := .F.
		else
			cCliente 	:= Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_CLIENTE")
			cNome    	:= Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_NOMCLI")
			cBanco   	:= Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_PORTADO")
			cAgencia 	:= Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_AGEDEP")
			cConta   	:= Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_CONTA")
			nMultaReal  := Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_VLMULTA")
			nJurReal    := Posicione("SE1",1,xFilial("SE1")+cPrefixo+cNum,"E1_VALJUR")
			if Empty(dBaixa)
				nValorTot   := nValor+nMultaReal+nJurReal
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณValores com Baixa Parcialณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
				nValorTot   := (nValor-nSaldo)       //Valor Pago Parcialmente
				nValorTot   := (nValor - nValorTot)  //Valor Saldo
				nValorTot   :=  nValorTot+nMultaReal+nJurReal
			endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMontagem de Estruturaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oDlgCons := MSDIALOG():Create()
			oDlgCons:cName := "oDlgCons"
			oDlgCons:cCaption := STR0195 //"Detalhamento de Situa็ใo"
			oDlgCons:nLeft := 0
			oDlgCons:nTop := 0
			oDlgCons:nWidth := 498
			oDlgCons:nHeight := 266
			oDlgCons:lShowHint := .F.
			oDlgCons:lCentered := .T.
			
			oGrpPrinc := TGROUP():Create(oDlgCons)
			oGrpPrinc:cName := "oGrpPrinc"
			oGrpPrinc:cCaption := STR0196 //"Principal"
			oGrpPrinc:nLeft := 3
			oGrpPrinc:nTop := 2
			oGrpPrinc:nWidth := 484
			oGrpPrinc:nHeight := 72
			oGrpPrinc:lShowHint := .F.
			oGrpPrinc:lReadOnly := .F.
			oGrpPrinc:Align := 0
			oGrpPrinc:lVisibleControl := .T.
			
			oSTitulo := TSAY():Create(oDlgCons)
			oSTitulo:cName := "oSTitulo"
			oSTitulo:cCaption := STR0197 //"Tํtulo"
			oSTitulo:nLeft := 10
			oSTitulo:nTop := 20
			oSTitulo:nWidth := 35
			oSTitulo:nHeight := 17
			oSTitulo:lShowHint := .F.
			oSTitulo:lReadOnly := .F.
			oSTitulo:Align := 0
			oSTitulo:lVisibleControl := .T.
			oSTitulo:lWordWrap := .F.
			oSTitulo:lTransparent := .F.
			
			oGTitulo := TGET():Create(oDlgCons)
			oGTitulo:cName := "oGTitulo"
			oGTitulo:nLeft := 46
			oGTitulo:nTop := 18
			oGTitulo:nWidth := 84
			oGTitulo:nHeight := 19
			oGTitulo:lShowHint := .F.
			oGTitulo:lReadOnly := .F.
			oGTitulo:Align := 0
			oGTitulo:cVariable := "cNum"
			oGTitulo:bSetGet := {|u| If(PCount()>0,cNum:=u,cNum) }
			oGTitulo:lVisibleControl := .T.
			oGTitulo:lPassword := .F.
			oGTitulo:lHasButton := .F.
			oGTitulo:bWhen := {|| .F. }
			
			oSEmiss := TSAY():Create(oDlgCons)
			oSEmiss:cName := "oSEmiss"
			oSEmiss:cCaption := STR0198 //"Emissao"
			oSEmiss:nLeft := 136
			oSEmiss:nTop := 20
			oSEmiss:nWidth := 41
			oSEmiss:nHeight := 17
			oSEmiss:lShowHint := .F.
			oSEmiss:lReadOnly := .F.
			oSEmiss:Align := 0
			oSEmiss:lVisibleControl := .T.
			oSEmiss:lWordWrap := .F.
			oSEmiss:lTransparent := .F.
			
			oGet5 := TGET():Create(oDlgCons)
			oGet5:cName := "oGet5"
			oGet5:nLeft := 178
			oGet5:nTop := 18
			oGet5:nWidth := 89
			oGet5:nHeight := 19
			oGet5:lShowHint := .F.
			oGet5:lReadOnly := .F.
			oGet5:Align := 0
			oGet5:cVariable := "dEmissao"
			oGet5:bSetGet := {|u| If(PCount()>0,dEmissao:=u,dEmissao) }
			oGet5:lVisibleControl := .T.
			oGet5:lPassword := .F.
			oGet5:Picture := PesqPict("SE1","E1_EMISSAO")
			oGet5:lHasButton := .F.
			oGet5:bWhen := {|| .F. }
			
			oSay6 := TSAY():Create(oDlgCons)
			oSay6:cName := "oSay6"
			oSay6:cCaption := "oSay6"
			oSay6:nLeft := 212
			oSay6:nTop := 99
			oSay6:nWidth := 65
			oSay6:nHeight := 0
			oSay6:lShowHint := .F.
			oSay6:lReadOnly := .F.
			oSay6:Align := 0
			oSay6:lVisibleControl := .T.
			oSay6:lWordWrap := .F.
			oSay6:lTransparent := .F.
			
			oGVencim := TGET():Create(oDlgCons)
			oGVencim:cName := "oGVencim"
			oGVencim:nLeft := 339
			oGVencim:nTop := 19
			oGVencim:nWidth := 107
			oGVencim:nHeight := 21
			oGVencim:lShowHint := .F.
			oGVencim:lReadOnly := .F.
			oGVencim:Align := 0
			oGVencim:cVariable := "dVenc"
			oGVencim:bSetGet := {|u| If(PCount()>0,dVenc:=u,dVenc) }
			oGVencim:lVisibleControl := .T.
			oGVencim:lPassword := .F.
			oGVencim:Picture := PesqPict("SE1","E1_VENCTO")
			oGVencim:lHasButton := .F.
			oGVencim:bWhen := {|| .F. }
			
			oSVencimen := TSAY():Create(oDlgCons)
			oSVencimen:cName := "oSVencimen"
			oSVencimen:cCaption := STR0199 //"Vencimento"
			oSVencimen:nLeft := 273
			oSVencimen:nTop := 19
			oSVencimen:nWidth := 66
			oSVencimen:nHeight := 17
			oSVencimen:lShowHint := .F.
			oSVencimen:lReadOnly := .F.
			oSVencimen:Align := 0
			oSVencimen:lVisibleControl := .T.
			oSVencimen:lWordWrap := .F.
			oSVencimen:lTransparent := .F.
			
			oSCliente := TSAY():Create(oDlgCons)
			oSCliente:cName := "oSCliente"
			oSCliente:cCaption := STR0200 //"Cliente"
			oSCliente:nLeft := 10
			oSCliente:nTop := 44
			oSCliente:nWidth := 36
			oSCliente:nHeight := 17
			oSCliente:lShowHint := .F.
			oSCliente:lReadOnly := .F.
			oSCliente:Align := 0
			oSCliente:lVisibleControl := .T.
			oSCliente:lWordWrap := .F.
			oSCliente:lTransparent := .F.
			
			oGCliente := TGET():Create(oDlgCons)
			oGCliente:cName := "oGCliente"
			oGCliente:nLeft := 46
			oGCliente:nTop := 42
			oGCliente:nWidth := 54
			oGCliente:nHeight := 19
			oGCliente:lShowHint := .F.
			oGCliente:lReadOnly := .F.
			oGCliente:Align := 0
			oGCliente:cVariable := "cCliente"
			oGCliente:bSetGet := {|u| If(PCount()>0,cCliente:=u,cCliente) }
			oGCliente:lVisibleControl := .T.
			oGCliente:lPassword := .F.
			oGCliente:lHasButton := .F.
			oGCliente:bWhen := {|| .F. }
			
			oSNome := TSAY():Create(oDlgCons)
			oSNome:cName := "oSNome"
			oSNome:cCaption := STR0078 //"Nome"
			oSNome:nLeft := 138
			oSNome:nTop := 44
			oSNome:nWidth := 38
			oSNome:nHeight := 17
			oSNome:lShowHint := .F.
			oSNome:lReadOnly := .F.
			oSNome:Align := 0
			oSNome:lVisibleControl := .T.
			oSNome:lWordWrap := .F.
			oSNome:lTransparent := .F.
			
			oGNom := TGET():Create(oDlgCons)
			oGNom:cName := "oGNom"
			oGNom:nLeft := 178
			oGNom:nTop := 42
			oGNom:nWidth := 268
			oGNom:nHeight := 19
			oGNom:lShowHint := .F.
			oGNom:lReadOnly := .F.
			oGNom:Align := 0
			oGNom:cVariable := "cNome"
			oGNom:bSetGet := {|u| If(PCount()>0,cNome:=u,cNome) }
			oGNom:lVisibleControl := .T.
			oGNom:lPassword := .F.
			oGNom:lHasButton := .F.
			oGNom:bWhen := {|| .F. }
			
			oGrpBaixa := TGROUP():Create(oDlgCons)
			oGrpBaixa:cName := "oGrpBaixa"
			oGrpBaixa:cCaption := STR0201 //"Detalhamento"
			oGrpBaixa:nLeft := 3
			oGrpBaixa:nTop := 75
			oGrpBaixa:nWidth := 220
			oGrpBaixa:nHeight := 127
			oGrpBaixa:lShowHint := .F.
			oGrpBaixa:lReadOnly := .F.
			oGrpBaixa:Align := 0
			oGrpBaixa:lVisibleControl := .T.
			
			oSBanco := TSAY():Create(oDlgCons)
			oSBanco:cName := "oSBanco"
			oSBanco:cCaption := STR0202 //"Banco"
			oSBanco:nLeft := 12
			oSBanco:nTop := 94
			oSBanco:nWidth := 52
			oSBanco:nHeight := 17
			oSBanco:lShowHint := .F.
			oSBanco:lReadOnly := .F.
			oSBanco:Align := 0
			oSBanco:lVisibleControl := .T.
			oSBanco:lWordWrap := .F.
			oSBanco:lTransparent := .F.
			
			oSAgencia := TSAY():Create(oDlgCons)
			oSAgencia:cName := "oSAgencia"
			oSAgencia:cCaption := STR0203 //"Ag๊ncia"
			oSAgencia:nLeft := 12
			oSAgencia:nTop := 118
			oSAgencia:nWidth := 52
			oSAgencia:nHeight := 17
			oSAgencia:lShowHint := .F.
			oSAgencia:lReadOnly := .F.
			oSAgencia:Align := 0
			oSAgencia:lVisibleControl := .T.
			oSAgencia:lWordWrap := .F.
			oSAgencia:lTransparent := .F.
			
			oSConta := TSAY():Create(oDlgCons)
			oSConta:cName := "oSConta"
			oSConta:cCaption := STR0204 //"Conta"
			oSConta:nLeft := 10
			oSConta:nTop := 141
			oSConta:nWidth := 52
			oSConta:nHeight := 17
			oSConta:lShowHint := .F.
			oSConta:lReadOnly := .F.
			oSConta:Align := 0
			oSConta:lVisibleControl := .T.
			oSConta:lWordWrap := .F.
			oSConta:lTransparent := .F.
			
			oGrpValor := TGROUP():Create(oDlgCons)
			oGrpValor:cName := "oGrpValor"
			oGrpValor:cCaption := STR0205 //"Valores relativos"
			oGrpValor:nLeft := 225
			oGrpValor:nTop := 75
			oGrpValor:nWidth := 262
			oGrpValor:nHeight := 127
			oGrpValor:lShowHint := .F.
			oGrpValor:lReadOnly := .F.
			oGrpValor:Align := 0
			oGrpValor:lVisibleControl := .T.
			
			oGetBanco := TGET():Create(oDlgCons)
			oGetBanco:cName := "oGetBanco"
			oGetBanco:nLeft := 65
			oGetBanco:nTop := 92
			oGetBanco:nWidth := 53
			oGetBanco:nHeight := 19
			oGetBanco:lShowHint := .F.
			oGetBanco:lReadOnly := .F.
			oGetBanco:Align := 0
			oGetBanco:lVisibleControl := .T.
			oGetBanco:lPassword := .F.
			oGetBanco:lHasButton := .F.
			oGetBanco:cVariable := "cBanco"
			oGetBanco:bSetGet := {|u| If(PCount()>0,cBanco:=u,cBanco) }
			oGetBanco:bWhen := {|| .F. }
			
			oGetAgencia := TGET():Create(oDlgCons)
			oGetAgencia:cName := "oGetAgencia"
			oGetAgencia:nLeft := 65
			oGetAgencia:nTop := 115
			oGetAgencia:nWidth := 67
			oGetAgencia:nHeight := 19
			oGetAgencia:lShowHint := .F.
			oGetAgencia:lReadOnly := .F.
			oGetAgencia:Align := 0
			oGetAgencia:lVisibleControl := .T.
			oGetAgencia:lPassword := .F.
			oGetAgencia:lHasButton := .F.
			oGetAgencia:cVariable := "cAgencia"
			oGetAgencia:bSetGet := {|u| If(PCount()>0,cAgencia:=u,cAgencia) }
			oGetAgencia:bWhen := {|| .F. }
			
			oGetConta := TGET():Create(oDlgCons)
			oGetConta:cName := "oGetConta"
			oGetConta:nLeft := 65
			oGetConta:nTop := 140
			oGetConta:nWidth := 67
			oGetConta:nHeight := 19
			oGetConta:lShowHint := .F.
			oGetConta:lReadOnly := .F.
			oGetConta:Align := 0
			oGetConta:lVisibleControl := .T.
			oGetConta:lPassword := .F.
			oGetConta:lHasButton := .F.
			oGetConta:cVariable := "cConta"
			oGetConta:bSetGet := {|u| If(PCount()>0,cConta:=u,cConta) }
			oGetConta:bWhen := {|| .F. }
			
			oGetHist := TGET():Create(oDlgCons)
			oGetHist:cName := "oGetHist"
			oGetHist:nLeft := 65
			oGetHist:nTop := 165
			oGetHist:nWidth := 155
			oGetHist:nHeight := 19
			oGetHist:lShowHint := .F.
			oGetHist:lReadOnly := .F.
			oGetHist:Align := 0
			oGetHist:lVisibleControl := .T.
			oGetHist:lPassword := .F.
			oGetHist:lHasButton := .F.
			
			oSay26 := TSAY():Create(oDlgCons)
			oSay26:cName := "oSay26"
			oSay26:cCaption := STR0206 //"Historico"
			oSay26:nLeft := 10
			oSay26:nTop := 168
			oSay26:nWidth := 55
			oSay26:nHeight := 17
			oSay26:lShowHint := .F.
			oSay26:lReadOnly := .F.
			oSay26:Align := 0
			oSay26:lVisibleControl := .T.
			oSay26:lWordWrap := .F.
			oSay26:lTransparent := .F.
			
			oSOrig := TSAY():Create(oDlgCons)
			oSOrig:cName := "oSOrig"
			oSOrig:cCaption := STR0207 //"Valor Original"
			oSOrig:nLeft := 236
			oSOrig:nTop := 94
			oSOrig:nWidth := 65
			oSOrig:nHeight := 17
			oSOrig:lShowHint := .F.
			oSOrig:lReadOnly := .F.
			oSOrig:Align := 0
			oSOrig:lVisibleControl := .T.
			oSOrig:lWordWrap := .F.
			oSOrig:lTransparent := .F.
			
			oGetVlOrigin := TGET():Create(oDlgCons)
			oGetVlOrigin:cName := "oGetVlOrigin"
			oGetVlOrigin:nLeft := 329
			oGetVlOrigin:nTop := 92
			oGetVlOrigin:nWidth := 121
			oGetVlOrigin:nHeight := 19
			oGetVlOrigin:lShowHint := .F.
			oGetVlOrigin:lReadOnly := .F.
			oGetVlOrigin:Align := 0
			oGetVlOrigin:lVisibleControl := .T.
			oGetVlOrigin:cVariable := "nValor"
			oGetVlOrigin:bSetGet := {|u| If(PCount()>0,nValor:=u,nValor) }
			oGetVlOrigin:lPassword := .F.
			oGetVlOrigin:Picture := PesqPict("SE1","E1_VALOR")
			oGetVlOrigin:lHasButton := .T.
			oGetVlOrigin:bWhen := {|| .F. }
			
			oSMulta := TSAY():Create(oDlgCons)
			oSMulta:cName := "oSMulta"
			oSMulta:cCaption := STR0208 //"Multa"
			oSMulta:nLeft := 236
			oSMulta:nTop := 116
			oSMulta:nWidth := 65
			oSMulta:nHeight := 17
			oSMulta:lShowHint := .F.
			oSMulta:lReadOnly := .F.
			oSMulta:Align := 0
			oSMulta:lVisibleControl := .T.
			oSMulta:lWordWrap := .F.
			oSMulta:lTransparent := .F.
			
			oSPerman := TSAY():Create(oDlgCons)
			oSPerman:cName := "oSPerman"
			oSPerman:cCaption := STR0209 //"Tx. Permanencia"
			oSPerman:nLeft := 236
			oSPerman:nTop := 140
			oSPerman:nWidth := 82
			oSPerman:nHeight := 17
			oSPerman:lShowHint := .F.
			oSPerman:lReadOnly := .F.
			oSPerman:Align := 0
			oSPerman:lVisibleControl := .T.
			oSPerman:lWordWrap := .F.
			oSPerman:lTransparent := .F.
			
			oGetMulta := TGET():Create(oDlgCons)
			oGetMulta:cName := "oGetMulta"
			oGetMulta:nLeft := 329
			oGetMulta:nTop := 115
			oGetMulta:nWidth := 121
			oGetMulta:nHeight := 19
			oGetMulta:lShowHint := .F.
			oGetMulta:lReadOnly := .F.
			oGetMulta:Align := 0
			oGetMulta:lVisibleControl := .T.
			oGetMulta:Picture := PesqPict("SE1","E1_VLMULTA")
			oGetMulta:cVariable := "nMult"
			oGetMulta:bSetGet := {|u| If(PCount()>0,nMult:=u,nMult) }
			oGetMulta:lPassword := .F.
			oGetMulta:lHasButton := .T.
			oGetMulta:bChange := {|| ACValSald(nMult,nValJur,@nSaldo,@oGetVlBaixa,nMultaReal,nValor,nJurReal) }
			if nType == 2
				oGetMulta:bWhen := {|| .T. }
			else
				oGetMulta:bWhen := {|| .F. }
			endif
			
			oGetPerman := TGET():Create(oDlgCons)
			oGetPerman:cName := "oGetPerman"
			oGetPerman:nLeft := 329
			oGetPerman:nTop := 138
			oGetPerman:nWidth := 121
			oGetPerman:nHeight := 19
			oGetPerman:lShowHint := .F.
			oGetPerman:lReadOnly := .F.
			oGetPerman:Align := 0
			oGetPerman:lVisibleControl := .T.
			oGetPerman:Picture := PesqPict("SE1","E1_JUROS")
			oGetPerman:cVariable := "nValJur"
			oGetPerman:bSetGet := {|u| If(PCount()>0,nValJur:=u,nValJur) }
			oGetPerman:lPassword := .F.
			oGetPerman:lHasButton := .T.
			oGetPerman:bChange := {|| ACValSald(nMult,nValJur,@nSaldo,@oGetVlBaixa,nMultaReal,nValor,nJurReal) }
			if nType == 2
				oGetPerman:bWhen := {|| .T. }
			else
				oGetPerman:bWhen := {|| .F. }
			endif
			
			oSBaixa := TSAY():Create(oDlgCons)
			oSBaixa:cName := "oSBaixa"
			oSBaixa:cCaption := STR0210 //"Valor Baixado"
			oSBaixa:nLeft := 236
			oSBaixa:nTop := 164
			oSBaixa:nWidth := 65
			oSBaixa:nHeight := 17
			oSBaixa:lShowHint := .F.
			oSBaixa:lReadOnly := .F.
			oSBaixa:Align := 0
			oSBaixa:lVisibleControl := .T.
			oSBaixa:lWordWrap := .F.
			oSBaixa:lTransparent := .F.
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSoma valor dos Juros + valor multaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nSaldo := nSaldo+nMult+nValJur
			
			oGetVlBaixa := TGET():Create(oDlgCons)
			oGetVlBaixa:cName := "oGetVlBaixa"
			oGetVlBaixa:nLeft := 329
			oGetVlBaixa:nTop := 161
			oGetVlBaixa:nWidth := 121
			oGetVlBaixa:nHeight := 19
			oGetVlBaixa:lShowHint := .F.
			oGetVlBaixa:lReadOnly := .F.
			oGetVlBaixa:Align := 0
			oGetVlBaixa:lVisibleControl := .T.
			oGetVlBaixa:lPassword := .F.
			oGetVlBaixa:lHasButton := .T.
			oGetVlBaixa:Picture := PesqPict("SE1","E1_SALDO")
			oGetVlBaixa:cVariable := "nSaldo"
			oGetVlBaixa:bSetGet := {|u| If(PCount()>0,nSaldo:=u,nSaldo) }
			oGetVlBaixa:bChange := {|| ACMultJur(@nMult,nValJur,nSaldo,@oGetMulta,nMultaReal,nValor,nJurReal) }
			if nType == 2
				oGetVlBaixa:bWhen := {|| .T. }
			elseif nType == 3
				oGetVlBaixa:bWhen := {|| .T. }
			else
				oGetVlBaixa:bWhen := {|| .F. }
			endif
			
			oSBtnOK := SBUTTON():Create(oDlgCons)
			oSBtnOK:cName := "oSBtnOK"
			oSBtnOK:cCaption := STR0174 //"Confirmar"
			oSBtnOK:nLeft := 380
			oSBtnOK:nTop := 201
			oSBtnOK:nWidth := 54
			oSBtnOK:nHeight := 20
			oSBtnOK:lShowHint := .F.
			oSBtnOK:lReadOnly := .F.
			oSBtnOK:Align := 0
			oSBtnOK:lVisibleControl := .T.
			oSBtnOK:nType := 1
			oSBtnOK:bAction := {|| nOpc := 1, oDlgCons:End() }
			
			oSBtnC := SBUTTON():Create(oDlgCons)
			oSBtnC:cName := "oSBtnC"
			oSBtnC:cCaption := STR0170 //"Cancelar"
			oSBtnC:nLeft := 434
			oSBtnC:nTop := 201
			oSBtnC:nWidth := 52
			oSBtnC:nHeight := 20
			oSBtnC:lShowHint := .F.
			oSBtnC:lReadOnly := .F.
			oSBtnC:Align := 0
			oSBtnC:lVisibleControl := .T.
			oSBtnC:nType := 2
			oSBtnC:bAction := {|| nOpc := 2, oDlgCons:End() }
			
			oDlgCons:Activate()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se informa็๕es foram confirmadas durante valida็ใo de dados referentes ao boletoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if nOpc == 1
				nValorAnt := nValor
				nValor    := nValor+nValJur+nMult
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณPega registro existente no Array com dados pertinentes ao registro alteradoณ
				//ณDeleta o mesmo do array, insere-o novamente com valores alterados          ณ
				//ณOrdena o array, e insere as informa็๕es no ListBox atualizando-as          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if nValor < nSaldo
					Aviso(STR0191,STR0211,{"OK"}) //"Aviso"###"Valor do Saldo nใo deve ser maior do que o Valor do Tํtulo !"
					lRet := .F.
				else
					nPos := Ascan( aListSE1 , { |x| AllTrim(x[2]) == Alltrim(cNum) } )
					nPos2 := Ascan( aValDel , { |x| AllTrim(x[2]) == Alltrim(cNum) } )
					
					if nPos2 > 0
						aDel( aValDel, nPos2 )
						aSize( aValDel, len( aValDel ) - 1 )
					endif
					
					if nPos > 0
						nSaldTot += nSaldo
						aADD(aValDel,  {aListSE1[nPos,1],aListSE1[nPos,2],nSaldTot,nMult,nValJur} )
						aDel( aListSE1, nPos )
						aSize( aListSE1, len( aListSE1 ) - 1 )
					endif
					nDescSald += nSaldo
					if nDescSald <= nValorTot
						nSaldo := nDescSald
					endif
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAdiciona novo valor no Arrayณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					Aadd( aListSE1, { 	cPrefixo,;
					cNum,;
					cNaturez,;
					Transform(dEmissao,PesqPict("SE1","E1_EMISSAO")),;
					Transform(dVenc,PesqPict("SE1","E1_VENCTO")),;
					Transform(dVencR,PesqPict("SE1","E1_VENCREA")),;
					Transform(nValorAnt,PesqPict("SE1","E1_VALOR")),;
					Transform(dDatabase,PesqPict("SE1","E1_BAIXA")),;
					Transform(nValorTot-nSaldo,PesqPict("SE1","E1_SALDO")),;
					Transform(nValJur,PesqPict("SE1","E1_VALJUR")),;
					Transform(nMult,PesqPict("SE1","E1_VLMULTA")),;
					Transform(nVlBolsa,PesqPict("SE1","E1_VLBOLSA")),;
					Transform(nFies,PesqPict("SE1","E1_VLFIES")),;
					Transform(nValorTot,PesqPict("SE1","E1_VALLIQ")) } )
					//Ordena o Array
					aListSE1 := aSort( aListSE1,,, {|x,y| x[2] > y[2]} )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerifica se foram encontrados valoes na tabela SE1 (Tํtulos), caso contrario,ณ
					//ณpreenche o Listbox com valores em branco.                                    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if Len(aListSE1) == 0
						Aadd(aListSE1, {"","","","","","","","","","","","","","",""} )
					endif
					
					oListSE1:SetArray(aListSE1)
					oListSE1:bLine := { || { iif( aListSE1[oListSE1:nAt,09]==aListSE1[oListSE1:nAt,07],oGreen,iif(Val(aListSE1[oListSE1:nAt,09]) == 0,oRed,oBlue)),;
					aListSE1[oListSE1:nAt,01]	,;
					aListSE1[oListSE1:nAt,02],;
					aListSE1[oListSE1:nAt,03],;
					aListSE1[oListSE1:nAt,04],;
					aListSE1[oListSE1:nAt,05],;
					aListSE1[oListSE1:nAt,06],;
					aListSE1[oListSE1:nAt,07],;
					aListSE1[oListSE1:nAt,08],;
					aListSE1[oListSE1:nAt,09],;
					aListSE1[oListSE1:nAt,10],;
					aListSE1[oListSE1:nAt,11],;
					aListSE1[oListSE1:nAt,12],;
					aListSE1[oListSE1:nAt,13],;
					aListSE1[oListSE1:nAt,14] }}
					oListSE1:Refresh()
				endif
			else
				lRet := .F.
			endif
		endif
	endif
endif

Return lRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACValSald บAutor  ณDenis D. Almeida    บ Data ณ  12/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza os valores do campo Saldo                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACValSald(nMult,nValJur,nSaldo,oGetVlBaixa,nMultaReal,nValor,nJurReal)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFun็ใo responsแvel pela atualiza็ใo automatica do campo Saldoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nSaldo := nValor
nSaldo := nSaldo+nMult+nValJur
oGetVlBaixa:bSetGet := {|u| If(PCount()>0,nSaldo:=u,nSaldo) }
oGetVlBaixa:bWhen := {|| .T. }
oGetVlBaixa:Refresh()

Return .T.  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMultJur บAutor  ณDenis D. Almeida    บ Data ณ  12/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza os valores do campo Multa e Juros                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACMultJur(nMult,nValJur,nSaldo,oGetMulta,nMultaReal,nValor,nJurReal)

Local nValRest := 0
Local lRet     := .T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFun็ใo responsavel pela atualiza็ใo automatica do campo Multaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
if nSaldo == 0
   Aviso(STR0191,STR0212,{"OK"}) //"Aviso"###"Campo Saldo deve nใo deve possuir valor em branco (zero) !"
   lRet := .F.
else
//Valor para posterior quita็ใo de Multa e Juros
if nDescSald == 0
	nValRest := nSaldo
else
	nValRest := nDescSald
endif

nMult 	 := Iif(nValRest >= (nMultaReal+nJurReal),0,iif(nValRest==0,0,nMultaReal+nJurReal - nValRest)) 
oGetMulta:bSetGet := {|u| If(PCount()>0,nMult:=u,nMult) }
oGetMulta:bWhen := {|| .T. }
oGetMulta:Refresh()
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACLegBol  บAutor  ณDenis D. Almeida    บ Data ณ  12/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda 													  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACLegBol()
Local aLegenda	:= { {"BR_VERDE", STR0213 },{"BR_VERMELHO", STR0214 },{"BR_AZUL", STR0215 } } //"Tํtulo em Aberto"###"Tํtulo Baixado(nใo poderแ sofrer altera็๕es)"###"Pagamento Parcial"
BrwLegenda(STR0216,STR0068,aLegenda) //"Curso Padrใo"###"Legenda" //"Boletos X Situa็ใo"
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGravaBltบAutor  ณDenis D. Almeida    บ Data ณ  13/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava altera็๕es efetuadas no ListBox para os Titulos       บฑฑ
ฑฑบ          ณrelacionados                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGravaBlT(aListSE1)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Variaveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lRet       := .T.
Local nCnt       := 0
Local nPosDel 	 := 0
Local nSequencia
Local nSaldoV    := 0
Local cQuery     := ""
Local cArqTrb    := CriaTrab(,.F.) // Cria Arquivo de trabalho Temporario
Local nValor1    := 0
Local lDB2QRY 	 := "DB2"$Upper(TCGetDB())

if MsgYesNo(STR0217) //"As informa็๕es a seguir serใo gravadas na Base de Dados ! Deseja Prosseguir ?"
	//Posiciona na tabela SE1 buscando titulos existentes
	SE1->( dbSetOrder(1) )
	SE5->( dbSetOrder(7) )
	nSequencia := 1
	for nCnt := 1 To Len(aListSE1)
		SE1->( dbSeek(xFilial("SE1")+aListSE1[nCnt,1]+aListSE1[nCnt,2]) ) //Prefixo + Num
		if SE1->( Found() )
			SE1->( Reclock("SE1",.F.) )
			SE1->E1_SALDO   := Val(StrTran(aListSE1[nCnt,9],".",""))
			SE1->E1_VLMULTA := Val(StrTran(aListSE1[nCnt,11],".",""))
			SE1->E1_VALJUR  := Val(StrTran(aListSE1[nCnt,10],".",""))
			If Empty(SE1->E1_MOVIMEN)
				SE1->E1_MOVIMEN := cTOD(aListSE1[nCnt,8])  
			Endif
			If ! (aListSE1[nCnt][09]==aListSE1[nCnt][07]) // Grava data da baixa para Baixa Total ou Parcial
				SE1->E1_BAIXA   := dDatabase
			Endif				
		   	If Val(aListSE1[nCnt][09]) == 0 // O titulo s๓ ficara com status = B para Baixa Total
				SE1->E1_STATUS  := "B"			
			Else
				SE1->E1_STATUS  := "A"
			Endif

			SE1->( MsUnLock() )
			//Procura registro para verificar se o mesmo foi alterado para posterior inclusao nas movimenta็๕es bancarias
			nPosDel   := Ascan( aValDel , { |x| AllTrim(x[2]) == Alltrim(SE1->E1_NUM) } )
			// Posiciona para validar movimenta็๕es bancแrias
			cQuery := " SELECT " 
			If lDB2QRY
				cQuery += " cast( MAX(SE5.E5_SEQ) as Int ) + 1 SEQ "
			Else
				cQuery += " MAX(SE5.E5_SEQ)+1 SEQ "
			Endif
			cQuery += " FROM "+RetSqlName("SE5")+" SE5 "
			cQuery += " WHERE SE5.E5_FILIAL   = '"+xFilial("SE5")+"' "
			cQuery += " AND   SE5.D_E_L_E_T_ <>'*' "
			cQuery += " AND   SE5.E5_PREFIXO  = '"+SE1->E1_PREFIXO+"' "
			cQuery += " AND   SE5.E5_NUMERO   = '"+SE1->E1_NUM+"' "
			
			cQuery := ChangeQuery(cQuery)
			if Select(cArqTrb) > 0
				(cArqTrb)->( dbCloseArea() )
			endif
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
			TCSetField( cArqTrb, "SEQ", "C", 2, 0 )
			
			if (cArqTrb)->SEQ > 0
				nSequencia := (cArqTrb)->SEQ 
				//Lista Movimenta็๕es Bancแrias efetuadas e efetua a somat๓ria de valores pagos
				SE5->(dbSetOrder(7))	// Ordem: Prefixo + Numero + Parcela + Tipo + Cliente + Loja + Seq.
				SE5->(dbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
				While SE5->( !Eof() ) .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
					//Soma valores pagos e eefetua cแlculo
					nValor1 += SE5->E5_VALOR
					SE5->( dbSkip() )
				EndDo				
			endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณEfetua movimenta็๕es bancแrias para pagamentos antecipadosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if nPosDel > 0
				if SE1->E1_BAIXA == Ctod("  /  /  ")
					nSaldoV := (SE1->E1_VALOR-(SE1->E1_SALDO+SE1->E1_VLMULTA+SE1->E1_VALJUR))
				else
					if nValor1 > SE1->E1_SALDO
						nSaldoV := SE1->E1_VALOR - (nValor1 + SE1->E1_SALDO)
					else
						nSaldoV := SE1->E1_VALOR - (SE1->E1_SALDO + nValor1)
					endif
				endif
				if SE1->E1_VENCTO <= dDatabase
					RecLock("SE5", .T.)
					SE5->E5_FILIAL		:=	xFilial("SE5")
					SE5->E5_BANCO		:=	SE1->E1_PORTADO
					SE5->E5_AGENCIA		:=	SE1->E1_AGEDEP
					SE5->E5_CONTA		:=	SE1->E1_CONTA
					SE5->E5_DATA		:=	SE1->E1_EMISSAO
					SE5->E5_VALOR		:=	nSaldoV
					SE5->E5_NATUREZ		:=	SE1->E1_NATUREZ
					SE5->E5_LA			:=  "N"
					SE5->E5_RECPAG		:=	"R"
					SE5->E5_TIPO		:=	SE1->E1_TIPO
					SE5->E5_TIPODOC		:=	"VL"
					SE5->E5_HISTOR		:=	STR0226 //"Valor recebido sem titulo - Estorno Fin."
					SE5->E5_PREFIXO		:=	SE1->E1_PREFIXO
					SE5->E5_NUMERO		:=	SE1->E1_NUM
					SE5->E5_PARCELA		:=	SE1->E1_PARCELA
					SE5->E5_CLIFOR		:=	SE1->E1_CLIENTE
					SE5->E5_CLIENTE		:=	SE1->E1_CLIENTE
					SE5->E5_LOJA		:=	SE1->E1_LOJA
					SE5->E5_DTDIGIT		:=	dDataBase
					SE5->E5_MOTBX		:=  "NOR"
					SE5->E5_DTDISPO		:=  SE5->E5_DATA
					SE5->E5_VLMOED2		:=  nSaldoV
					SE5->E5_BENEF		:=  SE1->E1_NOMCLI
					SE5->E5_SITCOB		:=  "1"
					SE5->E5_SEQ         :=  StrZero(nSequencia,2)
					SE5->( MsUnlock() )
				endif
			endif
		else
			Aviso(STR0191,STR0218,{"OK"}) //"Aviso"###"Tํtulo nใo encontrado na Base de Dados ! Entre em contato com o Administrador do Sistema !"
			lRet := .F.
		endif
	next nCnt
else
	lRet := .F.
endif

Return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACEndJBE  บAutor  ณDenis D. Almeida    บ Data ณ  21/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista ultimas Ocorr๊ncias de Curso na JBE com valida็๕es    บฑฑ
ฑฑบ          ณpara posterior anแlise de reabertura de Matricula           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACEndJBE( cNumRA )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Variแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lRet      := .T.
Local aUltOcorr := {}  //Ultimas ocorrencias de Curso
Local nCont     := 0
Local oDlg,oSCurso,oCombCur,oGrpSel,oSBtn3,oSBtn2
Local nOpca

JBE->( dbSetOrder(1) )
JBE->( dbSeek(xFilial("JBE") + cNumRA ) )

while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA == xFilial("JBE")+cNumRA )
	if JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO == "9"//Cursos anteriores - Trancamento|Desist๊ncia|D้bitos Financeiros
		aAdd( aUltOcorr, JBE->JBE_CODCUR+" - "+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")  )
		aAdd( aRecnoC  , {JBE->( Recno() ),JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI,JBE->JBE_TURMA} )
		nCont++
	endif
	JBE->( dbSkip() )
end

if nCont == 0
	Aviso(STR0191,STR0227,{"OK"}) //"Aviso"###"Nใo foram encontradas ocorr๊ncias de Cursos com as seguintes situa็๕es: Trancamento, Desist๊ncia ou D้bitos Financeiros para este aluno.A Reabertura de Matricula s๓ pode ser efetuada nestas situa็๕es citadas anteriormente !"
	lRet := .F.
	Return
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria Window para sele็ใo de Cursos disponํveis para Reaberturaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oDlg := MSDIALOG():Create()
	oDlg:cName := "oDlg"
	oDlg:cCaption := STR0228 //"Reabertura de Matricula - Sele็ใo"
	oDlg:nLeft := 0
	oDlg:nTop := 0
	oDlg:nWidth := 478
	oDlg:nHeight := 106
	oDlg:lShowHint := .F.
	oDlg:lCentered := .T.
	
	oSCurso := TSAY():Create(oDlg)
	oSCurso:cName := "oSCurso"
	oSCurso:cCaption := STR0229 //"Cursos Disponํveis:"
	oSCurso:nLeft := 12
	oSCurso:nTop := 16
	oSCurso:nWidth := 101
	oSCurso:nHeight := 17
	oSCurso:lShowHint := .F.
	oSCurso:lReadOnly := .F.
	oSCurso:Align := 0
	oSCurso:lVisibleControl := .T.
	oSCurso:lWordWrap := .F.
	oSCurso:lTransparent := .F.
	
	oCombCur := TCOMBOBOX():Create(oDlg)
	oCombCur:cName := "oCombCur"
	oCombCur:nLeft := 112
	oCombCur:nTop := 13
	oCombCur:nWidth := 349
	oCombCur:nHeight := 21
	oCombCur:lShowHint := .F.
	oCombCur:lReadOnly := .F.
	oCombCur:Align := 0
	oCombCur:cVariable := "cCombC"
	oCombCur:bSetGet := {|u| If(PCount()>0, cCombC:=u, cCombC) }
	oCombCur:lVisibleControl := .T.
	oCombCur:nAt := 0
	
	oGrpSel := TGROUP():Create(oDlg)
	oGrpSel:cName := "oGrpSel"
	oGrpSel:cCaption := "Selecione"
	oGrpSel:nLeft := 3
	oGrpSel:nTop := 2
	oGrpSel:nWidth := 464
	oGrpSel:nHeight := 52
	oGrpSel:lShowHint := .F.
	oGrpSel:lReadOnly := .F.
	oGrpSel:Align := 0
	oGrpSel:lVisibleControl := .T.
	
	oSBtn2 := SBUTTON():Create(oDlg)
	oSBtn2:cName := "oSBtn2"
	oSBtn2:cCaption := ""
	oSBtn2:nLeft := 280
	oSBtn2:nTop := 056
	oSBtn2:nWidth := 52
	oSBtn2:nHeight := 22
	oSBtn2:lReadOnly := .F.
	oSBtn2:Align := 0
	oSBtn2:lVisibleControl := .T.
	oSBtn2:nType := 1
	oSBtn2:bLClicked := {|| nOpca:=1,oDlg:End() }
	
	oSBtn3 := SBUTTON():Create(oDlg)
	oSBtn3:cName := "oSBtn3"
	oSBtn3:cCaption := ""
	oSBtn3:nLeft := 340
	oSBtn3:nTop := 056
	oSBtn3:nWidth := 52
	oSBtn3:nHeight := 22
	oSBtn3:lReadOnly := .F.
	oSBtn3:Align := 0
	oSBtn3:cVariable := "nOpca"
	oSBtn3:bSetGet := {|u| If(PCount()>0,nOpca:=u,nOpca) }
	oSBtn3:lVisibleControl := .T.
	oSBtn3:nType := 2
	oSBtn3:bLClicked := {|| nOpca:=0,oDlg:End() }
	
	oCombCur:aItems := aUltOcorr
	oCombCur:SetFocus()
	if nCont == 1
	  oCombCur:Disable()
	endif
	oCombCur:Refresh()
	
	oDlg:Activate()
endif

if nOpca == 0
	lRet := .F.
endif

Return lRet  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCadAnGr บAutor  ณDenis D. Almeida    บ Data ณ  23/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณNos casos de Reabertura de Matricula gera a Anแlise de Gradeบฑฑ
ฑฑบ          ณCurricular para posterior efetiva็ใo                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACCadAnGr(cNumra, cCodCur, cPerlet, cHabili, cTurma)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ao de Variแveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lRet     := .T.
Local nCont    := 0
Local nSaveSX8 := GetSX8Len()
Local lSeekJCT
Local aCursos  := {}
Local nRecno   := 0
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcura por ๚ltima ocorr๊ncia de Curso Vigente na tabela JBEณ
//ณverificando ๚ltimo trancamento.                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JBE->( dbSetorder(1) )
JBE->( dbSeek( xFilial("JBE")+cNumra ) )		

while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA == xFilial("JBE")+cNumra )
	if JBE->JBE_ATIVO $ "4/7" //Trancamento / Desistencia
		aAdd( aCursos, { JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_TURMA,JBE->JBE_HABILI,JBE->JBE_DTMATR } )	
	endif 
	JBE->( dbSkip() )
end
aCursos := aSort( aCursos,,, {|x,y| x[6] < y[6]} )
if len(aCursos) > 0
	//Pega sempre maior data de Trancamento ou Desistencia para gera็ใo de Reabertura de Matrํcula
	//Considerando que esta foi efetuada no ultimo Curso Ativo do Aluno
	cNumra  := aCursos[len(aCursos),1]
	cCodCur := aCursos[len(aCursos),2]
	cPerlet := aCursos[len(aCursos),3]
	cHabili := aCursos[len(aCursos),5]
	cTurma  := aCursos[len(aCursos),4]
	//Atualiza Data de Matricula e Mensagem 
	JBE->( dbSeek( xFilial("JBE")+cNumra+cCodCur+cPerlet+cHabili+cTurma ) )
	if !Empty(Substr(JBE->JBE_MENSAG,RAt("#",JBE->JBE_MENSAG)+1)) 
		RecLock( "JBE", .F. )
		JBE->JBE_DTMATR := StoD(Substr(JBE->JBE_MENSAG,RAt("#",JBE->JBE_MENSAG)+1))
		JBE->JBE_MENSAG := "Reabertura de Matricula #"+DtoS(JBE->JBE_DTMATR)
		JBE->( MsUnlock() )
	endif
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณHeader da Anแlise de Grade Curricularณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JCS->( dbSetOrder(4) )
lSeek := JCS->( dbSeek( xFilial("JCS")+cNumra+cCodCur+cPerlet+cHabili+cTurma ) )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNใo Existe Anแlise de Grade para gera็ใo de Reabertura de Matrํcula para o Alunoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Begin Transaction
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava็ใo de Dados na tabela JCS - Header da Anแlise de Grade Curricularณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RecLock("JCS", !lSeek)
JCS->JCS_FILIAL  	:= xFilial("JCS")
JCS->JCS_NUMRA 	 	:= cNumra 
if !lSeek
	JCS->JCS_CODIGO 	:= GetSXENum("JCS", "JCS_CODIGO")
endif
JCS->JCS_CURPAD  	:= Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO")
JCS->JCS_VERSAO  	:= Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO"),"JAF_VERSAO") //Versao do Curso Padrao
JCS->JCS_CURSO 	 	:= cCodCur
JCS->JCS_SERIE	 	:= cPerlet
JCS->JCS_TURMA 	    := cTurma
JCS->JCS_HABILI 	:= cHabili
JCS->JCS_STATUS     := "1"      // Anแlise em Andamento  
JCS->JCS_ACEIAN     := "1"      // Anแlise em Andamento
if JCS->( FieldPos("JCS_DATA") ) > 0
	JCS->JCS_DATA       := dDatabase
endif
JCS->( MsUnLock() )

While (GetSX8Len() > nSaveSX8)
	ConfirmSX8()
End
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona na tabela JC7 procurando por todas as Disciplinas cursadas pelo Alunoณ
//ณno perํodo anterior ao Trancamento, Desist๊ncia ou D้bitos Financeiros.        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JC7->( dbSetOrder(1) )
JC7->( dbSeek(xFilial("JC7")+cNumra+cCodCur+cPerlet+cHabili+cTurma ) )

while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+cNumra+cCodCur+cPerlet+cHabili+cTurma )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEfetua grava็ใo de dados relativos as Disciplinas do Curso ณ
	//ณonde estแ sendo efetuada a Reabertura de Matricula para    ณ
	//ณposterior avalia็ใo e efeiva็ใo de Dados.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//Posicionando na tabela JCT - Disciplinas e Status da Anแlise de Grade Curricular
	JCT->( dbSetOrder(4) )
	lSeekJCT := JCT->( dbSeek(xFilial("JCT") + JCS->JCS_CODIGO + JC7->JC7_DISCIP + JC7->JC7_PERLET + JC7->JC7_HABILI) )
	//Efetua a grava็ใo das Disciplinas relevantes a Grade anterior do Aluno para posterior Analise de Grade
	RecLock("JCT", !lSeekJCT)
	JCT->JCT_FILIAL := xFilial("JCT")
	JCT->JCT_CODIGO := JCS->JCS_CODIGO
	JCT->JCT_NUMREQ := Space(TamSX3("JCT_NUMREQ")[1])//Adic็ใo sem ter a necessidade do Requerimento
	JCT->JCT_PERLET := JC7->JC7_PERLET
	JCT->JCT_DISCIP := JC7->JC7_DISCIP
	JCT->JCT_SITUAC := Posicione("JC7",1,xFilial("JC7")+cNumra+cCodCur+cPerlet+cHabili+cTurma+JC7->JC7_DISCIP,"JC7_SITDIS")
	JCT->JCT_MEDFIM := JC7->JC7_MEDFIM
	JCT->JCT_MEDCON := JC7->JC7_MEDCON
	JCT->JCT_DESMCO := JC7->JC7_DESMCO
	JCT->JCT_CODINS := JC7->JC7_CODINS
	JCT->JCT_ANOINS := JC7->JC7_ANOINS
	JCT->JCT_HABILI := JC7->JC7_HABILI
	JCT->( MsUnLock() )
	nCont++
	
	JC7->( dbSkip() )
end
End Transaction

Return lRet
  


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACReservAlunณ Autor ณ Denis D. Almeida           ณ Data ณ 24/02/06   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Gera uma reserva no curso, serie e turma informado              		ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 																		|ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACReservAlun( cNumra, cCurso, cPerLet, cHabilitacao, cTurma )

Local lRet		:= .T.

// Faz a reserva no curso e periodo letivo
lRet := ACTemVaga( cCurso, cPerLet, cHabilitacao, @cTurma )

If lRet
	
	Begin Transaction
	
	// Faz reserva no curso
	AcaVerJAR( cCurso, cPerLet, cHabilitacao, 1 )
	
	// Faz reserva na turma
	AcaVerJBO( cCurso, cPerLet, cHabilitacao, cTurma, 1 )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Reserva vaga nas disciplinas do curso e periodo letivo selecionado ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAS->( dbSetOrder( 1 ) )
	JAS->( dbSeek( xFilial( "JAS" ) + cCurso + cPerLet + cHabilitacao) )
	
	Do While JAS->( ! EoF() .and. JAS_CODCUR + JAS_PERLET + JAS->JAS_HABILI == cCurso + cPerLet + cHabilitacao)
		
		JBL->( dbSetOrder( 1 ) )
		JBL->( dbSeek( xFilial( "JBL" ) + JAS->( JAS_CODCUR + JAS_PERLET + JAS_HABILI + cTurma + JAS_CODDIS ) ) )
		
		While JBL->( ! EoF() .and. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL->JBL_HABILI + JBL_TURMA + JBL_CODDIS ==;
			xFilial( "JBL" ) + JAS->( JAS_CODCUR + JAS_PERLET + JAS_HABILI + cTurma + JAS_CODDIS ) )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Efetiva reserva da disciplina na sala de aula para disciplina que   ณ
			//ณ exija controle de vagas. JAE_CONVAG == "1".							ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JBL->(AcaVerJCE(	JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_CODDIS,;
			JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, JBL_DIASEM, JBL_HORA1, JBL_HORA2,1 ) )
			
			JBL->( dbSkip() )
			
		EndDo
		
		JAS->( dbSkip() )
		
	EndDo
	
	// Cria registro da reserva na tabela JBM.
	RecLock( "JBM", .T. )	
	JBM->JBM_FILIAL := xFilial( "JBM" )
	JBM->JBM_NUM    := GetSX8Num( "JBM", "JBM_NUM" )
	JBM->JBM_TIPO   := "2"
	JBM->JBM_CODIDE := cNumra
	JBM->JBM_DATA   := dDataBase
	JBM->JBM_CURSO  := cCurso
	JBM->JBM_PERLET := cPerLet
	JBM->JBM_HABILI := cHabilitacao
	JBM->JBM_TURMA  := cTurma
	JBM->JBM_NUMREQ := Space(Tamsx3("JBH_NUM")[1])	
	MsUnlock()
	
	ConfirmSX8()
	
	End Transaction
	
EndIf

Return( lRet ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGrAnExt บAutor  ณDenis D. Almeida    บ Data ณ  05/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Anแlise de Grade para Externos separadamente           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGrAnExt()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de Varํaveis Locaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lRet       := .T.
Local oDlgAn,oGrpAn,oSAnalise,oGCodAn,oCodExt
Local cGCodAn    := Space(Tamsx3("JCT_CODIGO")[1])
Local cQuery 	 := ""
Local cArqTrb	 := CriaTrab(, .F. )
Local nOpca3   	 := 0
Local lExistJA2  := .F.
Local aButtons   := {}

Private cCodExt  := Space(Tamsx3("JCT_DISCIP")[1])
//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria Windowณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
oDlgAn := MSDIALOG():Create()
oDlgAn:cName := "oDlgAn"
oDlgAn:cCaption := STR0230 //"Consulta de Anแlise" //"Consulta de Anแlise"
oDlgAn:nLeft := 0
oDlgAn:nTop := 0
oDlgAn:nWidth := 357
oDlgAn:nHeight := 150
oDlgAn:lShowHint := .F.
oDlgAn:lCentered := .T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria Grupo - Labelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrpAn := TGROUP():Create(oDlgAn)
oGrpAn:cName := "oGrpAn"
oGrpAn:cCaption := STR0231 //"Pesquisar Anแlise" //"Pesquisar Anแlise"
oGrpAn:nLeft := 3
oGrpAn:nTop := 26
oGrpAn:nWidth := 344
oGrpAn:nHeight := 86
oGrpAn:lShowHint := .F.
oGrpAn:lReadOnly := .F.
oGrpAn:Align := 0
oGrpAn:lVisibleControl := .T.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDescricao do Campoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSAnalise := TSAY():Create(oDlgAn)
oSAnalise:cName := "oSAnalise"
oSAnalise:cCaption := STR0232 //"C๓digo da Anแlise" //"C๓digo da Anแlise"
oSAnalise:nLeft := 11
oSAnalise:nTop := 64
oSAnalise:nWidth := 91
oSAnalise:nHeight := 17
oSAnalise:lShowHint := .F.
oSAnalise:lReadOnly := .F.
oSAnalise:Align := 0
oSAnalise:lVisibleControl := .T.
oSAnalise:lWordWrap := .F.
oSAnalise:lTransparent := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCodigo do Externo					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@  018,006 Say STR0233 Size 030,008 COLOR CLR_BLACK PIXEL OF oDlgAn //"Externo"
@  018,065 MsGet oCodExt Var cCodExt Size 047,006 PIXEL F3 "J73" OF oDlgAn
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCodigo da Anแlise					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@  030,065 MsGet oGCodAn Var cGCodAn Size 017,006 PIXEL F3 "J72" OF oDlgAn  

JCS->( dbSetOrder(5) )
JCS->( dbSeek(xFilial("JCS")+cGCodAn ) ) 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRotina para efetuar Manuten็๕es relativas a Anแlise de Grade para Externosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aButtons, {"PESQUISA",{|| if(!Empty(cGCodAn),ACAnaAceit( JCS->JCS_NUMRA,JCS->JCS_CURSO,JCS->JCS_SERIE,JCS->JCS_HABILI,JCS->JCS_TURMA ),Aviso(STR0153,STR0234,{"OK"})) },STR0235, STR0236 } )  //"Problema"###"Informe o c๓digo da Anแlise de Grade para prosseguir !"###"Manuten็ใo da Anแlise"###"Alt.Anali"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia valores para a MsDialogณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgAn:bInit := {|| EnchoiceBar(oDlgAn, { || nOpca3:=1,oDlgAn:End() }, { || oDlgAn:End() },,aButtons)}
oDlgAn:Activate()

if nOpca3 == 1
	//Busca Dados referentes a Analise de Grade para gera็ใo de matricula do Aluno
	JCS->( dbSetOrder(5) )
	JCS->( dbSeek(xFilial("JCS")+cGCodAn ) )
	//Busca Dados referentes a Analise de Grade para gera็ใo de matricula do Aluno
	JCR->( dbSetOrder(1) )
	JCR->( dbSeek(xFilial("JCR")+JCS->JCS_NUMRA ) )
	//Verifica se nใo existe aloca็ใo do mesmo como aluno nใo permitindo prosseguir com o processamento
	JA2->( dbSetOrder(2) )
	JA2->( dbSeek(xFilial("JA2")+JCR->JCR_CPF ) )
	
	while JA2->( !eof() .and. JA2_FILIAL+JA2_CPF == xFilial("JA2")+JCR->JCR_CPF )
		if Alltrim(JA2->JA2_NOME) == Alltrim(JCR->JCR_NOME)
			lExistJA2 := .T.
		endif
		JA2->( dbSkip() )
	end
	if lExistJA2
		MsgStop(STR0237) //"Foi encontrado registro referente a sele็ใo, na tabela de Alunos, o mesmo nใo poderแ ser tratado como Externo !"
		lRet := .F.
	endif
	
	//Se a Anแlise pode sofrer altera็๕es
	if JCS->JCS_STATUS == "1" .and. JCS->JCS_ACEIAN == "1"
		//Chama Fun็ใo para gera็ใo de Anaแlise de Grade Externos
		MsgRun(STR0283,STR0053,{|| ACGerExter( JCS->JCS_CODIGO )}) //"Efetivando a gera็ใo do Aluno provis๓rio"###"Aguarde"
	else
		MsgStop(STR0238) //"A Anแlise de Grade em questใo jแ foi finalizada ou ainda nใo foi efetuado o aceite por parte do prospect(Aluno / Externo) a mesma nใo poderแ sofrer altera็๕es !"
		lRet := .F.
	endif
endif

Return lRet  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACGerExterบAutor  ณDenis D. Almeida    บ Data ณ  05/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSe o externo tiver a grade curricular avaliada e aprovar a  บฑฑ
ฑฑบ          ณmatricula, esta regra sera utilizada para gerar o aluno     บฑฑ
ฑฑบ          ณprovisorio.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Requerimentos                          บฑฑ
ฑฑบ			 ณ															  บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACGerExter( cAnalise )
local cRG		:= ""
local cCodCli	:= ""
local cNumRA	:= ""
local lVaga		:= .F.
local lGeraSA1	:= .T.
Local nA		:= 0
Local cSerie    := ""
Local cMemoJCT	:= ""
Local cHabili   := ""
//Procura por dados da Analise de Grade
JCS->( dbSetOrder(5) )
JCS->( dbSeek(xFilial("JCS")+cAnalise ) )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se jแ existe a confirma็ใo do aluno pra inciar o processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if JCS->JCS_ACEIAN == "1" //Aceite dado pelo Aluno
	
	if Empty(JCS->JCS_CURSO)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณRotina para sele็ใo de Curso Vigente que nใo foi informado pelo Coordenador durante a inclusใo da Anแlise de Gradeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		ACSelcAnFn( JCS->JCS_CODIGO )		
	endif		                     	
	//Atualiza situa็ใo da Anแlise de Grade do Externo
	RecLock("JCS", .F.)
	JCS->JCS_STATUS := "2" //Anแlise de Grade Finalizada
	JCS->( MsUnLock() )
	//Procura dados do Externo
	JCR->( dbSetOrder(1) )
	JCR->( dbSeek(xFilial("JCR")+JCS->JCS_NUMRA) )
	
	SA1->( dbSetOrder(3) )
	SA1->( dbSeek(xFilial("SA1")+JCR->JCR_CPF) )
	
	Do While SA1->( ! EoF() .and. xFilial( "SA1" ) + JCR->JCR_CPF == A1_FILIAL + A1_CGC )
		
		If RTrim(SA1->A1_RG) == RTrim(JCR->JCR_RG)
			lGeraSA1 := .F.
			Exit
		EndIf
		
		SA1->( dbSkip() )
		
	EndDo
	// Deve preencher o periodo letivo na analise da grade para poder matricular o aluno
	If Empty( JCS->JCS_SERIE )
		MsgInfo( STR0239 ) //"O Periodo Letivo nใo foi informado na Analise da Grade Curricular."
		Return( .F. )
	EndIf
	
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek(xFilial("JAR")+JCS->(JCS_CURSO+JCS_SERIE+JCS_HABILI) ) )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se existe vaga disponํvel no curso desejadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !AcaVerJAR(JCS->JCS_CURSO, JCS->JCS_SERIE, JCS->JCS_HABILI, 4)
		MsgStop(STR0222) //"Nใo existe vaga disponํvel neste curso."
		Return .F.
	endif
	//Procura de Vagas Curso
	JBO->( dbSetOrder(1) )
	JBO->( dbSeek(xFilial("JBO") + JCS->JCS_CURSO + JCS->JCS_SERIE + JCS->JCS_HABILI) )
	
	while !JBO->( eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+JCS->JCS_CURSO+JCS->JCS_SERIE+JCS->JCS_HABILI
		if AcaVerJBO(JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, JBO->JBO_TURMA, 4)
			lVaga := .T.
			exit
		endif
		JBO->( dbSkip() )
	end
	
	if !lVaga
		MsgStop(STR0223) //"Nใo existe vaga disponํvel em nenhuma turma deste curso."
		Return .F.
	endif
	
	Begin transaction
	
	CursorWait()
	
	if lGeraSA1
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณReserva o c๓digo de cliente no SA1ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cCodCli := GetSXENum("SA1","A1_COD")
		SA1->( dbSetOrder(1) )
		while SA1->( dbSeek(xFilial("SA1")+cCodCli) )
			SA1->( ConfirmSX8() )
			cCodCli	:= GetSXENum("SA1","A1_COD")
		end
	else
		cCodCli	:= SA1->A1_COD
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณReserva o c๓digo de cliente no SA1ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cNumRA := if( ExistBlock("ACGERARA" ), ExecBlock("ACGERARA",.F.,.F.,"SEC0011"), CriaVar("JA2_NUMRA") )
	
	if Empty( cNumRA )
		cNumRA := GetSXENum("JA2","JA2_NUMRA")
		ConfirmSX8()
		
		JA2->( dbSetOrder(1) )
		While JA2->( dbSeek(xFilial("JA2") + cNumRA) )
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณChamada de PE para inclusใo de Regra diferenciada no momento da ณ
			//ณgera็ใo de RA's conforme cliente.                               ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Ponto de entrada - Para inclusใo de RA manulamente   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If ExistBlock("ACDigIdent")		
				cNumRA	:= ExecBlock("ACDigIdent", .F., .F.)			
			Else
				cNumRA	:= GetSXENum("JA2","JA2_NUMRA")
			EndIf  				
			ConfirmSX8()
		End
	EndIf
	
	if Empty(cNumRA)
		MsgStop(STR0240+Chr(13)+Chr(10)+STR0241) //"Nใo foi possํvel obter um n๚mero RA para o aluno."###"Impossํvel prosseguir."
		Return .F.
	endif
	//Gera Cliente no SA1
	if lGeraSA1
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCria o cliente no SA1ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("SA1", .T.)
		
		SA1->A1_FILIAL	:= xFilial("SA1")
		SA1->A1_COD		:= cCodCli
		SA1->A1_LOJA	:= "01"
		SA1->A1_NOME	:= JCR->JCR_NOME
		SA1->A1_NREDUZ	:= JCR->JCR_NOME
		SA1->A1_PESSOA	:= "F"
		SA1->A1_TIPO	:= "F"
		SA1->A1_END		:= JCR->JCR_END
		SA1->A1_MUN		:= JCR->JCR_CIDADE
		SA1->A1_EST		:= JCR->JCR_EST
		SA1->A1_BAIRRO	:= JCR->JCR_BAIRRO
		SA1->A1_CEP		:= JCR->JCR_CEP
		SA1->A1_TEL		:= JCR->JCR_FRESID
		SA1->A1_ENDCOB	:= JCR->JCR_ENDCOB
		SA1->A1_CGC		:= JCR->JCR_CPF
		SA1->A1_EMAIL	:= JCR->JCR_EMAIL
		SA1->A1_RG		:= JCR->JCR_RG
		SA1->A1_DTNASC	:= JCR->JCR_DTNASC
		SA1->A1_BAIRROC	:= JCR->JCR_BAICOB
		SA1->A1_CEPC	:= JCR->JCR_CEPCOB
		SA1->A1_MUNC	:= JCR->JCR_CIDCOB
		SA1->A1_ESTC	:= JCR->JCR_ESTCOB
		SA1->A1_NATUREZ	:= &(GetMv("MV_ACNATMT"))
		SA1->( msUnlock() )
		
		SA1->( ConfirmSX8() )
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava o Aluno no JA2ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock("JA2", .T.)
	
	JA2->JA2_FILIAL	:= xFilial("JA2")
	JA2->JA2_NUMRA	:= cNumRA
	JA2->JA2_NOME	:= JCR->JCR_NOME
	JA2->JA2_CEP	:= JCR->JCR_CEP
	JA2->JA2_END	:= JCR->JCR_END
	JA2->JA2_NUMEND	:= JCR->JCR_NUMEND
	JA2->JA2_COMPLE	:= JCR->JCR_COMPLE
	JA2->JA2_BAIRRO	:= JCR->JCR_BAIRRO
	JA2->JA2_CIDADE	:= JCR->JCR_CIDADE
	JA2->JA2_EST	:= JCR->JCR_EST
	JA2->JA2_FRESID	:= JCR->JCR_FRESID
	JA2->JA2_FCELUL	:= JCR->JCR_FCELUL
	JA2->JA2_FCONTA	:= JCR->JCR_FCONTA
	JA2->JA2_NOMCON	:= JCR->JCR_NOMCON
	JA2->JA2_EMAIL	:= JCR->JCR_EMAIL
	JA2->JA2_DTNASC	:= JCR->JCR_DTNASC
	JA2->JA2_NATURA	:= JCR->JCR_NATURA
	JA2->JA2_NACION	:= JCR->JCR_NACION
	JA2->JA2_ECIVIL	:= JCR->JCR_ECIVIL
	JA2->JA2_PAI	:= JCR->JCR_PAI
	JA2->JA2_MAE	:= JCR->JCR_MAE
	JA2->JA2_SEXO	:= JCR->JCR_SEXO
	JA2->JA2_DATA	:= dDatabase
	JA2->JA2_CPF	:= JCR->JCR_CPF
	JA2->JA2_TIPCPF	:= JCR->JCR_TIPCPF
	JA2->JA2_RG		:= JCR->JCR_RG
	JA2->JA2_DTRG	:= JCR->JCR_DTRG
	JA2->JA2_ESTRG	:= JCR->JCR_ESTRG
	JA2->JA2_TITULO	:= JCR->JCR_TITULO
	JA2->JA2_CIDTIT	:= JCR->JCR_CIDTIT
	JA2->JA2_ESTTIT	:= JCR->JCR_ESTTIT
	JA2->JA2_ZONA	:= JCR->JCR_ZONA
	JA2->JA2_CMILIT	:= JCR->JCR_CMILIT
	JA2->JA2_ENDCOB	:= JCR->JCR_ENDCOB
	JA2->JA2_NUMCOB	:= JCR->JCR_NUMCOB
	JA2->JA2_BAICOB	:= JCR->JCR_BAICOB
	JA2->JA2_COMCOB	:= JCR->JCR_COMCOB
	JA2->JA2_ESTCOB	:= JCR->JCR_ESTCOB
	JA2->JA2_CIDCOB	:= JCR->JCR_CIDCOB
	JA2->JA2_CEPCOB	:= JCR->JCR_CEPCOB
	JA2->JA2_STATUS	:= if( JAR->JAR_COBMAT == "2" .or. Posicione( "JAH", 1, xFilial("JAH")+JCS->JCS_CURSO, "JAH_VALOR" ) == "2" .or. Posicione( "JB5", 1, xFilial("JB5")+JCS->(JCS_CURSO+JCS_SERIE+JCS_HABILI), "JB5_MATPAG" ) == "2", "1", "2" )
	JA2->JA2_CLIENT	:= iif( lGeraSA1, cCodCli, SA1->A1_COD )
	JA2->JA2_LOJA	:= iif( lGeraSA1, "01", SA1->A1_LOJA )
	JA2->JA2_PROCES	:= JCR->JCR_PROCES
	JA2->JA2_INSTIT	:= JCR->JCR_INSTIT
	JA2->JA2_DATAPR	:= JCR->JCR_DATAPR
	JA2->JA2_CLASSF	:= JCR->JCR_CLASSF
	JA2->JA2_PONTUA	:= JCR->JCR_PONTUA
	JA2->JA2_FORING	:= JCR->JCR_FORING
	JA2->JA2_DATADI	:= JCR->JCR_DATADI
	JA2->JA2_PROFIS	:= JCR->JCR_PROFIS
	JA2->JA2_CEPPRF	:= JCR->JCR_CEPPRF
	JA2->JA2_ENDPRF	:= JCR->JCR_ENDPRF
	JA2->JA2_NUMPRF	:= JCR->JCR_NUMPRF
	JA2->JA2_COMPRF	:= JCR->JCR_COMPRF
	JA2->JA2_BAIPRF	:= JCR->JCR_BAIPRF
	JA2->JA2_CIDPRF	:= JCR->JCR_CIDPRF
	JA2->JA2_ESTPRF	:= JCR->JCR_ESTPRF
	JA2->JA2_FCOML	:= JCR->JCR_FCOML
	JA2->JA2_RAMAL	:= JCR->JCR_RAMAL
	JA2->JA2_ENTIDA	:= JCR->JCR_ENTIDA
	JA2->JA2_CONCLU	:= JCR->JCR_CONCLU
	JA2->JA2_ACAOJU	:= "2"	// Nao
	JA2->JA2_VERCAR	:= "001"
	JA2->JA2_TEMPOJ := JCR->JCR_TEMPOJ
	JA2->JA2_TIPENS := JCR->JCR_TIPENS
	
	cMemo := MSMM(JCR->JCR_MEMO1)
	
	MSMM(,TamSx3("JA2_OBSERV")[1],,cMemo,1,,,"JA2","JA2_MEMO1")
	
	cMemo := MSMM(JCR->JCR_MEMO2)
	
	MSMM(,TamSx3("JA2_DISPRO")[1],,cMemo,1,,,"JA2","JA2_MEMO2")
	
	JA2->( msUnlock() )
	
	JA2->( ConfirmSX8() )
	
	if lGeraSA1
		RecLock( "SA1", .F. )
		SA1->A1_NUMRA := cNumRA
		SA1->( MsUnlock() )
	endif
	
	For nA := 1 To Val(JCS->JCS_SERIE)
		
		cSerie := StrZero(nA,TamSX3("JBE_PERLET")[1])
		cHabili := AcTrazHab(JCS->JCS_CURSO, cSerie, JCS->JCS_HABILI)
		
		JAR->( dbSetOrder(1) )
		JAR->( dbSeek(xFilial("JAR")+JCS->JCS_CURSO+cSerie+cHabili ) )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCria o aluno no JBEณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("JBE", .T.)
		
		JBE->JBE_FILIAL := xFilial("JBE")
		JBE->JBE_NUMRA  := cNumRA
		JBE->JBE_CODCUR := JCS->JCS_CURSO
		JBE->JBE_PERLET := cSerie
		JBE->JBE_HABILI := cHabili
		JBE->JBE_TURMA  := JBO->JBO_TURMA
		JBE->JBE_TIPO   := "1"  // Periodo Letivo Normal
		If cSerie == JCS->JCS_SERIE
			JBE->JBE_SITUAC := if( Posicione("JB5",1,xFilial("JB5")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"01", "JB5_MATPAG") == "1" .and. Posicione("JAH",1,xFilial("JAH")+JCS->JCS_CURSO,"JAH_VALOR") == "1", "1", "2" )	// 1=PreMatricula; 2=Matricula
			JBE->JBE_ATIVO  := if( JBE->JBE_SITUAC == "1", "2", "1" )   // 1=Sim; 2=Nao
		Else
			JBE->JBE_SITUAC := "2"  // 1=Pre-Matricula; 2=Matricula
			JBE->JBE_ATIVO  := "2"  // 1=Sim; 2=Nao
		EndIf
		JBE->JBE_DTMATR := dDataBase
		JBE->JBE_ANOLET := JAR->JAR_ANOLET
		JBE->JBE_PERIOD := JAR->JAR_PERIOD
		JBE->JBE_TPTRAN := Space(Tamsx3("JBE_TPTRAN")[1])	// Campo do script ref. ao Tipo de Transferencia
		JBE->JBE_KITMAT := "2"		// Pendente
		JBE->JBE_NUMREQ := Space(Tamsx3("JBH_NUM")[1])
		if JBE->(FieldPos("JBE_SEQ")) > 0
			JBE->JBE_SEQ    := ACSequence(cNumRA, JCS->JCS_CURSO, cSerie, JBO->JBO_TURMA, cHabili)
		endif
		JBE->( MsUnLock() )
		
		If JBE->JBE_ATIVO <> "1"
			If TCCanOpen(RetSqlName("JJ2"))
				JJ2->( dbSetOrder( 1 ) )
	   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
	   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
						RecLock( "JJ2", .F. )	
						JJ2->JJ2_ATIVO  := "2"	
		   				JJ2->( MsUnlock() )
		   			   
		   				JJ2->(dbSkip())
		   			End
		   			
		   			cQuery1 := " UPDATE "
			   		cQuery1 += " " + RetSQLName("SE1") + " "
			   		cQuery1 += " SET E1_NUMPRO = '' "
					cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
					cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
				   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
				  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
				   	
					TcSqlExec( cQuery1 )
		   			
			    Endif
			Endif
		Endif		
		JCT->( dbSetOrder(4) )
		JCT->( dbSeek(xFilial("JCT")+JCS->JCS_CODIGO) )
		While JCT->( !eof() ) .and. JCT->JCT_CODIGO == JCS->JCS_CODIGO
			
			JBL->( dbSetOrder(1) )	// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS
			JBL->( dbSeek(xFilial("JBL")+JCS->JCS_CURSO+JCT->JCT_PERLET+JCT->JCT_HABILI+JBE->JBE_TURMA+JCT->JCT_DISCIP) )
			
			While !JBL->( eof() ) .and. JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_CODDIS == ;
				xFilial("JBL") + JCS->JCS_CURSO + JCT->JCT_PERLET + JCT->JCT_HABILI + JBE->JBE_TURMA + JCT->JCT_DISCIP
				RecLock("JC7", .T.)
				
				JC7->JC7_FILIAL := xFilial("JC7")
				JC7->JC7_NUMRA  := cNumRA
				JC7->JC7_CODCUR := JBE->JBE_CODCUR
				JC7->JC7_PERLET := JCT->JCT_PERLET
				JC7->JC7_HABILI := JBE->JBE_HABILI
				JC7->JC7_TURMA  := JBE->JBE_TURMA
				JC7->JC7_DISCIP := JCT->JCT_DISCIP
				JC7->JC7_SITDIS := JCT->JCT_SITUAC
				JC7->JC7_DIASEM := JBL->JBL_DIASEM
				JC7->JC7_CODHOR := JBL->JBL_CODHOR
				JC7->JC7_HORA1  := JBL->JBL_HORA1
				JC7->JC7_HORA2  := JBL->JBL_HORA2
				JC7->JC7_CODPRF := JBL->JBL_MATPRF
				JC7->JC7_CODPR2 := JBL->JBL_MATPR2
				JC7->JC7_CODPR3 := JBL->JBL_MATPR3
				JC7->JC7_CODPR4 := JBL->JBL_MATPR4
				JC7->JC7_CODPR5 := JBL->JBL_MATPR5
				JC7->JC7_CODPR6 := JBL->JBL_MATPR6
				JC7->JC7_CODPR7 := JBL->JBL_MATPR7
				JC7->JC7_CODPR8 := JBL->JBL_MATPR8
				JC7->JC7_CODLOC := JBL->JBL_CODLOC
				JC7->JC7_CODPRE := JBL->JBL_CODPRE
				JC7->JC7_ANDAR  := JBL->JBL_ANDAR
				JC7->JC7_CODSAL := JBL->JBL_CODSAL
				JC7->JC7_SITUAC := if(JCT->JCT_PERLET > JCS->JCS_SERIE,"A",if(JCT->JCT_SITUAC $ "003/011", "8", If(JCT->JCT_SITUAC == "001","A","1")))   // 8 - Dispensado; 1 - Cursando; A - A cursar
				JC7->JC7_MEDFIM := JCT->JCT_MEDFIM
				JC7->JC7_MEDCON := JCT->JCT_MEDCON
				JC7->JC7_CODINS := JCT->JCT_CODINS
				JC7->JC7_ANOINS := JCT->JCT_ANOINS
				if JC7->(FieldPos("JC7_SEQ")) > 0
					JC7->JC7_SEQ    := ACSequence(cNumRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI)
				endif
				
				JC7->( MsUnLock() )
				
				if JC7->JC7_SITUAC == "8"
					
					JCO->( dbSetOrder(1) )	// JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_HABILI+JCO_DISCIP
					if JCO->( !dbSeek( xFilial("JCO")+JC7->( JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_DISCIP ) ) )
						RecLock("JCO", .T.)
						JCO->JCO_FILIAL := xFilial("JCO")
						JCO->JCO_NUMRA  := JC7->JC7_NUMRA
						JCO->JCO_CODCUR := JC7->JC7_CODCUR
						JCO->JCO_PERLET := JC7->JC7_PERLET
						JCO->JCO_HABILI := JC7->JC7_HABILI
						JCO->JCO_DISCIP := JC7->JC7_DISCIP
						JCO->JCO_MEDFIM := JC7->JC7_MEDFIM
						JCO->JCO_MEDCON := JC7->JC7_MEDCON
						JCO->JCO_CODINS := JC7->JC7_CODINS
						JCO->JCO_ANOINS := JC7->JC7_ANOINS
						if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0 .and. JCT->( FieldPos( "JCT_MEMO1" ) ) > 0
							cMemoJCT := JCT->( MSMM( JCT_MEMO1 ) )
							JCO->( MSMM(,TamSx3("JCO_JUSTIF")[1],,cMemoJCT,1,,,"JCO","JCO_MEMO1") )		// Justificativa de dispensa
						endif
						
						JCO->( MsUnLock() )
					endif
				endif
				JBL->( dbSkip() )
			end
			JCT->( dbSkip() )
		end
	Next nA
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava os documentos do curso.                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AcGeraDoc(JA2->JA2_NUMRA, JBE->JBE_CODCUR)
	
	AC680BOLET(JA2->JA2_PROSEL,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,JBE->JBE_CODCUR,JBE->JBE_CODCUR,1,JBE->JBE_PERLET,JBE->JBE_TURMA,,,,,,,JBE->JBE_HABILI)
	
	CursorArrow()
	
	end transaction
	
else
	Aviso(STR0191,STR0242,{"OK"}) //"A Anแlise em questใo encontra-se sem o aceite por parte do Aluno. Efetue a manuten็ใo da anแlise dando o aceite na Anแlise de Grade correspondente !" //"Aviso"
endif

Return( .T. )




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAnalLog บAutor  ณDenis D. Almeida    บ Data ณ  06/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta das Analises de Grade disponํveis ao Aluno         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAnalLog(cNumra,cCodCur,cPerlet,cTurma)   

Local lRet    := .T.
Local oDlgLog,oGrp1
Local nOpca3  := 0
Local cListLog := ""
Local aListLog := {}
Local oListLog

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

oDlgLog := MSDIALOG():Create()
oDlgLog:cName := "oDlgLog"
oDlgLog:cCaption := STR0243 //"Log da Anแlise de Grade"
oDlgLog:nLeft := 0
oDlgLog:nTop := 0
oDlgLog:nWidth := 540
oDlgLog:nHeight := 211
oDlgLog:lShowHint := .F.
oDlgLog:lCentered := .T.

oGrp1 := TGROUP():Create(oDlgLog)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0244 //"Logs relativos เ Anแlise de Grade"
oGrp1:nLeft := 3
oGrp1:nTop := 31
oGrp1:nWidth := 530
oGrp1:nHeight := 156
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.
//ListBox 
@ 021,005 ListBox oListLog Var cListLog Fields HEADER ACVerSX3C("JCS_CODIGO"),ACVerSX3C("JCS_NUMRA"),ACVerSX3C("JCS_DATA"),ACVerSX3C("JCS_STATUS"),ACVerSX3C("JCS_CURPAD"),ACVerSX3C("JCS_VERSAO"),ACVerSX3C("JCS_CURSO"),ACVerSX3C("JCS_SERIE"),ACVerSX3C("JCS_TURMA");
Size 260,070 Of oDlgLog Pixel
//Verifica Analises de Grade disponํveis para o Aluno
JCS->( dbSetOrder(4) )
JCS->( dbSeek(xFilial("JCS")+cNumra ) )

while JCS->( !eof() .and. JCS_FILIAL+JCS_NUMRA == xFilial("JCS")+cNumra )
	//Verifica se existem Anแlises de Grade disponํveis
	Aadd( aListLog, { 	JCS->JCS_CODIGO,;
	JCS->JCS_NUMRA,;
	JCS->JCS_DATA,;
	iif(JCS->JCS_STATUS == "1", STR0245,STR0246 ),; //"Em Aberto"###"Finalizada"
	Posicione("JAF",1,xFilial("JAF")+JCS->JCS_CURPAD,"JAF_DESC"),;
	JCS->JCS_VERSAO,;
	Posicione("JAH",1,xFilial("JAH")+JCS->JCS_CURSO,"JAH_DESC"),;
	JCS->JCS_SERIE,;
	JCS->JCS_TURMA } )
	JCS->( dbSkip() )
end
//Ordena o Array por Data
aListLog := aSort( aListLog,,, {|x,y| x[3] < y[3]} )
// Montagem do ListBox com alimentacao inicial do array em branco //ON CHANGE ACListSem( iif(!Empty(aListDes[oListDes:nAT,01]),aListDes[oListDes:nAT,01],"") ) 
if Len(aListLog) == 0
	oListLog:SetArray(aListLog)
	Aadd(aListLog,{ Space(TamSX3("JCS_CODIGO")[1]),;
	Space(TamSX3("JCS_NUMRA")[1]),;
	Space(TamSX3("JCS_DATA")[1]),;
	Space(TamSX3("JCS_STATUS")[1]),;
	Space(TamSX3("JCS_CURPAD")[1]),;
	Space(TamSX3("JCS_VERSAO")[1]),;
	Space(TamSX3("JCS_CURSO")[1]),;
	Space(TamSX3("JCS_SERIE")[1]),;
	Space(TamSX3("JCS_TURMA")[1]) })
	oListLog:bLine := {|| {aListLog[oListLog:nAT,01],;
	aListLog[oListLog:nAT,02],;
	aListLog[oListLog:nAT,03],;
	aListLog[oListLog:nAT,04],;
	aListLog[oListLog:nAT,05],;
	aListLog[oListLog:nAT,06],;
	aListLog[oListLog:nAT,07],;
	aListLog[oListLog:nAT,08],;
	aListLog[oListLog:nAT,09] }}
else
    //Preenche informa็๕es relativas a Anแlise de Grade Curricular
    oListLog:SetArray(aListLog) 
    oListLog:bLine := {|| {aListLog[oListLog:nAT,01],;
	aListLog[oListLog:nAT,02],;
	aListLog[oListLog:nAT,03],;
	aListLog[oListLog:nAT,04],;
	aListLog[oListLog:nAT,05],;
	aListLog[oListLog:nAT,06],;
	aListLog[oListLog:nAT,07],;
	aListLog[oListLog:nAT,08],;
	aListLog[oListLog:nAT,09] }}
endif
oListLog:Refresh()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia valores para a MsDialogณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgLog:bInit := {|| EnchoiceBar(oDlgLog, { || nOpca3:=1,oDlgLog:End() }, { || oDlgLog:End() })}
oDlgLog:Activate()  

Return lRet 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAnaAceitบAutor  ณDenis D. Almeida    บ Data ณ  15/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica e atualiza o aceite do Aluno conforme Anแlises de  บฑฑ
ฑฑบ          ณGrade cadastradas ao aluno                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestใo Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAnaAceit( cNumra,cCodCur,cPerlet,cHabilitacao,cTurma,lVisualiza )
//Declara็ใo de Variดvaeis Locais
Local lRet := .T.
Local nSaveSX8		:= GetSX8Len()
Local lInclui

Local cCpoVar 		:= "JBE_NUMRA|JBE_CODCUR|JBE_PERLET|JBE_HABILI|JBE_TURMA"	// Campos para criacao de variaveis de memoria
Local aExibe  		:= {"JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_TURMA","JBE_HABILI","JBE_DHABIL"}  // Campos exibidos na Enchoice()
Local aAltera 		:= {}				// Campo editavel da Enchoice()
Local aRecJBE2      := {}
Local nReg          := 0
Local nX            := 0
Local oDlgAn
Local aPosEnch      := {}
Local aButtons      := {}
Local aAreaAnt   	:= GetArea()
Local aSize        	:= MsAdvSize( .T. )
Local aObjects     	:= {}
Local aInfo        	:= {}
Local aPosGetD    	:= {}
Local aPosObj		:= {}
Local cArqTrb 		:= CriaTrab(,.F.)
Local cQuery  		:= ""
Local cAlias        := "JCS"
Local aCamposAlt    := {"JCS_ACEIAN"}
Local nOpca         := 0
Local lNotAnalis    := .F.

//Declara็ใo de variดvaeis Private
Private aHeader	:= {}
Private aCols		:= {}
Private oEnch
Private oGetD
Private aTela[0][0]
Private aGets[0]
Private aDadosJCS   := {}   

Default lVisualiza := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as dimensoes dos objetos.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aObjects, { 100, 60,.T.,.T. } )
Aadd(aObjects, { 100,100,.T.,.T.,.T. } )

aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

INCLUI := .T.         //Deixa em ponto de 7

if Empty(cNumRA)
	Aviso(STR0191,STR0256,{"OK"}) //"Aviso"###"Informe o RA para prosseguir !"
	Return
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada para adicionar botoes na enchoice.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock( "ACAnaEfBt" )
	aButtons := aClone( ExecBlock( "ACAnaEfBt",.F., .F., { aButtons } ) )
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna o ponteiro dos arquivos.                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// Seleciona disciplinas existentes na JC7 para posterior inclus็ใo na tabela JHU
cQuery := "Select JBE_CODCUR, JBE_NUMRA,Max( R_E_C_N_O_ ) REC "
cQuery += "  from "+RetSQLName("JBE")
cQuery += " where JBE_FILIAL  = '"+xFilial("JBE")+"' and D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_NUMRA   = '"+cNumra+"' "
cQuery += "   and JBE_CODCUR  = '"+cCodCur+"' "
cQuery += "   and JBE_PERLET  = '"+cPerlet+"' "
cQuery += "   and JBE_HABILI  = '"+cHabilitacao+"' "
cQuery += "   and JBE_TURMA   = '"+cTurma+"' "
cQuery += "   and JBE_ATIVO   = '1' "
cQuery += "   and JBE_SITUAC  = '2' "
cQuery += "   group by JBE_CODCUR,JBE_NUMRA "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )

while (cArqTrb)->( !eof() )
	if !Empty( (cArqTrb)->JBE_CODCUR )
		aAdd( aRecJBE2, { (cArqTrb)->REC, (cArqTrb)->JBE_CODCUR, (cArqTrb)->JBE_NUMRA } )
	endif
	(cArqTrb)->( dbSkip() )
end
(cArqTrb)->( dbCloseArea() )
dbSelectArea("JBE")
//Ordena o Array conforme valores passados
aRecJBE2 := aSort( aRecJBE2,,, {|x,y| x[2]+x[3] > y[2]+y[3]} )

if Len(aRecJBE2) > 0
	nReg    := aRecJBE2[1,1]
endif

DbSelectArea("JBE")
JBE->( dbGoTo( nReg ) )
//Variแveis de Mem๓ria
AcaMemory("JBE",cCpoVar)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader com informa็๕es relativas ao cadastro de Anแlise de Grade           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSeek("JCS")
While !Eof() .And. (X3_ARQUIVO == "JCS")
	If !Alltrim(X3_CAMPO)$"JCS_FILIAL|JCS_NUMRA|JCS_CODIDE|JCS_NUMREQ|JCS_TIPSOL|JCS_NOME|JCS_VERSAO"  .and. cNivel >= X3_NIVEL
		aAdd( aHeader, { 	Alltrim(X3Titulo()),;
		Alltrim(SX3->X3_CAMPO),;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_F3,;//SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT,;
		SX3->X3_CBOX,;
		SX3->X3_RELACAO,;
		".T.",;
		SX3->X3_VISUAL,;
		SX3->X3_VLDUSER,;
		SX3->X3_PICTVAR		 } )
		
		aAdd( aDadosJCS, { AllTrim(X3_CAMPO), X3_CONTEXT } )
	Endif
	dbSkip()
Enddo

Inclui := .T.

dbSelectArea("JCS")
dbSetOrder(4)

If !Empty(cNumra)
	dbSeek(xFilial("JCS")+cNumra)
	While !Eof() .And. xFilial("JCS")+cNumra == JCS->JCS_FILIAL+JCS->JCS_NUMRA
		aAdd( aCols, Array(Len(aHeader)+1) )
		
		For nX := 1 To Len(aCols[1])-1
			If Alltrim(aDadosJCS[nX,1]) == "JCS_DCURPA"
				aCols[Len(aCols)][nX] := Posicione("JAF",1,xFilial("JAF")+JCS->JCS_CURPAD,"JAF_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_DCURSO"
				aCols[Len(aCols)][nX] := Posicione("JAH",1,xFilial("JAH")+JCS->JCS_CURSO,"JAH_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_DHABIL"
				aCols[Len(aCols)][nX] := Posicione("JDK",1,xFilial("JDK")+JCS->JCS_HABILI,"JDK_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_STATUS"
				aCols[Len(aCols)][nX] := iif(JCS->JCS_STATUS=="1",STR0245,STR0246) //"Em Aberto"###"Finalizada"
			Else
				aCols[Len(aCols)][nX] := FieldGet( FieldPos(aDadosJCS[nX][1]) )
			Endif
		Next nX
		
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		dbSkip()
	Enddo
Endif

aCols := aSort( aCols,,, {|x,y| x[9] > y[9]} )

if Len(aCols) > 0
	Inclui := .F.
endif

If Empty(aCols)
	aCols := Array(1,Len(aHeader)+1)
	For nX:=1 to Len(aHeader)
		aCols[1][nX] := CriaVar(aHeader[nX][2])
	Next nX
	aCols[1][Len(aHeader)+1] := .F.
	lNotAnalis := .T.
Endif

if !lNotAnalis
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontagem da Telaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE MSDIALOG oDlgAn TITLE STR0247 FROM 00,00 TO 380,700 PIXEL //"Aceite da Anแlise de Grade"
	ACMontEnch(oDlgAn)
	
	M->JBE_NUMRA  	:= cNumra
	M->JBE_CODCUR 	:= cCodCur
	M->JBE_DCURSO 	:= Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC")
	M->JBE_PERLET 	:= cPerlet
	M->JBE_HABILI 	:= cHabilitacao
	M->JBE_DHABIL 	:= Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")
	M->JBE_TURMA  	:= cTurma
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontagem da GetDadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oGetD:= MsNewGetDados():New(80,2,190,350,iif(lVisualiza,Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue",,aCamposAlt,/*freeze*/,120,/*fieldok*/,/*superdel*/,/*delok*/,oDlgAn,aHeader,aCols)
	
	aAdd( aButtons, {"AUTOM",{|| iif(lVisualiza,Aviso(STR0191,STR0279,{"OK"}),ACManutAna( oGetD:aCols[oGetD:nAt, aScan( oGetD:aHeader, {|x| Upper(Alltrim(x[2])) == "JCS_CODIGO" })] )) },STR0235, STR0248 } ) //"Manuten็ใo da Anแlise"###"Alt.Anali." //"Aviso"###"Nao ้ permitida a Altera็ใo/Inclusใo/Exclusใo, pois sua permissใo somente ้ de Visualiza็ใo !"
	
	ACTIVATE MSDIALOG oDlgAn CENTERED ON INIT EnchoiceBar(oDlgAn, {|| If( ACAnalTOK(),(nOpca:=1,oDlgAn:End()),nOpca := 0) },{|| oDlgAn:End() },,aButtons)
	
	if nOpca == 1
		//Incio de processamento de Auitlaiza็ใo da Anแlise de Grade
		Begin Transaction
			//Rotina responsavel pela atualiza็ใo de dados referentes ao aceite do Aluno durante a efetiva็ใo da Analise de Grade
			ACAtuAnalis(oGetD:aHeader, oGetD:aCols, nSaveSX8, cNumra)
		End Transaction
	endif
	
else
	Aviso(STR0191,STR0249,{"OK"}) //"Aviso"###"Nใo existem Anแlises de Grade cadastradas para o Aluno em questใo !"
	lRet := .F.
endif

Return lRet          



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAtuAnaliบAutor  ณDenis D. Almeida    บ Data ณ  15/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua Atualiza็ใo confome aceite do Aluno na Anแlise de    บฑฑ
ฑฑบ          ณGrade                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAtuAnalis(aHeader, aCols, nSaveSX8, cNumra)

Local lRet    := .T.
Local i,j
Local nLenSX8 := GetSX8Len()

if lRet
	//Procura por informa็๕es referentes a Anแlise de Grade para posterior atualiza็ใo de Dados
	JCS->( dbSetOrder(4) )
	JCS->( dbSeek(xFilial("JCS")+cNumra) )
	
	if JCS->( Found() )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera tabela com log de opera็๕es para o usuแrioณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "JHT", .T. )
		JHT->JHT_FILIAL	:= xFilial("JHT")
		JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
		JHT->JHT_TIPO	:= "307"                         //Manuten็ใo Anแlise
		JHT->JHT_NUMRA	:= cNumra
		JHT->JHT_CODCUR	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_CODCUR")
		JHT->JHT_PERLET	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_PERLET")
		JHT->JHT_HABILI	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_HABILI")
		JHT->JHT_TURMA	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_TURMA")
		JHT->JHT_DATA	:= Date()
		JHT->JHT_HORA	:= Time()
		JHT->JHT_USER	:= cUserName
		JHT->JHT_NUMREQ	:= Space(Tamsx3("JBH_NUM")[1])
		JHT->JHT_CURDES	:= JCS->JCS_CURSO
		JHT->JHT_PERDES	:= JCS->JCS_SERIE
		JHT->JHT_HABDES	:= JCS->JCS_HABILI
		JHT->JHT_TURDES	:= JCS->JCS_TURMA
		JHT->JHT_BEATIV	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_ATIVO")
		JHT->JHT_BESITU	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_SITUAC")
		JHT->JHT_BETIPO	:= Posicione("JBE",3,xFilial("JBE")+"1"+cNumra,"JBE_TIPO")
		
		JHT->( msUnlock() )
		
		while GetSX8Len() > nLenSX8
			ConfirmSX8()
		end
		
		for i := 1 to len( aCols)
			// Deleta linhas que tenham tipo em branco
			if Empty( GDFieldGet("JCS_CODIGO",i,,aHeader,aCols) )
				aCols[i,len(aHeader)+1] := .T.
			endif
			
			if Upper(Alltrim(GDFieldGet("JCS_STATUS",i,,aHeader,aCols))) == "FINALIZADA"			
				loop
			endif
			
			if JCS->( !dbSeek( xFilial("JCS")+cNumra+GDFieldGet("JCS_CURSO",i,,aHeader,aCols)+GDFieldGet("JCS_SERIE",i,,aHeader,aCols)+GDFieldGet("JCS_HABILI",i,,aHeader,aCols)+GDFieldGet("JCS_TURMA",i,,aHeader,aCols) ) )
				if !GDDeleted(i,aHeader,aCols)
					RecLock("JCS",.F.)
					JCS->JCS_FILIAL	:= xFilial("JCS")
					JCS->JCS_NUMRA	:= cNumra
				endif
			else
				RecLock("JCS",.F.)
			endif
			
			if JCS->( !eof() )
				if !GDDeleted(i,aHeader,aCols)
					for j := 1 to len( aHeader )
					    if Alltrim(aHeader[j,2]) $ "JCS_CURPAD/JCS_CODIGO"
					    	if Empty(aCols[i,j])
					    		loop
					    	endif
						elseif Alltrim(aHeader[j,2]) # "JCS_STATUS"
							JCS->( FieldPut( FieldPos( aHeader[j,2] ), aCols[i,j] ) ) 		
						endif
					next j
				else
					JCS->( dbDelete() )
				endif
				JCS->( msUnlock() )
			endif
		next i
		
		while GetSX8Len() > nSaveSX8
			ConfirmSX8()
		end
	else
	   	Aviso(STR0191,STR0249,{"OK"}) //"Aviso"###"Nใo existem Anแlises de Grade cadastradas para o Aluno em questใo !"
		lRet := .F.		
	endif
	
endif

Return lRet      




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACManutAnaบAutor  ณDenis D. Almeida    บ Data ณ  15/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua manuten็ใo da Anแlise de Grade Curricular Curso Vig  บฑฑ
ฑฑบ          ณPeriodo Letivo e Turma                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACManutAna( cAnalise, lExterno )

Local lRet := .T. 

Default lExterno := .F.

//Procura por dados da Analise de Grade
JCS->( dbSetOrder(5) )
JCS->( dbSeek(xFilial("JCS")+cAnalise ) )

if JCS->( Found() )
	if JCS->JCS_STATUS == "1"
		if Empty(JCS->JCS_CURSO) .or. Empty(JCS->JCS_TURMA)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRotina para sele็ใo de Curso Vigente que nใo foi informado pelo Coordenador durante a inclusใo da Anแlise de Gradeณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ACSelcAnFn( JCS->JCS_CODIGO )
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza GetDAdos referente a manuten็ใo de Anแlise de Grade ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !lExterno
				ACAtGetDad( JCS->JCS_NUMRA )
			endif
		else
			Aviso(STR0191,STR0251,{"OK"}) //"Aviso"###"Curso Vigente e Turma enconrtam-se cadastrados para a Anแlise de Grade em questใo !"
		endif
	else
		Aviso(STR0191,STR0252,{"OK"}) //"Aviso"###"A Anแlise de Grade selecionada encontra-se finalizada ! Nใo serแ permitida aletra็๕es na mesma !"
		lRet := .F.
	endif
else
	Aviso(STR0191,STR0249,{"OK"}) //"Aviso"###"Nใo existem Anแlises de Grade cadastradas para o Aluno em questใo !"
	lRet := .F.
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAtGetDadบAutor  ณDenis D. Almeida    บ Data ณ  15/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza GetDados referente a Manuten็ใo da Anแlise de Gradeบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACAtGetDad( cNumra )

Local nX 		:= 0
Local aColsAux  := {}

Inclui := .T.

dbSelectArea("JCS")
dbSetOrder(4)

If !Empty(cNumra)	
	aColsAux  := {}

	dbSeek(xFilial("JCS")+cNumra)
	While !Eof() .And. xFilial("JCS")+cNumra == JCS->JCS_FILIAL+JCS->JCS_NUMRA
		aAdd( aColsAux, Array(Len(aHeader)+1) )
		
		For nX := 1 To Len(aColsAux[1])-1
			If Alltrim(aDadosJCS[nX,1]) == "JCS_DCURPA"
				aColsAux[Len(aColsAux)][nX] := Posicione("JAF",1,xFilial("JAF")+JCS->JCS_CURPAD,"JAF_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_DCURSO"
				aColsAux[Len(aColsAux)][nX] := Posicione("JAH",1,xFilial("JAH")+JCS->JCS_CURSO,"JAH_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_DHABIL"
				aColsAux[Len(aColsAux)][nX] := Posicione("JDK",1,xFilial("JDK")+JCS->JCS_HABILI,"JDK_DESC")
			ElseIf Alltrim(aDadosJCS[nX,1]) == "JCS_STATUS"
				aColsAux[Len(aColsAux)][nX] := iif(JCS->JCS_STATUS=="1",STR0245,STR0246) //"Em Aberto"###"Finalizada"
			Else
				aColsAux[Len(aColsAux)][nX] := FieldGet( FieldPos(aDadosJCS[nX][1]) )
			Endif
		Next nX
		
		aColsAux[Len(aColsAux)][Len(aHeader)+1] := .F.
		
		dbSkip()
	Enddo
Endif

aColsAux := aSort( aColsAux,,, {|x,y| x[9] > y[9]} )

if Len(aColsAux) > 0
	Inclui := .F.
endif

If Empty(aColsAux)
	aColsAux := Array(1,Len(aHeader)+1)
	For nX:=1 to Len(aHeader)
		aColsAux[1][nX] := CriaVar(aHeader[nX][2])
	Next nX
	aColsAux[1][Len(aHeader)+1] := .F.
Endif
//******************************************************************************************************************
// Atualiza a GetDados com o aColsAux preenchido pelo retorno da Query
//******************************************************************************************************************
oGetD:aHeader 	:= aClone(aHeader)
oGetD:aCols		:= aClone(aColsAux)
oGetD:ForceRefresh()

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAnalTOK	บAutor  ณDenis D. Almeida    บ Data ณ  15/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsistencia dos Dados relativos a tela de Manuetn็ใo da    บฑฑ
ฑฑบ          ณAnalise                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAnalTOK()

Local lRet 	:= .T.
Local i    	:= 0

if Len(aCols) > 0
	for i := 1 To Len(aCols)
		if Empty( GDFieldGet("JCS_CODIGO",i,,aHeader,aCols) )
			Aviso(STR0191,STR0253,{"OK"}) //"Aviso"###"Nใo ้ permitida manuten็ใo de registros onde, nใo exista vํnculo com a Anแlise de Grade !"
			lRet := .F.
		endif				
	next i
else
	Aviso(STR0191,STR0249,{"OK"}) //"Aviso"###"Nใo existem Anแlises de Grade cadastradas para o Aluno em questใo !"
	lRet := .F.
endif

Return lRet   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAcCompAtiv ณAutor  ณ Eduardo de Souza     ณ Data ณ 21/Fev/06ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Verifica se o componente curricular do aluno preve ativida-ณฑฑ
ฑฑณ          ณ des, para entao verificar se o mesmo foi aprovado ou nao   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Componentes Curriculares                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcCompAtiv( cNumRa, cCodCur, cPerlet, cHabili, cComp )
Local aArea		:= GetArea()	//Salva a area de trabalho do Protheus
Local cCodMod  	:= "" 			//Codigo do Modelo
Local lRet		:= .T.			//Retorna se as atividades foram concluidas ou nao
Local lCompAtv	:= .F.			//Verifica se no curso,periodo letivo, foi configurado atividades
Local nCargaRlz	:= 0			//Carga horaria realizada
Local nCredRlz	:= 0			//Creditos realizados
Local cCargaHor	:= ""			//Tipo Controle: Carga Horaria
Local cCredito	:= ""			//Tipo Controle: Creditos
Local nValor	:= 0			//Valor total de carga horaria ou creditos, para ser utilizado temporariamente em atribuicoes
Local nValorMax	:= 0			//Valor maximo de carga horaria ou creditos que sera considerado para calculo do componente
Local aRet		:= { .T., 0, 0 }//Array com os dados
Local aControle	:= {}			//Array para controle das realizacoes das atividades	
Local nPosItem	:= 0			//Indica a posicao do item do modelo
Local nInd,nInd2:= 0			//Contador para laco     
Local cNomeArq   := "UpdGE04.LOG"
/***********************************************************************************************************************
Estrutura do array de controle.
aControle
[n] - Indica o item do modelo
[1] - Tipo de Controle Carga
[2] - Minimo carga exigido
[3] - Maximo carga permitida
[4] - Valido para o grupo de atividades
[5] - Quantidade realizada (carga)
[6] - Tipo de Controle Credito
[7] - Minimo credito exigido
[8] - Maximo credito permitido
[9] - Valido para o grupo de atividades
[10] - Quantidade realizada (credito)

/**************************************************************************************************
Verifica se existe atividades configuradas para o curso/periodo letivo/habilitacao*/
DbSelectArea("JI5")		//Curso Vigente x Atividades
JI5->(DbSetOrder(1))
/******************************************************************************************
Verifica se existe atividade para esse periodo*/
lCompAtv := JI5->( DbSeek( xFilial("JI5") + cCodCur + cPerlet + cHabili + cComp ) )

If !lCompAtv //Nao existe atividades configuradas para esse curso/periodo
	RestArea( aArea ) 
	aRet[1] := .T.
	Return aRet
Endif

cCodMod  	:= Posicione( "JI3", 1, xFilial("JI3")+cCodCur+cPerlet+cHabili+cComp, "JI3_CODMOD" ) //Codigo do Modelo

AcaLogTab( cNomeArq, "ACCompAtiv", "Inicio do While", "RA " + cNumRA  )
	
/******************************************************************************************************************************
Varre todas as atividades (cabecalho) cadastradas para o curso / periodo letivo*/
While JI5->(!EOF() .And. JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP == xFilial("JI5")+cCodCur+cPerlet+cHabili+cComp ) 
	cCargaHor := Posicione( "JHW", 1, xFilial("JHW") + cCodMod + JI5->JI5_ITEMOD, "JHW_CARGA" )
	cCredito  := Posicione( "JHW", 1, xFilial("JHW") + cCodMod + JI5->JI5_ITEMOD, "JHW_CREDIT" )
	/***********************************************************************************************************************
	Verifica se o item do modelo ja esta inserido no array*/
	nPosItem := aScan( aControle, {|x| x[1] == JI5->JI5_ITEMOD } )
	/*************************************************************
	Cria o item no array, se ele nao existir*/
	If nPosItem == 0
		aAdd( aControle,  { JI5->JI5_ITEMOD })
		aAdd( aControle[Len(aControle)], { cCargaHor, 0, 0, 0, 0, cCredito, 0, 0, 0, 0 } )
		nPosItem := aScan( aControle, {|x| x[1] == JI5->JI5_ITEMOD } )
		/**********************************************************************************************************
		Preenche o array com os dados do item do modelo
		/***********************************************
		Carga Horaria*/
		Do Case
			Case cCargaHor == "2"		//2 - Controla Minimo
				aControle[nPosItem][2][2] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CarMin")
			Case cCargaHor == "3"		//3 - Controla Maximo
				aControle[nPosItem][2][3] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CarMax")		
			Case cCargaHor == "4"		//4 - Controla Ambos (minimo e maximo)
				aControle[nPosItem][2][2] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CarMin")
				aControle[nPosItem][2][3] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CarMax")
		EndCase
		/***********************************************
		Credito*/
		Do Case
			Case cCredito == "2"		//2 - Controla Minimo
				aControle[nPosItem][2][7] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CreMin")
			Case cCredito == "3"		//3 - Controla Maximo
				aControle[nPosItem][2][8] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CreMax")		
			Case cCredito == "4"		//4 - Controla Ambos (minimo e maximo)
				aControle[nPosItem][2][7] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CreMin")
				aControle[nPosItem][2][8] := Posicione( "JI4", 1, xFilial("JI4")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD, "JI4_CreMax")
		EndCase			
	Endif

	/***********************************************************************************************************************
	Verifica a carga horaria*/
	If cCargaHor <> "1"		//Significa que realiza algum tipo de controle
		nValorMax := Posicione( "JI5", 1, xFilial("JI5")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD+JI5->JI5_CODGRP,"JI5_CARGA")
		nValor := AcCompAtvHrs( cNumRa, cCodCur, cPerlet, cHabili, cComp, JI5->JI5_CODGRP, "JII_CARGA" )
		/********************************************************************************
		Verifica o cumprimento da atividade*/
		If nValor >= nValorMax
			aControle[nPosItem][2][4] += nValorMax
			aControle[nPosItem][2][5] += nValor
		Endif
	Endif
	/***********************************************************************************************************************
	Verifica os creditos*/
	If cCredito <> "1"		//Significa que realiza algum tipo de controle
		nValorMax := Posicione( "JI5", 1, xFilial("JI5")+cCodCur+cPerlet+cHabili+cComp+JI5->JI5_ITEMOD+JI5->JI5_CODGRP,"JI5_CREDIT")
		nValor := AcCompAtvHrs( cNumRa, cCodCur, cPerlet, cHabili, cComp, JI5->JI5_CODGRP, "JII_CREDIT" )
		/********************************************************************************
		Verifica o cumprimento da atividade*/
		If nValor >= nValorMax
			aControle[nPosItem][2][9] += nValorMax
			aControle[nPosItem][2][10] += nValor
		Endif
	Endif
	/***********************************************************************************************************************
	Realiza a verificacao de aprovacao ou nao da atividade*/	
	JI5->( dbSkip() )
End

AcaLogTab( cNomeArq, "ACCompAtiv", "Fim do While", "RA " + cNumRA  )

AcaLogTab( cNomeArq, "ACCompAtiv", "Inicio do ForNext", "RA " + cNumRA  )

/************************************************************************************************************************
Varre o array, realizando as verificacoes*/
For nInd := 1 to Len(aControle)
	/**********************************************************
	Carga Horaria*/
	If aControle[nInd][2][1] <> "1"	//Realiza algum controle
		If aControle[nInd][2][1] == "2" .OR. aControle[nInd][2][1] == "4"	//Controla Minimo / Controla Ambos
			If aControle[nInd][2][2] > aControle[nInd][2][4]	//Nao atingiu, pelo minimo
				lRet := .F.
			Else
				nCargaRlz += aControle[nInd][2][5]	//Atingiu controle; portanto, soma as horas realizadas
			Endif
		Else
			nCargaRlz += aControle[nInd][2][5] //Controla pelo maximo
		Endif
	Endif
	/**********************************************************
	Credito*/
	If aControle[nInd][2][6] <> "1"	//Realiza algum controle
		If aControle[nInd][2][6] == "2" .OR. aControle[nInd][2][6] == "4"	//Controla Minimo / Controla Ambos
			If aControle[nInd][2][7] > aControle[nInd][2][9]	//Nao atingiu, pelo minimo
				lRet := .F.
			Else
				nCredRlz += aControle[nInd][2][10]	//Atingiu controle; portanto, soma os creditos realizados
			Endif
		Else
			nCredRlz += aControle[nInd][2][10] //Controla pelo maximo
		Endif
	Endif

Next nInd                                                                           

AcaLogTab( cNomeArq, "ACCompAtiv", "Fim do ForNext", "RA " + cNumRA  )
/******************************************************************************
Ajusta os valores para retorno da funcao.*/
aRet[1] := lRet	//Se .T. as atividades foram cumpridas
aRet[2] := nCargaRlz //Carga Realizada
aRet[3] := nCredRlz	//Carga Realizada

RestArea( aArea )
Return aRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAcCompAtvHrsณAutor ณ Eduardo de Souza     ณ Data ณ 23/Fev/06ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna a quantidade de horas ou creditos de determinado   ณฑฑ
ฑฑณ          ณ aluno, curso, periodo, componente                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Componentes Curriculares                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcCompAtvHrs( cNumra, cCodCur, cPerlet, cHabili, cComp, cCodGrp, cCampo )
Local aArea		:= GetArea()
Local nValor	:=	0			//Valor total da carga horaria ou creditos apontados como atividades
Local cQuery	:= ""
/***********************************************************************
Realiza a consulta*/
cQuery := "SELECT SUM(JII_CARGA) TOTCARGA, SUM(JII_CREDIT) TOTCRED FROM "
cQuery += RetSQLName("JII")+" WHERE JII_NUMRA = '" + cNumra + "' "
cQuery += "	AND	JII_CODCUR = '" + cCodCur + "' AND JII_PERLET = '" + cPerlet + "' "
cQuery += "	AND JII_HABILI = '" + cHabili + "' AND JII_COMP = '" + cComp + "'  AND JII_CODGRP = '" + cCodGrp + "' "
cQuery += "	AND JII_SITUAC = '2' "		//Somente confirmado
cQuery += "	AND JII_FILIAL = '" + xFilial("JII") + "' "
cQuery += "	AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "JIITMP", .T., .T. )
/*************************************************************
Atribui o valor, para ser utilizado pela funcao chamadora*/
Do Case
	Case cCampo == "JII_CARGA"
		nValor := JIITMP->TOTCARGA
	Case cCampo == "JII_CREDIT"
		nValor := JIITMP->TOTCRED	
	Case cCampo == ""
		/************************************************************************************
		Se nao for informado, a funcao deve retornar a soma da carga horaria mais credito*/
		nValor := JIITMP->TOTCARGA + JIITMP->TOTCRED
EndCase

JIITMP->(dbCloseArea())
RestArea(aArea)	

Return nValor



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAcCompDiscHsณAutor ณ Eduardo de Souza     ณ Data ณ 06/Mar/06ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna a quantidade de horas ou creditos de determinado   ณฑฑ
ฑฑณ          ณ aluno, curso, periodo, componente, para disciplinas        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Componentes Curriculares                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcCompDiscHs( cNumra, cCodCur, cPerlet, cHabili, cComp, lOutCur, cOutCur, cOutPer, cOutHab )
Local aArea		:= GetArea()
Local aRet		:= { 0, 0 }		//Retorna o valor de horas e creditos
Local cQuery	:= ""
Local cNomeArq  := "UpdGE04.LOG"

Default lOutCur := .F.

AcaLogTab( cNomeArq, "ACCompDiscHs", "Inicio da query", "RA " + cNumRA  )

/***********************************************************************
Realiza a consulta*/
cQuery := "SELECT DISTINCT JAS_CODDIS, JAS_CARGA, JAS_CREDIT FROM " 
cQuery += RetSQLName("JAS") + " JAS, " + RetSQLName("JC7") + " JC7, " + RetSQLName("JI4") + " JI4 " 
cQuery += " WHERE  "
cQuery += "	JI4.JI4_CODCUR = JAS.JAS_CODCUR "
cQuery += "	AND JI4.JI4_PERLET = JAS.JAS_PERLET AND JI4.JI4_HABILI = JAS.JAS_HABILI "
cQuery += "	AND JC7.JC7_CODCUR = JAS.JAS_CODCUR	 AND JC7.JC7_PERLET = JAS.JAS_PERLET AND JC7.JC7_HABILI = JAS.JAS_HABILI "
cQuery += "	AND JC7.JC7_CODCUR = '" + cCodCur + "' AND JC7.JC7_PERLET = '" + cPerlet + "' AND JC7.JC7_HABILI = '" + cHabili + "' "
cQuery += "	AND JI4.JI4_COMP = JAS.JAS_COMP AND JI4.JI4_ITEMOD = JAS.JAS_ITEMOD "
cQuery += "	AND JAS.JAS_COMP = '" + cComp + "' AND JC7.JC7_NUMRA = '" + cNumRa + "' "
cQuery += "	AND JC7.JC7_SITUAC NOT IN ('1', '6', '7', '9', 'A')	"		//Nao esteja Cursando, Exame, Trancado, Cancelado, A cursar
cQuery += " AND JC7.JC7_DISCIP = JAS_CODDIS "
cQuery += "	AND JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "	AND JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
cQuery += "	AND JI4.JI4_FILIAL = '" + xFilial("JI4") + "' "
cQuery += "	AND JC7.D_E_L_E_T_ = ' ' "
cQuery += "	AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "	AND JI4.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "JASTMP", .T., .T. )

AcaLogTab( cNomeArq, "ACCompDiscHs", "fim da query", "RA " + cNumRA  )

/*************************************************************
Atribui o valor, para ser utilizado pela funcao chamadora*/
while JASTMP->( !EoF() )
	aRet[1] += JASTMP->JAS_CARGA
	aRet[2] += JASTMP->JAS_CREDIT
	JASTMP->( dbSkip() )
end
				
JASTMP->(dbCloseArea())

RestArea(aArea)	

Return aRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACFilUnid บAutor  ณDenis D. Almeida    บ Data ณ  03/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTransferencia de Unidade e Turno                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACFilUnid(cNumRA,cCurso1,cPerlet1,cTurma1,nType)

Local lRet := .T.
//Transferencia de Unidade
if nType == 1
	Private MV_PAR32 := Posicione("JBK",3,xFilial("JBK")+"1"+JAH->JAH_CODIGO,"JBK_PERLET")
	Private MV_PAR33 := Posicione("JBK",3,xFilial("JBK")+"1"+JAH->JAH_CODIGO,"JBK_TURMA")
	Private MV_PAR34 := Posicione("JBK",3,xFilial("JBK")+"1"+JAH->JAH_CODIGO,"JBK_HABILI")
	
	if !cPerlet1+cTurma1 == MV_PAR32+MV_PAR33		
		lRet := .T.
	endif
endif

Return lRet       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTurnoValบAutor  ณDenis D. Almeida    บ Data ณ  17/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta filtro relativo as Turnos do Aluno                  บฑฑ
ฑฑบ          ณConsulta SXB - J781                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                          
Function ACTurnoVal()

Local lRet := .F.
//Local cCurPadr := Posicione("JAH",1,xFilial("JAH")+M->MV_PAR03,"JAH_CURSO")

JAH->( dbSetorder(1) )
JBO->( dbSetorder(1) )
if M->MV_PAR10 # Posicione("JAH",1,xFilial("JAH")+JBO->JBO_CODCUR,"JAH_TURNO")//.and. cCurPadr == Posicione("JAH",1,xFilial("JAH")+JBO->JBO_CODCUR,"JAH_CURSO") 
	lRet := .T. 
else
	lRet := .F.
endif 

if M->MV_PAR05 == JBO->JBO_PERLET
	lRet := .T.
else
	lRet := .F.
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบProgram   ณlLogJHT_JHUบAuthor ณAlexandre Silva     บ Date ณ  19/05/06  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o log das alteracoes realizadas no arquivo JC7       บฑฑ
ฑฑบ          ณ no arquivo JHU                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ SIGAGE                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function lLogJHT_JHU(cCurso,cPerLet,cHabilitacao,cTurma,cDiscip,lMatricula)

Local cQuery 	:= ""
Local cSeq		:= ""
Local cArqTrb   := CriaTrab(,.F.)
Local cTipo     := ""
Local nPosDis   := 0 
Local aDiscip   := {}
Local lSeek 
Local lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Local lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))      

if lExistJHU .and. lExistJHT
	cTipo := iif(lMatricula,"310","308")
	
	if cLogVar <> TRB->TRB_CODCUR
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Gravar o log do cabecalho																		   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "JHT", .T. )
		JHT->JHT_FILIAL	:= xFilial("JHT")
		JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
		JHT->JHT_TIPO	:= cTipo
		JHT->JHT_NUMRA	:= M->JA2_NUMRA
		JHT->JHT_CODCUR	:= TRB->TRB_CODCUR
		JHT->JHT_PERLET	:= TRB->TRB_PERLET
		JHT->JHT_HABILI	:= TRB->TRB_HABILI
		JHT->JHT_TURMA	:= TRB->TRB_TURMA
		JHT->JHT_DATA	:= Date()
		JHT->JHT_HORA	:= Time()
		JHT->JHT_USER	:= cUserName
		JHT->JHT_NUMREQ	:= ""
		JHT->JHT_CURDES	:= ""
		JHT->JHT_PERDES	:= ""
		JHT->JHT_HABDES	:= ""
		JHT->JHT_TURDES	:= ""
		JHT->JHT_BEATIV	:= Posicione("JBE",1,xFilial("JBE")+M->JA2_NUMRA+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA,"JBE_ATIVO")
		JHT->JHT_BESITU	:= Posicione("JBE",1,xFilial("JBE")+M->JA2_NUMRA+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA,"JBE_SITUAC")
		JHT->JHT_BETIPO	:= Posicione("JBE",1,xFilial("JBE")+M->JA2_NUMRA+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA,"JBE_TIPO")
		JHT->( msUnlock() )
		ConfirmSX8()
		cJHTNum  := JHT->JHT_NUM
		cLogVar  := TRB->TRB_CODCUR
	endif
	
	if !lMatricula
		//So inclui as Disciplinas que sofreram qualquer tipo de altera็๕es na Aloca็ใo
		nPosDis := Ascan( aDiscipAlt, {|x| Alltrim(x[1]) == Alltrim(cDiscip) })
		if nPosDis > 0
			JC7->( dbSetOrder(1) )
			JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA+Alltrim(cDiscip) ) )
		   	if JC7->( Found() )
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณGrava usuแrio na tabela JC7 da altera็ใoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if JC7->(FieldPos("JC7_USRALT")) > 0
					RecLock("JC7", .F.)
					JC7->JC7_USRALT	:= cUserName
					JC7->JC7_DATAAL	:= date()
					JC7->JC7_HORAAL	:= time()
					JC7->(MsUnLock())
				endif
			endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGravacao dos logs de alteracoes itensณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cQuery := "Select Min( JHU_SEQDIS ) SEQ "
			cQuery += "  from "
			cQuery += RetSQLName("JHT")+" JHT, "
			cQuery += RetSQLName("JHU")+" JHU "
			cQuery += " where JHT_FILIAL = '"+xFilial("JHT")+"' and JHT.D_E_L_E_T_ = ' '"
			cQuery += "   and JHU_FILIAL = '"+xFilial("JHU")+"' and JHU.D_E_L_E_T_ = ' '"
			cQuery += "   and JHT_NUM    = JHU_NUM "
			cQuery += "   and JHT_NUMRA  = '"+M->JA2_NUMRA+"' "
			cQuery += "   and JHT_CODCUR = '"+TRB->TRB_CODCUR+"' "
			cQuery += "   and JHT_PERLET = '"+TRB->TRB_PERLET+"' "
			cQuery += "   and JHT_HABILI = '"+TRB->TRB_HABILI+"' "
			cQuery += "   and JHT_TURMA  = '"+TRB->TRB_TURMA+"' "
			cQuery += "   and JHU_CODDIS = '"+cDiscip+"' "
			If Select(cArqTrb) > 0
				(cArqTrb)->(DbCloseArea())
				dbSelectArea("JBE")
			EndIf
			dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
			
			if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
				cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
			else
				cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
			endif
			(cArqTrb)->( dbCloseArea() )
			dbSelectAreA("JC7")
			
			if !Empty(cJHTNum)
				// Verifica se registro existe para posterior inclusao ou alteracao
				JHU->( dbSetOrder(1) )
				lSeek := JHU->( dbSeek( xFilial("JHU")+JHT->JHT_NUM+JC7->JC7_DISCIP ) )
				
				RecLock("JHU", !lSeek )
				JHU->JHU_FILIAL	:= xFilial("JHU")
				JHU->JHU_NUM	:= cJHTNum
				JHU->JHU_CODDIS	:= TRB->TRB_DISCIP
				JHU->JHU_SEQDIS	:= cSeq
				JHU->JHU_C7SITD	:= TRB->TRB_SITDIS
				JHU->JHU_C7SITU	:= TRB->TRB_SITUAC
				JHU->JHU_C7MEDF	:= TRB->TRB_MEDFIM
				JHU->JHU_C7MEDC	:= TRB->TRB_MEDCON
				JHU->JHU_C7DMEC	:= space(TamSX3("JHU_C7DMEC")[1])
				JHU->JHU_C7CINS	:= space(TamSX3("JHU_C7CINS")[1])
				JHU->JHU_C7AINS	:= space(TamSX3("JHU_C7AINS")[1])
				JHU->JHU_C7TPCU	:= space(TamSX3("JHU_C7TPCU")[1])
				if JHU->( FieldPos("JHU_COMP") ) > 0
					JHU->JHU_COMP	:= space(TamSX3("JHU_COMP")[1])
				endif
				JHU->(MsUnLock())
			endif
		endif
	else 	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGravacao dos logs de alteracoes itensณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := "Select Min( JHU_SEQDIS ) SEQ "
		cQuery += "  from "
		cQuery += RetSQLName("JHT")+" JHT, "
		cQuery += RetSQLName("JHU")+" JHU "
		cQuery += " where JHT_FILIAL = '"+xFilial("JHT")+"' and JHT.D_E_L_E_T_ = ' '"
		cQuery += "   and JHU_FILIAL = '"+xFilial("JHU")+"' and JHU.D_E_L_E_T_ = ' '"
		cQuery += "   and JHT_NUM    = JHU_NUM "
		cQuery += "   and JHT_NUMRA  = '"+M->JA2_NUMRA+"' "
		cQuery += "   and JHT_CODCUR = '"+TRB->TRB_CODCUR+"' "
		cQuery += "   and JHT_PERLET = '"+TRB->TRB_PERLET+"' "
		cQuery += "   and JHT_HABILI = '"+TRB->TRB_HABILI+"' "
		cQuery += "   and JHT_TURMA  = '"+TRB->TRB_TURMA+"' "
		cQuery += "   and JHU_CODDIS = '"+cDiscip+"' "
		If Select(cArqTrb) > 0
			(cArqTrb)->(DbCloseArea())
			dbSelectArea("JBE")
		EndIf
		dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
		
		if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
			cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
		else
			cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
		endif
		(cArqTrb)->( dbCloseArea() )
		dbSelectAreA("JC7")
		
		if !Empty(cJHTNum)
			// Verifica se registro existe para posterior inclusao ou alteracao
			JHU->( dbSetOrder(1) )
			lSeek := JHU->( dbSeek( xFilial("JHU")+JHT->JHT_NUM+JC7->JC7_DISCIP ) )
			
			RecLock("JHU", !lSeek )
			JHU->JHU_FILIAL	:= xFilial("JHU")
			JHU->JHU_NUM	:= cJHTNum
			JHU->JHU_CODDIS	:= TRB->TRB_DISCIP
			JHU->JHU_SEQDIS	:= cSeq
			JHU->JHU_C7SITD	:= TRB->TRB_SITDIS
			JHU->JHU_C7SITU	:= TRB->TRB_SITUAC
			JHU->JHU_C7MEDF	:= TRB->TRB_MEDFIM
			JHU->JHU_C7MEDC	:= TRB->TRB_MEDCON
			JHU->JHU_C7DMEC	:= space(TamSX3("JHU_C7DMEC")[1])
			JHU->JHU_C7CINS	:= space(TamSX3("JHU_C7CINS")[1])
			JHU->JHU_C7AINS	:= space(TamSX3("JHU_C7AINS")[1])
			JHU->JHU_C7TPCU	:= space(TamSX3("JHU_C7TPCU")[1])
			if JHU->( FieldPos("JHU_COMP") ) > 0
				JHU->JHU_COMP	:= space(TamSX3("JHU_COMP")[1])
			endif
			JHU->(MsUnLock())
		endif
	endif
else
	cQuery 	:= ""
	cSeq	:= ""
endif

Return .T.    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบProgram   ณACLogRequerบAuthor ณDenis D. Almeida    บ Date ณ  23/05/06  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o log das alteracoes realizadas no arquivo JBH JBI	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function ACLogRequer(cRequerim,nOpc,cNumRA)
/******************************************************************************/
//Rotina para atualiza็ใo de Logs referentes a Altera็๕es, Inclus๕es, Exlus็๕es
//Manuten็๕es nos Requerimentos diversos
//Rotina especํfica para o Painel do Aluno Tabelas JHR JHS
/******************************************************************************/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclara็ใo de variaveis Locais ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lRet 		 := .T.
Local nInd       := 0
Local nCpo       := 0
Local nCont      := 0
Local cMemo      := ""
Local aHeaderL   := {}
Local aColsL   	 := {}
Local nUsado     := 0
Local nLenaColsL := 0
Local nPosDtEnt  := 0
Local nPosDtSai  := 0
Local nPosStat   := 0
Local nPosDep    := 0
Local nPosHEnt   := 0
Local nPosHSai   := 0
Local nPosMemo   := 0
Local nCnt       := 0
Local dDtEnt 	 := CtoD("  /  /  ")
Local cHrEnt 	 := ""
Local dDtSai 	 := CtoD("  /  /  ")
Local cHrSai 	 := ""
Local cStatusC	 := ""
Local dDtEntAtu  := CtoD("  /  /  ")
Local cHrEntAtu  := ""
Local dDtSaiAtu  := CtoD("  /  /  ")
Local cHrSaiAtu  := ""
Local cStatusCA	 := ""
Local cTipoOper  := ""
Local lAlteraLog := .F.
Local lExistJHS  := TCCanOpen(RetSqlName("JHS"))
Local lExistJHR  := TCCanOpen(RetSqlName("JHR"))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gravar o log do cabecalho																		   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lExistJHS .and. lExistJHR
	dbSelectArea( "JHS" )
	if Len(cNumRA) > 0
		if cJBHLog <> cNumRA
			Do Case
				Case nOpc == 3 //Inclusใo
					cTipoOper := STR0274 //"Inclusao"
				Case nOpc == 4 //Alteracao
					cTipoOper := STR0275 //"Alteracao"
				Case nOpc == 5 //Exclusao
					cTipoOper := STR0276 //"Exclusao"
				Case nOpc == 6 //Manutencao
					cTipoOper := STR0277 //"Manutencao"
			EndCase
			RecLock( "JHS", .T. )
			JHS->JHS_FILIAL	:= xFilial("JHS")
			JHS->JHS_NUM	:= GetSXENum("JHS", "JHS_NUM")
			JHS->JHS_NREQUE := M->JBH_NUM
			JHS->JHS_TPOPER := cTipoOper
			JHS->JHS_TIPO	:= M->JBH_TIPO
			JHS->JHS_CODIDE	:= cNumRA
			JHS->JHS_DATA	:= Date()
			JHS->JHS_HORA	:= Time()
			JHS->JHS_USERLO	:= cUserName
			JHS->JHS_VERSAO	:= M->JBH_VERSAO
			JHS->JHS_TIPSOL	:= M->JBH_TIPSOL
			JHS->JHS_QUANT	:= M->JBH_QUANT
			JHS->JHS_STATUS	:= M->JBH_STATUS
			JHS->( msUnlock() )
			ConfirmSX8()
			cNumLog := JHS->JHS_NUM
			cJBHLog := cNumRA
		endif
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera Logs do fluxo do Requerimento.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlimenta o aCols e aHeaderL para os itens do Configurador de Requerimentos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("JBI"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "JBI"
		If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
			nUsado++
			Aadd(aHeaderL,{Trim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			"",;
			SX3->X3_TIPO,;
			"",;
			"" })
		EndIf
		SX3->(DbSkip())
	End
	//Pesquisa de campos na tabela de Fluxo do Requerimento
	JBJ->( dbSetOrder(1) )
	JBI->( dbSetOrder(1) )
	If JBI->( dbSeek( xFilial("JBI")+cRequerim ) )
		Do While JBI->( !eof() .and. JBI_FILIAL+JBI_NUM == xFilial("JBI")+cRequerim )
			Aadd(aColsL,Array(nUsado+1))
			nLenaColsL := Len(aColsL)
			For nCont := 1 To nUsado
				If aHeaderL[nCont][2] = "JBI_OBSERV"
					aColsL[nLenaColsL][nCont] := MSMM( JBI->JBI_MEMO1 )
				Elseif aHeaderL[nCont][2] $ "JBI_DTENT/JBI_DTSAI"
					aColsL[nLenaColsL][nCont] := JBI->( FieldGet(FieldPos(aHeaderL[nCont][2])) )
				Else
					aColsL[nLenaColsL][nCont] := JBI->( FieldGet(FieldPos(aHeaderL[nCont][2])) )
				EndIf
			Next nCont
			aColsL[nLenaColsL][nUsado+1] := .F.
			JBI->( dbSkip() )
		EndDo
	Else
		Aadd(aColsL,Array(nUsado+1))
		For nCont := 1 To nUsado
			aColsL[1][nCont] := CriaVar(aHeaderL[nCont][2])
		Next nCont
		aColsL[1][nUsado+1] := .F.
	EndIf
	//Grava็ใo de Logs
	nPosDtEnt  := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_DTENT"})
	nPosDtSai  := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_DTSAI"})
	nPosStat   := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_STATUS"})
	nPosDep    := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_CODDEP"})
	nPosHEnt   := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_HRENT"})
	nPosHSai   := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_HRSAI"})
	nPosMemo   := Ascan(aHeaderL, {|x| AllTrim(x[2]) == "JBI_MEMO1"})
	
	For nInd := 1 To len(aColsL)
		//Verifica se a chamada estแ sendo efetuada pela rotina de Manuten็ใod de Requerimentos
		if nOpc == 6 .or. nOpc == 4
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se Fluxo do Requerimento sofreu altera็๕es para grava็ใo de Logณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nCnt := 1 To Len(aCols)
				if aColsL[nInd][nPosDep]+StrZero(nInd,Tamsx3("JHR_ORDEM")[1]) == aCols[nCnt][nPosDep]+StrZero(nCnt,Tamsx3("JHR_ORDEM")[1])
					//Valores Existentes na tabela JBI Antes das atualiza็๕es
					dDtEnt 		:= aCols[nCnt][nPosDtEnt] //Data de entrada Anterior
					cHrEnt 		:= aCols[nCnt][nPosHEnt]  //Hora de Entrada Anterior
					dDtSai 		:= aCols[nCnt][nPosDtSai] //Data de Saida Anterior
					cHrSai 		:= aCols[nCnt][nPosHSai]  //Hora de Saida Anterior
					cStatusC	:= aCols[nCnt][nPosStat]  //Situa็ใo Anterior
					//Valores Existentes na tabela JBI Ap๓s atualiza็๕es
					dDtEntAtu 	:= aColsL[nInd][nPosDtEnt] //Data de entrada Anterior
					cHrEntAtu 	:= aColsL[nInd][nPosHEnt]  //Hora de Entrada Anterior
					dDtSaiAtu 	:= aColsL[nInd][nPosDtSai] //Data de Saida Anterior
					cHrSaiAtu 	:= aColsL[nInd][nPosHSai]  //Hora de Saida Anterior
					cStatusCA	:= aColsL[nInd][nPosStat]  //Situa็ใo Anterior
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCaso as informa็๕es no Array anterior (Fluxo do Requerimento)       ณ
					//ณe Array Ap๓s atualiza็๕es sejam diferentes, atualiza automaticamenteณ
					//ณas tabelas de Log de Opera็๕es JHS e JHR, caso contrแrio nใo        ณ
					//ณgrava informa็๕es que nใo sofreram altera็๕es.                      ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					if ( DtoS(dDtSai)+cHrSai+cStatusC == DtoS(dDtSaiAtu)+cHrSaiAtu+cStatusCA )
						lAlteraLog  := .F.
					else
						lAlteraLog	:= .T.
					endif
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณEfetua grava็ใo de Log dos Itens mecinando quais sofreramณ
					//ณaltera็๕es.                                              ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					RecLock("JHR", .T.)
					JHR->JHR_FILIAL := xFilial("JHR")
					JHR->JHR_NUM    := cNumLog
					JHR->JHR_ORDEM  := StrZero(nInd,Tamsx3("JHR_ORDEM")[1])
					JHR->JHR_CODDEP := aColsL[nInd][nPosDep]
					JHR->JHR_DTENT  := iif(Empty(aColsL[nInd][nPosDtEnt]),CtoD("  /  /  "),aColsL[nInd][nPosDtEnt])
					JHR->JHR_HRENT  := aColsL[nInd][nPosHEnt]
					JHR->JHR_DTSAI  := iif(Empty(aColsL[nInd][nPosDtSai]),CtoD("  /  /  "),aColsL[nInd][nPosDtSai])
					JHR->JHR_HRSAI  := aColsL[nInd][nPosHSai]
					JHR->JHR_STATUS := aColsL[nInd][nPosStat]
					JHR->JHR_PROTOC := iif(lAlteraLog,"S","N")
					if nPosMemo > 0
						cMemo := aColsL[nInd,nPosMemo]
						MSMM(,TamSx3("JHR_OBSERV")[1],,cMemo,1,,,"JHR","JHR_MEMO1")
					endif
					JHR->( MsUnLock() )
				endif
			Next nCnt
		elseif nOpc == 3 //Alteracao e Inclusao
			//Grava todo o fluxo do Requerimento em opera็๕es de Altera็ใo Exclus็ao Inclusใo de Requerimentos
			RecLock("JHR", .T.)
			JHR->JHR_FILIAL := xFilial("JHR")
			JHR->JHR_NUM    := cNumLog
			JHR->JHR_ORDEM  := StrZero(nInd,Tamsx3("JHR_ORDEM")[1])
			JHR->JHR_CODDEP := aColsL[nInd][nPosDep]
			JHR->JHR_DTENT  := iif(Empty(aColsL[nInd][nPosDtEnt]),CtoD("  /  /  "),aColsL[nInd][nPosDtEnt])
			JHR->JHR_HRENT  := aColsL[nInd][nPosHEnt]
			JHR->JHR_DTSAI  := iif(Empty(aColsL[nInd][nPosDtSai]),CtoD("  /  /  "),aColsL[nInd][nPosDtSai])
			JHR->JHR_HRSAI  := aColsL[nInd][nPosHSai]
			JHR->JHR_STATUS := aColsL[nInd][nPosStat]
			JHR->JHR_PROTOC := "N"
			if nPosMemo > 0
				cMemo := aColsL[nInd,nPosMemo]
				MSMM(,TamSx3("JHR_OBSERV")[1],,cMemo,1,,,"JHR","JHR_MEMO1")
			endif
			JHR->( MsUnLock() )
		elseif nOpc == 5 //Nos casos de Exclusao a tabela JBI jแ foi excluํda entใo tenho que pegar os valores
			//relativos ao processo anterior a exclusao.
			For nInd := 1 To len(aCols)
				RecLock("JHR", .T.)
				JHR->JHR_FILIAL := xFilial("JHR")
				JHR->JHR_NUM    := cNumLog
				JHR->JHR_ORDEM  := StrZero(nInd,Tamsx3("JHR_ORDEM")[1])
				JHR->JHR_CODDEP := aCols[nInd][nPosDep]
				JHR->JHR_DTENT  := iif(Empty(aCols[nInd][nPosDtEnt]),CtoD("  /  /  ") ,aCols[nInd][nPosDtEnt])
				JHR->JHR_HRENT  := aCols[nInd][nPosHEnt]
				JHR->JHR_DTSAI  := iif(Empty(aCols[nInd][nPosDtSai]),CtoD("  /  /  "),aCols[nInd][nPosDtSai])
				JHR->JHR_HRSAI  := aCols[nInd][nPosHSai]
				JHR->JHR_STATUS := aCols[nInd][nPosStat]
				JHR->JHR_PROTOC := iif(lAlteraLog,"S","N")
				if nPosMemo > 0
					cMemo := aCols[nInd,nPosMemo]
					MSMM(,TamSx3("JHR_OBSERV")[1],,cMemo,1,,,"JHR","JHR_MEMO1")
				endif
				JHR->( MsUnLock() )
			Next nInd
		endif
	Next nInd
	
endif

Return lRet        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบProgram   ณACRecPer   บAuthor ณFlavia Monzano      บ Date ณ  28/06/06  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Recupera o Ano Letivo e Periodo do Ano que o aluno terminouบฑฑ
ฑฑบ          ณ de Cursar as Disciplinas do Componente.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณACMedPai()                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function ACRecPer( cNumRa, cComp, cCodCur, cPerlet, cHabili )  
Local aRet 		:= {}		// Array de Retorno da Function
Local cQuery 	:= ""    // Variavel que armazena a Query de Filtro 
Local cNomeArq   := "UpdGE04.LOG"

cQuery := "select distinct JAR_ANOLET, JAR_PERIOD "
cQuery += "  from "
cQuery += RetSQLName("JAR")+" JAR  "
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "	  and JAR_CODCUR = '"+cCodCur+"' "
cQuery += "	  and JAR_PERLET = '"+cPerlet+"' "
cQuery += "	  and JAR_HABILI = '"+cHabili+"' "
cQuery += "   order by JAR_ANOLET, JAR_PERIOD DESC"

cQuery := ChangeQuery( cQuery )
			
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRY", .F., .F. )
		
If QRY->( ! Eof() )
	aAdd( aRet,  {QRY->JAR_ANOLET, QRY->JAR_PERIOD} )
else
	AcaLogTab( cNomeArq, "ACRecPer", "Nao Encontrado", "RA " + cNumRA + "Curso: " + cCodCur + "Componente: " + cComp )
Endif
QRY->( dbCloseArea() )

Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACComAvaP บAutor  ณRodrigo Fazan       บ Data ณ  14/JUL/06  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo compara avaliacoes dos cursos vigentes com o curso   บฑฑ
ฑฑบ          ณpool e retorna quais tem avalia็๕es diverjentes             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGE                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVerAvaP(cCodPool, aCursos, aCodDis)
local cQuery	:= ""
local i		 	:= 0
local lDiverg	:= .F.
local aCurDif	:= {}
local aRet		:= {}
local nAvaPool  := 0
local nAvaCur	:= 0
local cCurAnt   := ""
local cPerAnt	:= ""
local cHabAnt	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuery seleciona as avalia็๕es do curso Poolณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT * FROM "+RetSqlName("JBQ")+" JBQ "
cQuery += " WHERE JBQ_FILIAL = '"+xFilial("JBQ")+"'
cQuery += "   AND JBQ.D_E_L_E_T_ = ' ' "
cQuery += "   AND JBQ_CODCUR = '"+cCodPool+"' "
cQuery += "   AND JBQ_PERLET = '01'

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRA", .F., .F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConta as avaliacoes do curso Pool ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbEval({|| nAvaPool++ })
TRA->( dbGotop() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRoda o array com os cursos vigentes que serใo comparados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for i:= 1 to Len( aCursos )

	JBQ->( dbSetOrder(1) ) // posiciona as avaliacoes do curso em questao
	JBQ->( dbSeek(xFilial("JBQ")+aCursos[i,1]+aCursos[i,2]+aCursos[i,3]) )

	// faz a compara็ใo das avaliacoes do pool com os cursos vigentes relacionados a eles
	while JBQ->( !eof() ) .and. JBQ->(JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI) == xFilial("JBQ")+aCursos[i,1]+aCursos[i,2]+aCursos[i,3]
        if TRA->( !eof() )
	        nAvaCur++ // conta o numero de atividades do curso vigente
			
			if TRA->JBQ_CODAVA <> JBQ->JBQ_CODAVA .or. TRA->JBQ_TIPO   <> JBQ->JBQ_TIPO   .or.;
			   TRA->JBQ_CHAMAD <> JBQ->JBQ_CHAMAD .or. TRA->JBQ_ATIVID <> JBQ->JBQ_ATIVID
				// Adiciona no array as avalia็๕es divergentes
				aAdd(aCurDif, {JBQ->JBQ_CODCUR, JBQ->JBQ_PERLET, JBQ->JBQ_HABILI, JBQ_CODAVA, JBQ->JBQ_ATIVID})
			endif

	        // proximo registro dos dois arquivos
	        TRA->( dbSkip() )
			JBQ->( dbSkip() )
		else
			exit
        endif
	end

    // caso o numero de avaliacoes for diferentes 
	if nAvaCur <> nAvaPool
		aAdd(aCurDif, {cCurAnt, cPerAnt, cHabAnt})
 	endif

 	TRA->( dbGotop() )
next i

if Len(aCurDif) > 0
	for i:= 1 to Len( aCurDif )
		if !ExistJBS(aCurDif[i,1],aCurDif[i,2],aCurDif[i,3])
			ACCompAvaP(aCurDif[i,1],aCurDif[i,2],aCurDif[i,3],aCurDif[i,4])
			aAdd(aRet, {aCurDif[i,1],aCurDif[i,2],aCurDif[i,3]} )
		endif
	next i
endif

TRA->( dbCloseArea() )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCompAvaPบAutor  ณMicrosiga           บ Data ณ  07/14/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCompatibizar                                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACCompAvaP(cCodPool, cCodCur, cPerLet, cHabili )
Local cQuery := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuery seleciona as avalia็๕es do curso Poolณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT * FROM "+RetSqlName("JBQ")+" JBQ "
cQuery += " WHERE JBQ_FILIAL = '"+xFilial("JBQ")+"'
cQuery += "   AND JBQ.D_E_L_E_T_ = ' ' "
cQuery += "   AND JBQ_CODCUR = '"+cCodPool+"' "
cQuery += "   AND JBQ_PERLET = '01'

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRA", .F., .F.)

JBQ->( dbSetOrder(1) ) // posiciona as avaliacoes do curso em questao
JBQ->( dbSeek(xFilial("JBQ")+cCodCur+cPerlet+cHabili) )

// Deleta as acaliacoes do curso vigente e recria semelhante ao curso vigente do tipo pool
while JBQ->( !eof() ) .and. JBQ->(JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI) == xFilial("JBQ")+cCodCur+cPerlet+cHabili
	Reclock("JBQ",.F.)
	JBQ->( dbDelete() )
	JBQ->( msUnlock() )
	JBQ->( dbSkip() )
end

while TRA->( !eof() )
	if JBQ->( !dbSeek(TRA->JBQ_FILIAL+TRA->JBQ_CODCUR+TRA->JBQ_PERLET+TRA->JBQ_HABILI+TRA->JBQ_CODAVA))
		RecLock("JBQ",.T.)
		JBQ->JBQ_FILIAL := xFilial("JBQ")
		JBQ->JBQ_ITEM	:= TRA->JBQ_ITEM
		JBQ->JBQ_CODCUR	:= TRA->JBQ_CODCUR
		JBQ->JBQ_PERLET	:= TRA->JBQ_PERLET
		JBQ->JBQ_DATA	:= TRA->JBQ_DATA
		JBQ->JBQ_DATA2	:= TRA->JBQ_DATA2
		JBQ->JBQ_CODAVA := TRA->JBQ_CADAVA
		JBQ->JBQ_DESC	:= TRA->JBQ_DESC
		JBQ->JBQ_PESO	:= TRA->JBQ_PESO
		JBQ->JBQ_TIPO	:= TRA->JBQ_TIPO
		JBQ->JBQ_CHAMAD := TRA->JBQ_CHAMAD
		JBQ->JBQ_DTAPON := TRA->JBQ_DTAPON
		JBQ->JBQ_EXASUB := TRA->JBQ_EXASUB
		JBQ->JBQ_ATIVID := TRA->JBQ_ATIVID
		JBQ->JBQ_HABILI := TRA->JBQ_HABILI
		JBQ->JBQ_CONSNC := TRA->JBQ_CONSNC
		JBQ->( msUnlock() )
	endif
	TRA->( dbSkip() )
end	
TRA->( dbCloseArea() )

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |ExistJBS  บAutor  ณRodrigo Fazan       บ Data ณ  07/14/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExistJBS(cCodCur, cPerlet, cHabili)
Local cQuery := ""
Local lRet	 := .T.

cQuery := " SELECT COUNT(*) AS TEMAPO FROM "+ RetSqlName("JBS")
cQuery += " WHERE JBS_FILIAL = '"+xFilial("JBS")+"'
cQuery += "   AND JBS.D_E_L_E_T_ = ' ' "
cQuery += "   AND JBS_CODCUR = '"+cCodCur+"' "
cQuery += "   AND JBS_PERLET = '"+cPerLet+"' "
cQuery += "   AND JBS_HABILI = '"+cHabili+"'

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRA", .F., .F.)

if TRA->TemApo > 0
	lRet := .F.
endif

TRA->( msUnlock() )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcTemFalt บAutor  ณRodrigo Fazan       บ Data ณ 02/Set/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao p\ verificar se existe apontamentos de falta para    บฑฑ
ฑฑบ          ณpara permitir o recalculo da media mesmo sem todas as notas บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function AcTemFalt(cNumra, cCodcur, cPerLet, cHabili, cTurma, cCodDis)
local lRet		:= .f.
local cQuery	:= ""

cQuery := " select count(*) QTD from "+RetSqlName("JCG")+ " JCG " 
cQuery += "  where jcg_filial = '"+xFilial("JCG")+"' "
cQuery += "   and jcg.d_e_l_e_t_ = ' ' "
cQuery += "   and jcg_codcur = '"+cCodCur+"' "
cQuery += "   and jcg_perlet = '"+cPerlet+"' "
cQuery += "   and jcg_habili = '"+cHabili+"' "
cQuery += "   and jcg_turma  = '"+cTurma +"' "
cQuery += "   and jcg_discip = '"+cCodDis+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )

lRet := QRY->QTD > 0

QRY->( dbCloseArea() )
dbSelectArea("JA2")

return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |AcPdBolsa บAutora ณFlavia Monzano      บ Data ณ  17/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFunction utilizada para Cancelamento de Bolsas de Estudos deบฑฑ
ฑฑบ          ณAlunos que pagaram o Titulo Financeiro de MAT/MES em Atraso บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA681(Geracao de Titulos Financeiros)                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcPdBolsa(cNumRA, cCodCur, cCodPla)
Local cQuery 	:= ""            	//	Variavel que recebera a Query
Local trbBolsas	:= CriaTrab(,.F.)	//	Arquivo de Trabalho de Bolsa de Estudos
Local trbTitulos:= CriaTrab(,.F.)  //	Arquivo de Trabalho de Bolsa de Titulos
Local aArea 	:= GetArea() 		// 	Area Anterior
Local lRet		:= .F.				// 	Variavel de Retorno
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seleciona todas as Bolsas relacionadas ao Aluno e Curso que estao Vigentes e que   ณ	
//ณ que poderao Perder a Bolsa caso atrasem o pagamento do Titulo.              	   ณ	
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
cQuery := "select JC5_ITEM from " 
cQuery += RetSqlName("JC5") + " JC5 "
cQuery += " where JC5_FILIAL = '" + xFilial("JC5")+ "' "
cQuery += "   and JC5_NUMRA  = '" + cNumra  + "' "
cQuery += "   and JC5_CURSO  = '" + cCodCur  + "' "
cQuery += "   and '" + DtoS(dDatabase) + "' between JC5_DTVAL1 and JC5_DTVAL2 "
cQuery += "   and JC5_PERDE  = '1' "
cQuery += "   AND JC5.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), trbBolsas, .F., .T. )     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Caso existam Bolsas de Estudos, pesquisar o arquivo SE1 para buscar Titulos Finan- ณ	
//ณ ceiros pagos em atraso para que as Bolsas selecionadas sejam canceladas.    	   ณ	
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
If (trbBolsas)->( !EOF() )	
	cQuery := "select E1_VENCTO, E1_BAIXA from " 
	cQuery += RetSqlName("SE1") + " SE1 "
	cQuery += " where E1_FILIAL = '" + xFilial("SE1")+ "' "
	cQuery += "   and E1_NUMRA  = '" + cNumra  + "' "
	cQuery += "   and E1_PREFIXO  in ('MAT','MES') "
	cQuery += "   and D_E_L_E_T_ = ' '"
	cQuery += "   order by E1_BAIXA desc"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), trbTitulos, .F., .T. )  	
	If (trbTitulos)->( !EOF() )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se Data de Pagamento for MAIOR que a Data de Vencimento cancelar a Bolsa de Estudosณ	
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
		If (trbTitulos)->E1_BAIXA > (trbTitulos)->E1_VENCTO	
			While (trbBolsas)->( !EOF() )
				JC5->(dbSetOrder(3))
				If JC5->(dbSeek(xFilial("JC5") + cNumRA + (trbBolsas)->JC5_ITEM))
					RecLock( "JC5", .F. )
					JC5->JC5_DTVAL2 := StoD((trbTitulos)->E1_BAIXA)
					JC5->( MsUnLock() )                               
					lRet := .T.
				EndIf 
				(trbBolsas)->( dbSkip() )
			End		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Altera a Data de Vencimento de acordo com a Data de Vencimento gravado na SE1. 	   ณ	
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			JIF->( dbSetOrder(1) )     
			if JIF->( dbSeek( xFilial("JIF") + cCodPla ) )
				While JIF->( !EOF() ) .and. JIF->(JIF_FILIAL+JIF_CODPLA) == xFilial("JIF")+ cCodPla
					If Empty(JIF->JIF_NUMTIT)
						RecLock( "JIF", .F. )		
						JIF->JIF_VBOLSA	:= 0
						JIF->( msUnlock() )
					Endif
					JIF->( dbSkip() )
				End  
			Endif
		Endif
	Endif
Endif 
(trbBolsas)->( DbCloseArea() )    
If Select("TRB") > 0
	(trbTitulos)->( DbCloseArea() )    
Endif
RestArea(aArea)

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACCalcDescบAutor  ณTiago Bandeira      บ Data ณ 08/08/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCalcula o desconto que sera dado a uma parcela do plano de  บฑฑ
ฑฑบ          ณpagamento.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nValor  = Valor Integral. O desconto sera dado sobre este  บฑฑ
ฑฑบ          ณ           valor.                                           บฑฑ
ฑฑบ          ณ cCodCur = Codigo do curso que se deseja descontar.         บฑฑ 
ฑฑบ          ณ cCodDis = Codigo da disciplina que se deseja descontar.    บฑฑ
ฑฑบ          ณ cVencto = Data do vencimento da parcela.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAXFUNA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACCalcDesc(nValor, cCodCur,cPerLet, cHabili, cCodDis, dVencto)

Local nCargaCurso	:= 0
Local nCargaDisci	:= 0
Local nTaxaDesc		:= 0
Local nRet			:= 0


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem a carga horแria do cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JAR")
JAR->( dbSetOrder(1) )
JAR->( dbSeek(xFilial("JAR")+cCodCur) )
nCargaCurso := JAR->JAR_CARGA

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem a carga horแria da disciplinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JAS")
JAS->( dbSetOrder(5) )
JAS->( dbSeek(xFilial("JAS")+cCodDis+cCodCur+cPerLet+cHabili) )
nCargaDisci := JAS->JAS_CARGA

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem a taxa de desconto que sera dado       ณ
//ณ(quanto esta disciplina representa do curso?)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty( nCargaCurso ) .Or. !Empty( nCargaDisci ) 
	nTaxaDesc := nCargaDisci / nCargaCurso
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz o desconto comulativo (referente ao mes da dispensa + desconto doณ
//ณmes anterior caso este ainda nao tenha sido efetuado).               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ((AllTrim(Str(Year(dVencto)))+AllTrim(StrZero(Month(dVencto),2))) == (AllTrim(Str(Year(dDataBase)))+AllTrim(StrZero(Month(dDataBase),2))))
	nDescComu := nValor * nTaxaDesc         
Else
	If ((nValor * nTaxaDesc) + nDescComu) > nValor 	// caso o valor de desconto + valor comulativo seja maior que a propria parcela
		nRet := nValor                              // deixa o valor do desconto com no maximo o valor da propria parcela
	    nDescComu -= nValor - (nValor * nTaxaDesc) 	// Retira do valor comulativo o valor que ja foi inserido na parcela
	Else
		nRet := (nValor * nTaxaDesc) + nDescComu	// Calcula a taxa de desconto do aluno
		nDescComu := 0                              // Zera o saldo do desconto comulativo para o proximo
	EndIf
		
EndIf

Return (nRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACQtdDisciบAutor  ณTiago Bandeira      บ Data ณ 18/08/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCalcula a quantidade de disciplinas em que o aluno esta     บฑฑ
ฑฑบ          ณalocado e que tenham a situacao igual a situacao passada    บฑฑ
ฑฑบ          ณno parametro cSitDis.						                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCodcur = Codigo do curso que se deseja consultar.         บฑฑ
ฑฑบ          ณ cPerLet = Periodo Letivo que se deseja consultar.          บฑฑ
ฑฑบ          ณ cSitDis = Sera calcula apenas as disciplinas que tenham    บฑฑ
ฑฑบ          ณ           a situacao igual a esse parametro. Exemplos:     บฑฑ
ฑฑบ          ณ           001 = CURSANDO                                   บฑฑ
ฑฑบ          ณ           003 = DISPENSADO                                 บฑฑ
ฑฑบ          ณ           004 = TRANCADO                                   บฑฑ
ฑฑบ          ณ           009 = CANCELADO                                  บฑฑ
ฑฑบ          ณ           010 = MATRICULADO                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAXFUNA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACQtdDisci(cCodCur, cPerLet, cSitDis)
Local aArea			:= GetArea()
Local aDisc			:= {}

JC7->( dbSetOrder(1) ) 

TRB->(dbGoTop())
While TRB->(!Eof())
	If aScan( aDisc, TRB->TRB_DISCIP ) == 0 .And. TRB->TRB_SITDIS == cSitDis
		aAdd(aDisc, TRB->TRB_DISCIP)
	EndIf
	TRB->(dbSkip())
EndDo

RestArea( aArea )

Return aDisc


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACTxBolsa บAutor  ณTiago Bandeira      บ Data ณ 22/08/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCalcula o valor da taxa da bolsa de estudo.                 บฑฑ
ฑฑบ          ณEste valor lenva em consieracao os dois tipos de bolsas de  บฑฑ 
ฑฑบ          ณestudo: Vale Desconto e normais (que sao definidos pelo     บฑฑ
ฑฑบ          ณcampo JC4_VALEDC 1 - SIM e 2 - NAO). Quando este campo      บฑฑ
ฑฑบ          ณestiver configurado como 1 - SIM, esta taxa de desconto     บฑฑ
ฑฑบ          ณsera aplicada sobre o valor integral do titulo financeiro.  บฑฑ
ฑฑบ          ณE quando estiver como 2 - NAO, esta bolsa sera aplicada     บฑฑ
ฑฑบ          ณsobre o valor do titulo ja descontado pelos valores acima.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nValorIntegral = Valor integral da mensalidade do curso.   บฑฑ
ฑฑบ          ณ cNumRA = RA do aluno que esta sendo calculada a bolsa.     บฑฑ
ฑฑบ          ณ cCodcur = Codigo do curso.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAXFUNA / ACAA830 / ACAA725                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACTxBolsa(nValorIntegral, cNumRA, cCodCur, cDescServ, cParcel, dDtVenc, lNomeAlu, cNomeResp, lImpMsg)
Local nRet			:= 0
Local nTxBolsaDes	:= 0     			// taxa da bolsa vale desconto
Local nTxBolsaNor	:= 0				// taxa da bosa de estudo normal
Local aArea			:= GetArea()
Local cAlias		:= GetNextAlias()
Local cQuery		:= ""
Local lValidade		:= .F.
Local dData1
Local dData2
Local cMsg      	:= ""
Local cNomeAlu      := ""

Private aBolsa      := {}

Default cParcel     := ""
Default lNomeAlu    := .F. //Indica se imprime o nome do aluno na mensagem. Isso eh necessario na rotina de transferencia de turma ou plano de pagto. em lote, onde mais de um aluno pode ser tratado ao mesmo tempo
Default cNomeResp   := ""  //Nome do responsavel a ser impresso na mensagem. Isso eh necessario na rotina de transferencia de turma ou plano de pagto. em lote, onde mais de um aluno pode ser tratado ao mesmo tempo
Default lImpMsg  	:= .T. //Indica se imprime a mensagem perguntando sobre a associacao da bolsa ao servico.

if !dDtVenc == NIL
	lValidade := .T.
elseif Upper(ReadVar()) == "M->JIF_VENCTO"
	dDtVenc   := &(ReadVar())
	lValidade := .T.
endif

if lNomeAlu //Imprime o nome do aluno na mensagem de alerta
	cNomeAlu := AllTrim(Posicione("JA2",1,xFilial("JA2")+cNumRA, "JA2_NOME"))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem todas as bolsas de estudo que sao vale descontoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JC5_NUMRA, JC5_TIPBOL, JC5_CURSO, JC5_BOLSA, JC5_PERBOL, JC5_VLRBOL, JC5_DTVAL1, JC5_DTVAL2, JC4_VALEDC, JC5_TIPBOL, JC5_MATR, JC5_ITEM "
cQuery += " FROM "+RetSQLName("JC5")+" JC5, "
cQuery += RetSQLName("JC4")+" JC4"
cQuery += " WHERE JC5_NUMRA = '"+cNumRA+"'"
cQuery += " AND JC5_CURSO = '"+cCodCur+"'"
If GetNewPar( "MV_ACLOTE", 2 ) == 1
	cQuery += " AND JC5_STALOT = '2'"		// lote liberado
EndIf
cQuery += " AND JC5_CONCEC <> '2'"			// concessao OK
cQuery += " AND JC5_TIPBOL = JC4_COD"
cQuery += " AND JC4_VALEDC = '1'"			// bolsa vale desconto
If lValidade
	cQuery+= " AND (('"+DtoS(dDtVenc) + "' BETWEEN JC5_DTVAL1 AND JC5_DTVAL2) OR (JC5_DTVAL1 = '"+;
		Space(TamSx3("JC5_DTVAL1")[1])+"' AND JC5_DTVAL2 = '"+Space(TamSx3("JC5_DTVAL2")[1])+"'))"
Endif
cQuery += " AND JC5.JC5_FILIAL = JC4.JC4_FILIAL AND JC5.JC5_FILIAL='"+xFilial("JC5")+"'"
cQuery += " AND JC5.D_E_L_E_T_ = ' '"
cQuery += " AND JC4.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem o valor da taxa das bolsas vale descontoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While (cAlias)->(!Eof())
	if lNomeAlu
	
		cMsg := STR0142+": "+AllTrim(cNumRA) +" - "+ cNomeAlu +Chr(10)+Chr(10) //"Aluno"
		if !empty(cNomeResp)
			cMsg += STR0155+": "+AllTrim(cNomeResp) +Chr(10)+Chr(10) //"Responsแvel"
		endif
		cMsg += STR0293 + cDescServ + STR0290 +  (cAlias)->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+(cAlias)->JC5_TIPBOL, "JC4_DESC")) + " ?" + Chr(13) + Chr(10)
	else
		cMsg := STR0293 + cDescServ + STR0290 +  (cAlias)->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+(cAlias)->JC5_TIPBOL, "JC4_DESC")) + " ?" + Chr(13) + Chr(10)
	endif
	
	If !lImpMsg .or. ( lImpMsg .and. MsgYesNo(cMsg) )   // "Deseja associar o servi็o de " / " a Bolsa de Estudos " / " ?
		If Empty((cAlias)->JC5_PERBOL) 	// se a bolsa for por valor
			nTxBolsaDes += (cAlias)->JC5_VLRBOL	/ nValorIntegral
		Else 							// se a bolsa for por percentual
			nTxBolsaDes += IIf(FunName()!="ACAA240",(cAlias)->JC5_PERBOL / 100, aColsF2[Val((cAlias)->JC5_ITEM)][8] / 100)
			//nTxBolsaDes += (cAlias)->JC5_PERBOL / 100	
		EndIf
		aAdd(aBolsa,{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,IIf(FunName()!="ACAA240",JC5_PERBOL,aColsF2[Val((cAlias)->JC5_ITEM)][8]),;
					 JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR})
	  	//aAdd(aBolsa,{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,JC5_PERBOL,JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR})
	Endif
	(cAlias)->(dbSkip())
EndDo

(cAlias)->( dbCloseArea() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDepois de um dbCloseArea ative outra area qualquerณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JC7")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a soma das bolsas vale desconto for maior que 100%ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nTxBolsaDes > 1
	nTxBolsaDes = 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem todas as bolsas de estudo normaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JC5_NUMRA, JC5_TIPBOL, JC5_CURSO, JC5_BOLSA, JC5_PERBOL, JC5_VLRBOL, JC5_DTVAL1, JC5_DTVAL2, JC4_VALEDC, JC5_TIPBOL, JC5_MATR, JC5_ITEM "
cQuery += " FROM "+RetSQLName("JC5")+" JC5, "
cQuery += RetSQLName("JC4")+" JC4"
cQuery += " WHERE JC5_FILIAL = '"+xFilial("JC5")+"'"
cQuery += " AND JC4_FILIAL = '"+xFilial("JC4")+"'"
cQuery += " AND JC5_NUMRA = '"+cNumRA+"'"
cQuery += " AND JC5_CURSO = '"+cCodCur+"'"
If GetNewPar( "MV_ACLOTE", 2 ) == 1
	cQuery += " AND JC5_STALOT = '2'"		// lote liberado
EndIf
cQuery += " AND JC5_CONCEC <> '2'"			// concessao OK 
cQuery += " AND JC5_TIPBOL = JC4_COD"
cQuery += " AND JC4_VALEDC <> '1'"			// bolsa normal
If lValidade
	cQuery+= " AND (('"+DtoS(dDtVenc) + "' BETWEEN JC5_DTVAL1 AND JC5_DTVAL2) OR (JC5_DTVAL1 = '"+;
		Space(TamSx3("JC5_DTVAL1")[1])+"' AND JC5_DTVAL2 = '"+Space(TamSx3("JC5_DTVAL2")[1])+"'))"
Endif
cQuery += " AND JC5.D_E_L_E_T_ = ' '"
cQuery += " AND JC4.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem o valor da taxa das bolsas normaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While (cAlias)->(!Eof())
	if lNomeAlu
		cMsg := STR0142+": "+AllTrim(cNumRA) +" - "+ cNomeAlu +Chr(10)+Chr(10) //"Aluno"
		if !empty(cNomeResp)
			cMsg += STR0155+": "+AllTrim(cNomeResp) +Chr(10)+Chr(10) //"Responsแvel"
		endif
		cMsg += STR0293 + cDescServ + STR0290 +  (cAlias)->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+(cAlias)->JC5_TIPBOL, "JC4_DESC")) + " ?" + Chr(13) + Chr(10)
	else
		cMsg := STR0293 + cDescServ + STR0290 +  (cAlias)->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+(cAlias)->JC5_TIPBOL, "JC4_DESC")) + " ?" + Chr(13) + Chr(10)
	endif

	If !lImpMsg .or. ( lImpMsg .and. MsgYesNo(cMsg) )    // "Deseja associar o servi็o de " / " a Bolsa de Estudos " / " ?
		If Empty((cAlias)->JC5_PERBOL) 	// se a bolsa for por valor
			nTxBolsaNor += (cAlias)->JC5_VLRBOL	/ nValorIntegral
		Else 							// se a bolsa for por percentual
			nTxBolsaNor += IIf(FunName()!="ACAA240",(cAlias)->JC5_PERBOL / 100, aColsF2[Val((cAlias)->JC5_ITEM)][8] / 100)
			//nTxBolsaNor += (cAlias)->JC5_PERBOL / 100	
		EndIf
		aAdd(aBolsa,{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,IIf(FunName()!="ACAA240",JC5_PERBOL,aColsF2[Val((cAlias)->JC5_ITEM)][8]),;
					 JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR})
	  	//aAdd(aBolsa,{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,JC5_PERBOL,JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR})
    Endif
	(cAlias)->(dbSkip())
EndDo

(cAlias)->( dbCloseArea() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDepois de um dbCloseArea ative outra area qualquerณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JC7")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a soma das bolsas normais for maior que 100%ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nTxBolsaNor > 1
	nTxBolsaNor = 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcula o valor da taxa da bolsa de estudo total (vale desconto e normal)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nTxBolsaNor == 1 .Or. nTxBolsaDes == 1 // Se qualquer uma das taxas for 100%
	nRet := 1
ElseIf nTxBolsaNor == 0 .And. nTxBolsaDes > 0 // Se existir apenas o Vale Desconto
	nRet := nTxBolsaDes
ElseIf nTxBolsaNor > 0 .And. nTxBolsaDes == 0 // Se existir apenas a bolsa normal
	nRet := nTxBolsaNor
Else
	nRet := 1 - ((1 - nTxBolsaNor) * (1 - nTxBolsaDes))
EndIf

RestArea( aArea )

Return({nRet,aBolsa})


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACItemPlPagบAutor  ณTiago Bandeira     บ Data ณ 26/Dez/2005 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica qual se existe itens para o plano de pagamento.    บฑฑ
ฑฑบ          ณCaso exista, a funcao ira retornar o proximo item que       บฑฑ 
ฑฑบ          ณpodera ser utilizado (maior item + 1).                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACItemPlPag(cPlano, nFolder)
Local cRet		:= ""
Local nMaior	:= 0
Local i			:= 0
Local j			:= 0
Local cQuery	:= ""
Local cArqJIG	:= CriaTrab(,.F.)		// Nome de arquivo de trabalho para a query

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz a busca no Vetor de Itens ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For i := 1 To Len(aItens)
	For j := 1 To Len(aItens[i])
		If ValType(aItens[i, j, 2]) <> "N" .And. !Empty(aItens[i, j, 2])
			If (i == nFolder) .And. Val(aItens[i, j, 2]) <> 0  // verifica se ja foi atribuido um valor de item para o folder				
				cRet := AllTrim(aItens[i, j, 2])
				Return cRet
			ElseIf Val(aItens[i, j, 2]) > nMaior
				nMaior := Val(aItens[i, j, 2])
			EndIf
		EndIf
	Next j
Next nInd


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz a busca na tabela de planos de pagamentos X servicos (JIG)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT MAX(JIG_ITEM) ITEM "
cQuery += " FROM " + RetSQLName("JIG") + " JIG "
cQuery += " WHERE JIG_FILIAL = '"+xFilial("JIG")+"' AND JIG.D_E_L_E_T_ = ' ' "
cQuery += "AND JIG_CODPLA = '"+cPlano+"' "

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqJIG, .F., .F. )

If (cArqJIG)->(!Eof()) .And. !Empty((cArqJIG)->ITEM) .And. Val((cArqJIG)->ITEM) > nMaior
	nMaior := Val((cArqJIG)->ITEM) // recebe o maior item para o plano de pagamento pesquisado
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSoma 1 ao maior item encontrado ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cRet := AllTrim(Str(nMaior + 1))

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcVerComp บAutor  ณAlberto Deviciente บ Data ณ 07/Fev/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o cod. do Componente a partir do codigo do curso   บฑฑ
ฑฑบ          ณem que o aluno estaH matriculado normalmente.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Numero do RA                                       บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso Vig.                               บฑฑ
ฑฑบ          ณ ExpC3 - Periodo Letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 - Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 - Disciplina                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - ExpC1 - Componente                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcVerComp( cNumRa, cCodCur, cPerLet, cHabili, cDiscip )
Local cRet 		:= ""
Local cQuery 	:= ""
Local aArea	 	:= GetArea()

cQuery := " SELECT DISTINCT JAS_COMP
cQuery += "   FROM " + RetSQLName("JC7") + " JC7, "
cQuery += "        " + RetSQLName("JAS") + " JAS, "
cQuery += "        " + RetSQLName("JI6") + " JI6  "
cQuery += "  WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
cQuery += "    AND JC7_FILIAL = JAS_FILIAL "
cQuery += "    AND JC7_FILIAL = JI6_FILIAL "
cQuery += "    AND JC7_NUMRA  = '"+cNumRa+"'"
cQuery += "    AND JC7_CODCUR = '"+cCodCur+"'"
cQuery += "    AND JC7_CODCUR = JAS_CODCUR "
cQuery += "    AND JAS_CODCUR = JI6_CODCUR "
cQuery += "    AND JC7_DISCIP = '"+cDiscip+"'"
cQuery += "    AND JC7_DISCIP = JAS_CODDIS "
cQuery += "    AND JC7_PERLET = JAS_PERLET "
cQuery += "    AND JC7_HABILI = JAS_HABILI "
if !Empty(cPerLet)
	cQuery += "    AND JC7_PERLET = '"+cPerLet+"' "
	cQuery += "    AND JC7_HABILI = '"+cHabili+"' "
endif
cQuery += "    AND JC7.D_E_L_E_T_ = ' ' "
cQuery += "    AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "    AND JI6.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JASCOMP", .F., .F. )

if JASCOMP->( !Eof() )
	cRet := JASCOMP->JAS_COMP
endif

JASCOMP->( dbCloseArea() )

RestArea( aArea )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcBuscCur บAutor  ณAlberto Deviciente บ Data ณ 07/Fev/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Cur. Vig., Per. Let, e Habilitacao em que o      บฑฑ
ฑฑบ          ณ aluno estah cursando o componente.                         บฑฑ
ฑฑบ          ณ Isso porque o aluno pode estar cursando as disciplinas do  บฑฑ
ฑฑบ          ณ componente como DP em outro curso, mas na tabela JI6 o     บฑฑ
ฑฑบ          ณ componente continua com o mesmo cod. do JC7_CODCUR e nao   บฑฑ
ฑฑบ          ณ do JC7_OUTCUR.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Componente                                         บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - ExpA1[1] - Codigo do Cur. Vig.                     บฑฑ
ฑฑบ          ณ         ExpA1[2] - Periodo Letivo                          บฑฑ
ฑฑบ          ณ         ExpA1[3] - Habilitacao                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcBuscCur( cComp, cCodCur )
Local aRet 		:= {}
Local aAreaJI3	:= JI3->( GetArea() )

dbSelectArea("JI3")
JI3->( dbSetOrder( 2 ) ) //JI3_FILIAL+JI3_CODCUR+JI3_COMP

JI3->( dbSeek( xFilial("JI3")+cCodCur+cComp ) )

aAdd(aRet, JI3->JI3_CODCUR )
aAdd(aRet, JI3->JI3_PERLET )
aAdd(aRet, JI3->JI3_HABILI )

JI3->( RestArea(aAreaJI3) )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcSitComp บAutor  ณAlberto Deviciente บ Data ณ 16/Fev/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza a situacao dos Componentes do aluno para o        บฑฑ
ฑฑบ          ณ proximo periodo letivo.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - RA do ALuno                                        บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑบ          ณ ExpC3 - Periodo Letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 - Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 - Turma                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE - Promocao do Aluno - Componentes Curriculares      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcSitComp( cRa, cCodCur, cPerLet, cHabili, cTurma )
Local aArea 	:= GetArea()
Local aAreaJBE 	:= JBE->( GetArea() )
Local lOk 		:= .F.

dbSelectArea("JBE")
JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA

if ( JBE->( dbSeek( xFilial("JBE")+"1"+cRa+cCodCur+cPerLet+cHabili ) ) .and. JBE->JBE_SITUAC == "2" ) .or.; //Se encontrar o aluno Ativo e Matriculado
     ( JBE->( dbSeek( xFilial("JBE")+"2"+cRa+cCodCur+cPerLet+cHabili ) ) .and. JBE->JBE_SITUAC == "1" )  //ou Se encontrar o aluno Nao ativo e Pre-Matriculado
	lOk := .T.
else
	lOk := .F.
endif

if lOk //Se encontrou o aluno no periodo

	dbSelectArea("JI3")
	dbSelectArea("JI6")

	JI3->( dbSetOrder(1) ) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
	JI6->( dbSetOrder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
	
	//Procura os componentes do proximo periodo letivo que estao com Status (A Cursar) e atualiza para Status ("Cursando")
	if JI3->( dbSeek( xFilial("JI3")+cCodCur+cPerLet+cHabili ) )
		while JI3->( !EoF() .and. JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI == xFilial("JI3")+cCodCur+cPerLet+cHabili )
			if JI6->( dbSeek( xFilial("JI6")+cRa+cCodCur+JI3->JI3_COMP ) ) 
				If JI6->JI6_SITUAC $ "A" //A Cursar
					RecLock("JI6", .F.)
					JI6->JI6_SITUAC := AcSituaCmp( cRa, cCodCur, cPerLet, cHabili, cTurma, JI6->JI6_COMP )
				
					JI6->( MsUnlock() )
				ElseIf	JI6->JI6_SITUAC $ "789"
					ACA060AtSit(JI6->JI6_COMP,JI6->JI6_SITUAC,cRa, cCodCur, cPerLet, cHabili, cTurma)
				EndIf	
			endif
			JI3->( dbSkip() )
		end
	endif

endif

RestArea( aArea )
JBE->( RestArea( aAreaJBE ) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcSituaCmpบAutor  ณAlberto Deviciente บ Data ณ 07/Fev/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a Situacao do Componente de acordo com a Situacao  บฑฑ
ฑฑบ          ณ das disciplinas pertencentes ao Componente.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - RA do ALuno                                        บฑฑ
ฑฑบ          ณ ExpC2 - Codigo do Curso                                    บฑฑ
ฑฑบ          ณ ExpC3 - Periodo Letivo                                     บฑฑ
ฑฑบ          ณ ExpC4 - Habilitacao                                        บฑฑ
ฑฑบ          ณ ExpC5 - Turma                                              บฑฑ
ฑฑบ          ณ ExpC6 - Componente                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Componentes Curriculares              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcSituaCmp( cRa, cCodCur, cPerLet, cHabili, cTurma, cComp )
Local aArea 		:= GetArea()
Local cRet 			:= ""
Local cQuery 		:= ""
Local lDispensado 	:= .F.

cQuery := " SELECT DISTINCT JC7_DISCIP, JC7_SITUAC
cQuery += "   FROM " + RetSQLName("JC7")+ " JC7, "
cQuery += "        " + RetSQLName("JAS")+ " JAS  "
cQuery += "  WHERE JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "    AND JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "    AND JAS_CODCUR = '"+cCodCur+"' "
cQuery += "    AND JAS_PERLET = '"+cPerLet+"' "
cQuery += "    AND JAS_HABILI = '"+cHabili+"' "
cQuery += "    AND JAS_COMP   = '"+cComp+"' "
cQuery += "    AND JC7_NUMRA  = '"+cRa+"' "
cQuery += "    AND JAS_CODCUR = JC7_CODCUR "
cQuery += "    AND JAS_PERLET = JC7_PERLET "
cQuery += "    AND JAS_HABILI = JC7_HABILI "
cQuery += "    AND JC7_TURMA  = '"+cTurma+"' "
cQuery += "    AND JC7_DISCIP = JAS_CODDIS "
cQuery += "    AND JC7_SITUAC IN ( '1', '8', 'A' ) " //1=Cursando; 8=Dispensado; A=A Cursar
cQuery += "    AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "    AND JC7.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JC7DIS", .F., .F. )
If JC7DIS->( EoF() )                        
	cRet := "A"                     
else
	while JC7DIS->( !EoF() )
		//Se encontrar pelo menos uma disciplina com Status "Cursando", atualiza o Componente do aluno como "Cursando"
		if JC7DIS->JC7_SITUAC == "1" //1=Cursando
			cRet := "1" //1=Cursando
			exit
		elseif JC7DIS->JC7_SITUAC == "8" //8=Dispensado
			lDispensado := .T.
		elseif JC7DIS->JC7_SITUAC == "A" //A=A Cursar
			cRet := "A" //A=A Cursar
		endif
		JC7DIS->( dbSkip() )
	end
EndIf
JC7DIS->( dbCloseArea() )

//Se o aluno estiver dispensado das disciplinas relacionadas ao Componnete, atualiza o Componente do aluno como "Dispensado"
if lDispensado .and. Empty(cRet)
	cRet := "8" //8=Dispensado
endif

if Empty(cRet)
	cRet := "1" //1=Cursando
endif

RestArea( aArea )

Return cRet                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACADTBOLSAณ Autoraณ Luciano Aparecido     ณ Data ณ 03/08/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Esta rotina permite a verificacao do campo Data do vencto  ณฑฑ
ฑฑณ          ณ para gera็ใo do titulo na forma de Pagamento para que validณฑฑ
ฑฑณ          ณ o valor da Bolsa.                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ExpL1 := ACADTBOLSA( Void )                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpL1 := Retorno da funcao (.T. ou .F.)                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAXFUNA                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACADTBOLSA(cCampo)

Local lRet		:= .T.
Local dData
Local lTaxa     := .F.
Local aBolsa    :={}
Local cNumRA	:= M->JA2_NUMRA
Local cCodCur	:= cCurso
Local aReturn   :={}
Local nJ  
Local i 		:= JF6->(IndexOrd())
Local cCodFor	:=   &( "cCodFor"+Alltrim(Str(nFolder))	)

//Local cCodFor	:= &( "cCodFor"+Alltrim(Str()))
Local nValor	:= Val( StrTran( StrTran( Left( Subs( cCodFor, At("$", cCodFor)+2 ), At(")",Subs( cCodFor, At("$", cCodFor)+2 ))- 1 ), ".", "" ), ",", ".") )
Local cDescServ := Alltrim(substr(cCodFor,AT(")",cCodFor)+4))

//Local nValor    := Posicione("JIF",2, xFilial("JIF"), cCodCur, "JIF_VALOR") // Buscar o valor integral da mensalidade do curso
//Local cDescServ := "" // buscar
Local nTxTotBolsa :=0
Local nTxBolsa :=0  
Local nTaxaBolsa   
Local nValorCalc := 0
Local nTipo	:= 0
Local nVlrTmpBolsa  := 0
Local lServMENSAL   := .F.
Local cParcela      := GDFieldGet("JIF_PARCEL")

Default nTaxaBolsa:=0
Default cCampo := ""

if cCampo == "JIF_VENCTO"
	dData := &(ReadVar())
	nValorCalc := GDFieldGet("JIF_VALOR")
elseif cCampo == "JIF_VALOR"
	dData := GDFieldGet("JIF_VENCTO")
	nValorCalc := &(ReadVar())
endif

JF6->( dbSetOrder(1) ) //JF6_FILIAL+JF6_CODFOR
JF6->( dbSeek( xFilial("JF6")+Alltrim(substr(cCodFor,1,6)) ) )

aReturn      := ACTxBolsa(nValor, cNumRA, cCodCur, cDescServ, cParcela, dData)

nTxTotBolsa	:= aReturn[1]
aBolsa      := aReturn[2]

lServMENSAL := JF6->JF6_CODSER == "001" //Verifica se eh servico de mensalidade "001"    

//           1          2         3          4          5          6           7         8       9
//aBolsa{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,JC5_PERBOL,JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR}
For nJ:=1 To Len(aBolsa)
	//Verifica se Aplica bolsa para a parcela
	if Val(cParcela) > 1 .or. !lServMENSAL .or. (lServMENSAL .and. JF6->JF6_COBMAT == "1" .and. Val(cParcela) == 1 .and. aBolsa[nJ][9] == "1") .or.;  //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
		(lServMENSAL .and. JF6->JF6_COBMAT == "2" .and. Val(cParcela) == 1) // eh mensal e nao cobra matricula
		//Se estiver dentro da vigencia
    	IF (dData >= stod(aBolsa[nJ][6])) .and. (dData <= stod(aBolsa[nJ][7]))
    	   	if ! Empty(aBolsa[nJ][4])
	    		nTxBolsa := aBolsa[nJ][4]/100
	    	Else
	    	    nTxBolsa := aBolsa[nJ][5]
	    	Endif
	    	lTaxa:=.T. 
	    	
			if ! Empty(aBolsa[nJ][4]) .and. nVlrTmpBolsa == 0
				nVlrTmpBolsa := nValorCalc * nTxBolsa
			elseif ! Empty(aBolsa[nJ][4])
				nVlrTmpBolsa += (nValorCalc-nVlrTmpBolsa) * nTxBolsa
			elseif nVlrTmpBolsa == 0
				nVlrTmpBolsa := nTxBolsa
			else  	
				nVlrTmpBolsa += nTxBolsa
			endif
	    Endif
	endif
Next nJ

IF lTaxa
	nTaxaBolsa :=nTxBolsa // valida nova taxa
Endif

If nTipo == _TIPODISPEN	//verificar este calculo				
	GDFieldPut("JIF_VBOLSA", (nValor * (nValorCalc - ACCalcDesc(nValorCalc, cCodCur, cPerLet, cHabili, cCodDis, dData)) * nTaxaBolsa))
Else					
	//GDFieldPut("JIF_VBOLSA", (nValorCalc * nTaxaBolsa))
	GDFieldPut("JIF_VBOLSA", (nVlrTmpBolsa))
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGEParSQL  บAutor  ณOtacilio A. Junior  บ Data ณ 29/08/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Transforma filtro de usuแrios dos relat๓rios em comandos   บฑฑ
ฑฑบ          ณ SQL.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gen้rico                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GEParSQL(cFilADV)
 
cFilADV := StrTran(cFilADV,".AND."," AND ")
cFilADV := StrTran(cFilADV,".OR."," OR ")
cFilADV := StrTran(cFilADV,"=="," = ")
cFilADV := StrTran(cFilADV,'"',"'")
cFilADV := StrTran(cFilADV,'$'," IN ")
cFilADV := StrTran(cFilADV,"ALLTRIM","  ")
 
Return(cFilADV)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AcRecBloq บAutor  ณAlberto Deviciente บ Data ณ 10/Ago/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o controle de Bloqueio/Desbloqueio de um determinadoบฑฑ
ฑฑบ          ณ registro.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Filial                                             บฑฑ
ฑฑบ          ณ ExpC2 - Rotina de origem onde o regitro foi bloqueado      บฑฑ
ฑฑบ          ณ ExpC3 - Tabela que possui o registro a ser bloqueado       บฑฑ
ฑฑบ          ณ ExpN4 - Recno a ser bloqueado                              บฑฑ
ฑฑบ          ณ ExpC5 - 1=Bloqueia;2=Desbloqueia                           บฑฑ
ฑฑบ          ณ ExpN6 - Tempo em minutos (ver comentario logo abaixo)      บฑฑ
ฑฑบ          ณ ExpL7 - (.T.)=Exibe mensagem; (.F.)=Nao exibe a mensagem   บฑฑ
ฑฑบ          ณ ExpA8 - Rotinas a serem consideradas para verificar se o   บฑฑ
ฑฑบ          ณ       registro ja foi bloqueado. Ex.: {"ACAA210","ACAA655"}บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ EXPL1 - (.T.)=Registro ja bloqueado por outra rotina;      บฑฑ
ฑฑบ          ณ         (.F.)=Ainda nao se encontra bloqueado              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcRecBloq( cFil, cRotina, cTabela, nRecTab, cBloq, nTime, lMsg, aRotinas )
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nNextRec 	:= ""
Local cHrAtual 	:= Time()
Local nMinutos  := 0
Local cHora     := ""
Local cHoraS    := ""
Local cMinutos  := ""
Local cRotinIN  := ""
Local nInd 	 	:= 0
Local lOracle	:= "ORACLE"$Upper(TCGetDB())

For nInd:=1 to len(aRotinas)
	if nInd == 1
		cRotinIN += "'"+aRotinas[nInd]+"'"
	else
		cRotinIN += ", '"+aRotinas[nInd]+"'"
	endif
next nInd

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณnTime = Tempo em minutos a ser considerado para verificar a existencia de registros que nao foram desbloqueados  ณ
//ณdevido alguma "queda" do server ou erro na rotina que chamou essa funcao                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Default nTime   := 60
Default lMsg    := .F.

nMinutos  := (((Val(Subs(cHrAtual,1,2))*60)+Val(Subs(cHrAtual,4,2)))-nTime)

cHora 	 := AllTrim(Str(nMinutos/60))
cHora 	 := SubStr(cHora,1,if(At(".",cHora)>0,(At(".",cHora)-1),len(cHora)))
cMinutos := AllTrim(Str(((nMinutos/60)-Val(cHora))*60))
cHora 	 := StrZero(Val(cHora),2)
cMinutos := StrZero(Val(cMinutos),2)

cHoras 	 := cHora+":"+cMinutos

dbSelectArea("JJJ")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ ***** SOBRE ESTA FUNCAO:                                                                               ณ
//ณO Controle eh feito utilizando-se a tabela JJJ.                                                         ณ
//ณEh passado como parametro a filial, a rotina de origem, a tabela e o recno a ser Bloqueado/Desbloqueado.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if cBloq == "1" //Bloqueia

	//Antes de verificar se o registro foi bloqueado, verifica se o registro nao foi desbloqueado em alguma rotina anterior onde foi efetuado o
	//bloqueio caso tenha ocorrido alguma "queda" do server ou erro na rotina e, por isso nao conseguiu efetuar o desbloqueio do mesmo.
	//Sera levado em consideracao a data e hora que o registro foi bloqueado
	cQuery := "UPDATE "+RetSQLName("JJJ")+" SET D_E_L_E_T_ = '*' "
	cQuery += " WHERE R_E_C_N_O_ IN ( SELECT R_E_C_N_O_ REC FROM "+RetSQLName("JJJ")
	cQuery += "   					   WHERE JJJ_FILIAL = '"+cFil+"' "
//	cQuery += "   					     AND JJJ_ROTINA = '"+cRotina+"' "
	cQuery += "   					     AND JJJ_TABELA = '"+cTabela+"'	"
	cQuery += "   					     AND JJJ_RECTAB = "+AllTrim(Str(nRecTab))
	cQuery += "   					     AND ( (JJJ_DTBLOQ < '"+dToS(dDataBase)+"') "
	cQuery += "   					     OR (JJJ_DTBLOQ = '"+dToS(dDataBase)+"' "
	if lOracle
		cQuery += "   					     AND SubStr(JJJ_HRBLOQ,1,5) < '"+cHoras+"' ) )"
	else
		cQuery += "   					     AND SubString(JJJ_HRBLOQ,1,5) < '"+cHoras+"' ) )"
	endif
	cQuery += "   					     AND D_E_L_E_T_ = ' ')	

	TCSQLExec( cQuery )
	TCSQLExec( "Commit" )
	
	//Verifica se o registro ja estah bloqueado por outra rotina
	if !Empty(cRotinIN)	
		cQuery := "SELECT R_E_C_N_O_ REC "
		cQuery += "  FROM "+RetSQLName("JJJ")
		cQuery += " WHERE JJJ_FILIAL = '"+cFil+"'"
		cQuery += "   AND JJJ_ROTINA IN ("+cRotinIN+")"
		cQuery += "   AND JJJ_TABELA = '"+cTabela+"'"
		cQuery += "   AND JJJ_RECTAB = "+AllTrim(Str(nRecTab))	
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		if (cAlias)->( !EoF() ) //Ja encontrou o registro bloqueado
			if lMsg
				MsgAlert(STR0297)//"Este registro estแ sendo utilizado por outro usuแrio. Portanto nใo serแ possํvel efetuar a sua altera็ใo/exclusใo agora."
			endif
			(cAlias)->( dbCloseArea() )
			Return .T.
		else
			(cAlias)->( dbCloseArea() )
		endif
	endif
	
	//Antes de adicionar o registro na tabela, verifica se o mesmo ja existe na tabela
	cQuery := "SELECT R_E_C_N_O_ REC "
	cQuery += "  FROM "+RetSQLName("JJJ")
	cQuery += " WHERE JJJ_FILIAL = '"+cFil+"'"
	cQuery += "   AND JJJ_ROTINA = '"+cRotina+"'"
	cQuery += "   AND JJJ_TABELA = '"+cTabela+"'"
	cQuery += "   AND JJJ_RECTAB = "+AllTrim(Str(nRecTab))	
	cQuery += "   AND JJJ_USER   = '"+Subs(cUsuario,7,15)+"' "
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	if (cAlias)->( !EoF() ) //Ja encontrou o registro bloqueado
		(cAlias)->( dbCloseArea() )
		Return .F.
	else
		
		(cAlias)->( dbCloseArea() )
		
		//Adiciona o registro na tebela JJJ
		cQuery := "SELECT MAX(R_E_C_N_O_) MAXREC FROM "+RetSQLName("JJJ")
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		//Proximo Recno da tabela JJJ
		nNextRec := (cAlias)->MAXREC+1
		
		(cAlias)->( dbCloseArea() )
		
		cQuery := " INSERT INTO "+RetSQLName("JJJ") 
		cQuery += " (JJJ_FILIAL, JJJ_ROTINA, JJJ_TABELA, JJJ_RECTAB, JJJ_USER, JJJ_DTBLOQ, JJJ_HRBLOQ, D_E_L_E_T_, R_E_C_N_O_) "
		cQuery += " VALUES('"+cFil+"', '"+cRotina+"', '"+cTabela+"', "+AllTrim(Str(nRecTab))+", '"+Subs(cUsuario,7,15)+"', '"+dToS(dDataBase)+"', '"+Time()+"',' ', "+AllTrim(Str(nNextRec))+")"
		
		TCSQLExec( cQuery )
		TCSQLExec( "Commit" )
	endif
	
elseif cBloq == "2" //Desbloqueia
	cQuery := " UPDATE "+RetSQLName("JJJ")+ " SET D_E_L_E_T_ = '*' "
	cQuery += "  WHERE JJJ_FILIAL = '"+cFil+"' "
	cQuery += "    AND JJJ_ROTINA = '"+cRotina+"' "
	cQuery += "    AND JJJ_TABELA = '"+cTabela+"' "
	cQuery += "    AND JJJ_RECTAB =  "+AllTrim(Str(nRecTab))+" "
	cQuery += "    AND JJJ_USER   = '"+Subs(cUsuario,7,15)+"' "
	cQuery += "    AND D_E_L_E_T_ = ' ' "
	
	TCSQLExec( cQuery )
	TCSQLExec( "Commit" )
endif

Return .F.



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcValAcolsบAutor  ณFernando Amorim     บ Data ณ 20/Set/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o campo JIF_PRFTIT esta vazio antes de deixar alบฑฑ
ฑฑบ          ณterar.		                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณForma de Pagamento	                                      บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AcValAcols() 

Local lRet := .T.
Local nPos := Ascan( aHeader, { | x | AllTrim(x[2]) == "JIF_PRFTIT"  } ) 

If !Empty(GDFieldGet("JIF_PRFTIT",n) )
	MsgAlert(STR0299) //"Jแ foi gerada esta parcela, nใo ้ possํvel alterar os dados."
	lRet := .F.
Endif
                       
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcDtVtoPar บAutor  ณAlberto Deviciente บ Data ณ 10/Out/2007 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a data de vencimento da parcela referente a forma  บฑฑ
ฑฑบ          ณ de pagemento.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Tipo do intervalo                                  บฑฑ
ฑฑบ          ณ ExpN2 - Dia de cobranca                                    บฑฑ
ฑฑบ          ณ ExpN3 - Intervalo                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ EXPD1 - data de vencimento da parcela                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AcDtVtoPar(cTpInterv,nDiaCob,nInterv,dData,dDtAnt,cCalaca)
Local dDtUtilCob		 //Data util para cobranca
Local nDiasUteis	:= 0 //Dias uteis para cobranca
Local nDias       	:= 0
Local cFeriado   := AllTrim(GetMv("MV_ACFERIA"))
Local aArea      := GetArea()
Local aJBVArea   := {}
Local cMVACSABF  := GetNewPar("MV_ACSABF",'N')

dbSelectArea("JBV")
dbSeek( xFilial("JBV") +  cCalaca)
aJBVArea:= JBV->(GetArea())
    
//cTpInterv ==> 1=Uteis;2=Corridos;3=Ultimo dia do mes;4=Nenhum
if cTpInterv == "1" //1=Uteis

	if nDiaCob > 0
	
		nDiasUteis := nDiaCob
		if dData <> dDatabase .and. dDtAnt == dData
			dData := ( LastDay(dDtAnt)+1 )
		endif
		dDtUtilCob := FirstDay(dData)
	
		while nDiasUteis > 0
			JBV->(dbSeek( xFilial("JBV") +  cCalaca))
			While  JBV->(!Eof()) .and. (JBV->JBV_COD == cCalaca)
				If JBV->(JBV_TIPO) == cFeriado  .and. ( dDtUtilCob >= JBV->JBV_DTINI .and. dDtUtilCob <= JBV->JBV_DTFIM )
					dDtUtilCob++ 
				EndIf
				JBV->(dbSkip())  
			EndDo        
			If (Str(dow(dDtUtilCob),1) $ If(cMVACSABF=="S","234567","23456"))
			//if Str(Dow(dDtUtilCob),1)$"23456"
				nDiasUteis--
			endif 
			If nDiasUteis > 0
				dDtUtilCob++    
			EndIf
		end
	
		if dData >= dDtUtilCob // Ignora vencimento na mesma data ou inferior a data atual
			dData := ( LastDay(dData)+1 )
		
			nDiasUteis := nDiaCob
			while nDiasUteis > 0
				JBV->(dbSeek( xFilial("JBV") +  cCalaca))
				While  JBV->(!Eof()) .and. (JBV->JBV_COD == cCalaca)
					If JBV->(JBV_TIPO) == cFeriado  .and. ( dData >= JBV->JBV_DTINI   .and. dData <= JBV->JBV_DTFIM    )
						dData++ 
					EndIf
					JBV->(dbSkip())  
				EndDo        
				If (Str(dow(dData),1) $ If(cMVACSABF=="S","234567","23456"))
				//if Str(Dow(dData),1)$"23456"
					nDiasUteis--
				endif
				If nDiasUteis > 0
					dData++
				EndIf
			end
		else
			dData := dDtUtilCob
		endif
	else
		nDias := nInterv
		while nDias > 0
			JBV->(dbSeek( xFilial("JBV") +  cCalaca))
			While  JBV->(!Eof()) .and. (JBV->JBV_COD == cCalaca)
				If JBV->(JBV_TIPO) == cFeriado  .and. ( dData >= JBV->JBV_DTINI   .and. dData <= JBV->JBV_DTFIM    )
					dData++ 
				EndIf
				JBV->(dbSkip())  
			EndDo        
			If (Str(dow(dData),1) $ If(cMVACSABF=="S","234567","23456"))
			//if Str(Dow(dData),1)$"23456"
				nDias--
			endif
			If nDias > 0
				dData++
			EndIf
		end
	endif

elseif cTpInterv == "2" //2=Corridos
	if nDiaCob > 0
	
		if (dData <> dDataBase) .or. (dData == dDataBase .and. Day(dData) > nDiaCob)
			dData := ( LastDay(dData)+1 )
		endif
	
		while Day(dData) <> nDiaCob
			dData++
		end
	else
		nDias := nInterv
		while nDias > 0
			JBV->(dbSeek( xFilial("JBV") +  cCalaca))
			While  JBV->(!Eof()) .and. (JBV->JBV_COD == cCalaca)
				If JBV->(JBV_TIPO) == cFeriado  .and. ( dData >= JBV->JBV_DTINI   .and. dData <= JBV->JBV_DTFIM    )
					dData++ 
				EndIf
				JBV->(dbSkip())  
			EndDo        
			nDias--
			dData++
		end
	endif
elseif cTpInterv == "3" //3=Ultimo dia do mes
	if dData == LastDay( dData )
		dData := LastDay( dData+1 )
	elseif dDtAnt <> dDataBase
		dData := LastDay( LastDay( dData )+1 )
	else
		dData := LastDay( dData )
	endif
else //4=Nenhum
	if Day( dData ) == nDiaCob  // Ignora vencimento na mesma data
		dData++
	endif
	while Day( dData ) <> nDiaCob
		dData++
	end
endif


RestArea(aJBVArea) 
RestArea(aArea) 

Return dData

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcTitAbr  บAutor  ณCesar A. Bianchi    บ Data ณ  06/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao para os requerimentos de Trancamento de Matrํcula,บฑฑ
ฑฑบ          ณCancelamento de Matricula, Desistencia de Curso e Declaracaoบฑฑ
ฑฑบ          ณde Obito                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP811 - SIGAGE - Requerimentos                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AcTitAbr(cNumRa, cCodCur, cPerlet,lMsg,lObito)
Local lRet 	 := .T.
Local cQuery := ""
Local cMsg1	 := 'Nใo ้ possํvel realizar a conclusใo deste requerimento pois existem tํtulos em aberto para este aluno/curso.'
Local cMsg2  := ' Exclua os tํtulos em aberto deste aluno/curso antes de deferir o requerimento.'
Default cNumra  := ""
Default cCodCur := ""
Default cPerLet := ""
Default lMsg	:= .T.
Default lObito 	:= .F.

if !Empty(cNumra) .and. !Empty(cCodCur) .and. !Empty(cPerlet)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProcura por titulos em aberto deste alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('SE1') + " SE1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE1.E1_NUMRA = '" + cNumRa + "'"
	if !lObito
		cQuery += " 	AND SE1.E1_NRDOC = '" + alltrim(cCodCur) + alltrim(cPerlet) + "'"
	endif
	cQuery += " 	AND SE1.E1_STATUS = 'A' "
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),NIl)
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F.)
	if TCQ->TOTAL > 0	
		If lMsg
			Aviso('Tํtulos em aberto',cMsg1+cMsg2,{'Voltar'})
        Endif
		lRet := .F.	
	else
		lRet := .T.
	endif
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),NIl)
else
	lRet := .F.
endif

Return lRet
