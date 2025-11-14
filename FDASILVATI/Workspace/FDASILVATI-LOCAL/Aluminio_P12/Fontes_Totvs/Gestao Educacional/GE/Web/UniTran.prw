#INCLUDE "PROTHEUS.CH" 

/* ===========================================================================================================
Prototipo de controle de transacao para Ambiente WEB
Atencao : Tratamentos de erro utilizam funcoes da lib WEBEX

Exemplo de Uso

... validacoes ....

// --- Abre transacao  ---
UniOpenTran()
BEGIN SEQUENCE

... gravacoes , alteracoes e etc , utilizando UniRecLock

// --- Fechamento de Transacao --- 
RECOVER
	UniTranRecover()		// Captura erro e seta rollback de transacao 
END SEQUENCE
UniTranClose()				// Encerra a Transacao 

// Apos o fechamento , verifica se houve o Rollback!!

If IsUniRollBack()
	... houve algum erro na transacao ...
Else
	... tudo certo ...
Endif

=========================================================================================================== */

STATIC __TranError 
STATIC __TranRLocks		:= {}	// Array de Locks de registro em transacoes
STATIC __ErrorBlock				// Salva bode-block de tratamento de erro
STATIC __TranInUse		:= .f.	// Flag de transacao em uso
STATIC __TranRollBack	:= .f. 
STATIC __TranLevel      := 0


// Funcao de Abertura de Transacao 
Function UniOpenTran()

If __TranLevel = 0 

	// Destrava registros pendentes anteriormente .... 
	aeval(__TranRLocks , { |x| (x[1])->(DbrUnlock(x[2]))  })

	// Inicializa dados para transacao
	DbCommitAll()	// Commita todos os dados até o momento desta Thread
	TCCommit(1)		// Abre Transacao para TopConnect 
	__ErrorBlock 	:= ErrorBlock({|e| UniErrTran(e) })	// Salva code-block 
	__TranInUse 	:= .T.
	__TranRollBack	:= .F. 
	__TranRLocks 	:= {}

Endif

__TranLevel++	// Soma  1 do nivel de transacao aberta

Return .T.

// Funcao de Lock de Registro ( inclusao , alteracao ) 
// Todos os parametros obrigatorios
Function UniRecLock(cAlias,lAdd)
Local nTry := 0
Local nMax := 5
DbSelectArea(cAlias)
IF lAdd
	// Inclusao ! Sempre acrecentar
	DbAppend(.f.)
	While neterr()
		nTry++
		IF nTry >= nMax 
			If __TranInUse
				__TranError := "Falha de Inclusao em "+cAlias
				BREAK
			Else
				Return .F. 
			Endif
		Endif
		sleep(250)
		DbAppend(.f.)
	Enddo
	aadd(__TranRLocks , {cAlias,recno()})
ElseIf ascan(__TranRLocks, {|x| x[1] == cAlias .and. x[2] = recno() }) = 0
	// Alteracao ? Apenas acrescenta caso o registro já nao esteja travado.
	While !DbrLock()
		nTry++
		IF nTry >= nMax 
			If __TranInUse
				__TranError := "Falha de Alteracao em "+alias()+" / "+str(recno(),6) 
				BREAK
			Else
				Return .F.
			Endif
		Endif
		sleep(250)
	Enddo
	aadd(__TranRLocks , {cAlias,recno()})
Endif
Return .T.


// Funcao de Unlock de regisdtro
// Apenas destrava o registro caso nao esteja usando transacao
Function UniUnLock()
Local nP
If !__TranInUse
	DbrUnlock()
	nP := ascan(__TranRLocks, {|x| x[1] == cAlias .and. x[2] = recno() })
	If nP > 0
		adel(__TranRLocks , nP)
		asize(__TranRLocks , len(__TranRLocks) )
	Endif
Endif
Return

// Funcao de Finalizacao da transacao , fechando a transacao do top 
// efetuando confirm ou rollback conforme status do flag de controle, 
// destravando registros e resetando flags de controle.
Function UniTranClose()
If !__TranInUse
	UserException("UniTranClose ERROR : Transacao não está aberta !!!")
Endif

__TranLevel--		// Tira 1 do nivel de transacao aberta

If __TranLevel > 0 

	// Se existem transacoes anteriores abertas
	// Apenas aborta o processamento em caso de rollback

	IF __TranRollBack

		// Efetua um BREAK para cair no tratamento de erro da transacao anterior
		// até fechar a primeira transacao !

		BREAK
		
	Endif

Else

	// Caso aki seja o fechamento da primeira transacao da pilha ...

	IF __TranRollBack
		// Seta recover de transacao para o TOP
		TcCommit(3)	 				 ; 		TcCommit(4)
	Else
		TcCommit(2,Procname(0))	 ; 		TcCommit(4)
	Endif

	// Destrava registros
	aeval(__TranRLocks , { |x| (x[1])->(DbrUnlock(x[2]))  })
	// Reseta flags de controle
	__TranRLocks 	:= {}
	__TranInUse 	:= .F. 
	errorblock(__ErrorBlock)

Endif

Return

// Funcao de recover de transacao , chamada em caso de um BREAK

Function UniTranRecover()

__TranRollBack := .T.		// Seta flag de recover de transacao

DEFAULT __TranError := "*** UNEXPECTED BREAK ERROR ***"

conout(__TranError)			// Mostra erro no console
AddErrorLog(__TranError)	// Gera error.log
KillApp(.t.)				// Seta o fim desta thread apos o processamento

Return

// Funcao que retorna status da ultima transacao
Function IsUniRollBack()
Return __TranRollBack

// Rotina de Tratamento de Erro Fatal em Transacao...
// Recupera descricao do erro e Stack ...
Function  UniErrTran(e)
Local nI
__TranError := e:description + CRLF 
__TranError += "Stack"+ CRLF 
For nI := 1 to 20
	If !empty(procname(nI))
		__TranError += "Called from "+procname(nI)+" ("+str(procline(nI))+")" + CRLF
	Endif
Next
Break

