#include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSNTDESP

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M) via schedule

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSNTDESP()
PRIVATE __cError := ""
PRIVATE __cCallStk := ""

SintetizaDespesas()

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDESPSNT

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M) pelo menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSDESPSNT()

Local aSay     := {}
Local aButton  := {}
Local nOpc     := 0
Local Titulo   := 'Sintetização de Despesas'
Local cDesc1   := 'Esta rotina fará a sintetização de despesas já validadas no núcleo de informações '
Local cDesc2   := 'e obrigações.'
Local cDesc3   := ''
Local lOk      := .T.

PRIVATE __cError := ""
PRIVATE __cCallStk := ""

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

aAdd( aButton, { 1, .T., { || nOpc := 1, FechaBatch() } } )
aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

FormBatch( Titulo, aSay, aButton )

If nOpc == 1

	Processa( { || lOk := SintetizaDespesas() },'Aguarde','Processando...',.F.)
	
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SintetizaDespesas

Funcao de sintetização de despesas no NIO

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SintetizaDespesas()
Local nArquivo		:= 0 //handle do arquivo/semaforo
Local nRegPro		:= 0 //Contador de registros processados
Local cCompPad		:= AllTrim(MV_PAR01)
Local aArea			:= GetArea()

PlsAtuMonitor(1,"PLSSNTDESP")

//Verifico se deve ser processado um compromisso específico
If Empty(cCompPad)
	B3H->(DbSetOrder(2)) //B3H_FILIAL+B3H_ALIAS+B3H_RECNO
	cChave := "B3H->(B3H_FILIAL+B3H_ALIAS)"
Else
	B3H->(DbSetOrder(1)) //B3H_FILIAL+B3H_CODOPE+B3H_CDOBRI+B3H_ANO+B3H_CDCOMP+B3H_ALIAS+B3H_RECNO
	cChave := "B3H->(B3H_FILIAL+B3H_CODOPE+B3H_CDOBRI+B3H_ANO+B3H_CDCOMP+B3H_ALIAS)"
EndIf
If B3H->(MsSeek(xFilial("B3H")+cCompPad+"B3L"))
	cComp := B3H->(B3H_CDOBRI+B3H_ANO+B3H_CDCOMP)
	//abrir semaforo
	nArquivo := Semaforo('A',0, cComp)
	
	bBlock := ErrorBlock( { |e| ChecErro(e) } )
	//Se abriu o semaforo e carregou os beneficiarios do PLS
	If nArquivo > 0 
		B3A->(DbSetOrder(1)) //B3A_FILIAL+B3A_CODOPE+B3A_CODIGO		
		B3K->(DbSetOrder(1)) //B3K_FILIAL+B3K_CODOPE+B3K_MATRIC
		B3J->(DbSetOrder(1)) //B3J_FILIAL+B3J_CODOPE+B3J_CODIGO
		B3M->(DbSetOrder(2)) //B3J_FILIAL+B3J_CODOPE+B3J_CODIGO
	
		While !B3H->(Eof()) .AND. Alltrim(&( cChave ) ) == AllTrim( xFilial("B3H")+cCompPad+"B3L" )
			
			BEGIN SEQUENCE
			
			nRegPro++
			//Posiciono no item de despesa
			B3L->(DbGoto(B3H->B3H_RECNO))
			cCodOpe := B3L->B3L_CODOPE
			//Verifico se a obrigação ainda está ativa
			If B3A->(MsSeek(xFilial("B3A")+cCodOpe+B3L->B3L_CODOBR)) .AND. B3A->B3A_ATIVO=="1" 
				cSazona := B3A->B3A_SZNLDD
				cMatric := B3L->B3L_MATRIC
				//Se for totalizador OU Busco o beneficiário e vejo se ele está validado
				If ( (AllTrim(B3L->B3L_MATRIC) == AllTrim(B3L->B3L_EVEDES)) .OR. (B3K->(MsSeek(xFilial("B3K")+cCodOpe+cMatric)) .AND. B3K->B3K_STATUS=="2") ) 
					cCodPro := B3K->B3K_CODPRO
					//Busco agora o produto e também vejo se está validado
					If B3J->(MsSeek(xFilial("B3J")+B3K->(B3K_CODOPE+B3K_CODPRO))) .AND. B3J->B3J_STATUS=="2"
						
						BEGIN TRANSACTION
						
							cItem := IIf(Empty(alltrim(B3L->B3L_CLAAMB)),B3L->B3L_CLAINT,B3L->B3L_CLAAMB)
							cTipCon := B3J->B3J_FORCON
							cSeg := B3L->B3L_SEGMEN
							cEstado := B3L->B3L_UF
							cTriRec := B3L->B3L_TRIREC
							cTriOco := B3L->B3L_TRIOCO
							nQtdEve := B3L->B3L_QTDEVE
							nQtdDesp := B3L->B3L_VLREVE
							
							If nRegPro % 100 == 0
								PlsAtuMonitor(@nRegPro,"PLSSNTDESP("+ALLTRIM(STR(nRegPro))+"): " + cCodOpe+cTipCon+cSeg+cEstado+cItem+cTriRec)
							EndIf
							
							PLSAtuB3M(cCodOpe,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriOco,nQtdEve,nQtdDesp,.T.,.F.)
							
							RecLock("B3H",.F.)
								B3H->(DbDelete())
							B3H->(MsUnlock())
						
						END TRANSACTION
						
					EndIf
				
				EndIf
				
			EndIf
			
			B3H->(DbSkip())
			RECOVER
				disarmTransaction()	
				//Cria um registro na tabela de log de erros
				PObrInErro()
			
			END SEQUENCE
			ErrorBlock(bBlock)
		EndDo
			
	EndIf
	
	//Fecha semaforo
	nArquivo := Semaforo('F',nArquivo,cComp)
EndIf


MsUnlockAll()

RestArea(aArea)

//MsgInfo("Processamento concluido." + Chr(13) + Chr(10) + AllTrim(Str(nRegInc)) + " beneficiarios incluidos de " +  AllTrim(Str(nRegPro)) + " processados.")

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSAtuB3M

Funcao criada para capturar os erros ocorridos em tempo de execução

@param cCodOpe		Numero de registro da operadora na ANS
@param cTipCon		Tipo de contratacao do plano
@param cSeg			Segmentacao do plano
@param cEstado		Estado do beneficiario
@param cItem		Item assistencial
@param cTriRec		Trimestre de reconhecimento
@param cTriOco		Trimestre de ocorrencia
@param nQtdEve		Quantidade realizada do evento
@param nQtdDesp		Valor total das despesas
@param lSoma		Indica se devera .T. ou nao .F. somar quantidade e valor das despesas
@param lAtuTotal	Indica se havera chamada ciclica desta funcao para totalizacao 

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
FUNCTION PLSAtuB3M(cCodOpe,cTipCon,cSeg,cEstado,cItem,;
					cTriRec,cTriOco,nQtdEve,nQtdDesp,lSoma,;
					lAtuTotal)
Local aArea	:= GetArea()
Local cItemTot := ""
	
	//Quando vou atualizar o item verifico quem é o totalizador dele
	/* AGORA A B3L JA ESTA COM OS TOTALIZADORES If !lAtuTotal
		
		If cItem >= 'A11' .AND. cItem <= 'A125'
			cItemTot := 'A1'
		ElseIf cItem >= 'A21' .AND. cItem <= 'A29' //Itens A2X são só totalizados, não aparecem individualmente
			cItem := 'A2'
		ElseIf cItem >= 'B1' .AND. cItem <= 'B5'
			cItemTot := 'B'
		ElseIf cItem >= 'C1' .AND. cItem <= 'C20'
			cItemTot := 'C'
		ElseIf cItem >= 'D1' .AND. cItem <= 'D6'
			cItemTot := 'D'
		ElseIf cItem >= 'E1' .AND. cItem <= 'E5'
			cItemTot := 'E'
		ElseIf cItem >= 'F1' .AND. cItem <= 'F5'
			cItemTot := 'F'
		ElseIf cItem >= 'I1' .AND. cItem <= 'I11'
			cItemTot := 'I'
		ElseIf cItem >= 'I31' .AND. cItem <= 'I33'
			cItemTot := 'I3'
		EndIf
	
	EndIf*/
	//Verifico se já foi feita alguma sintetização deste item
	lInclui := !B3M->(MsSeek(xFilial("B3M")+cCodOpe+cTipCon+cSeg+cEstado+PADR(alltrim(cItem),tamSX3("B3M_ITEM")[1])+cTriRec))
								
	RecLock("B3M",lInclui)
	
		B3M->B3M_FILIAL	:= xFilial("B3M")
		B3M->B3M_CODOPE	:= cCodOpe
		B3M->B3M_SAZONA	:= B3A->B3A_SZNLDD
		B3M->B3M_FORCON	:= cTipCon
		B3M->B3M_SEGMEN	:= cSeg
		B3M->B3M_UF		:= cEstado
		B3M->B3M_ITEM	:= cItem
		B3M->B3M_TRIREC	:= cTriRec
		B3M->B3M_TRIOCO	:= cTriOco
		If lSoma
			B3M->B3M_QTDEVE	+= nQtdEve
			B3M->B3M_VLRTOT	+= nQtdDesp
		Else
			B3M->B3M_QTDEVE	-= nQtdEve
			B3M->B3M_VLRTOT	-= nQtdDesp
		EndIf
			
	B3M->(MsUnlock())
	
	//Atualiza itens totalizadores se tiver totalizador
	If !lAtuTotal .AND. !Empty(cItemTot)
		PLSAtuB3M(cCodOpe,cTipCon,cSeg,cEstado,cItemTot,;
					cTriRec,cTriOco,nQtdEve,nQtdDesp,lSoma,;
					.T.)
	EndIf

	RestArea(aArea)	

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro as variáveis __cError e __cCallStk sao private e precisam ser criadas 
na rotina que ira ter o controle SEQUENCE que chama esta funcao

@param e		Referencia ao erro
@param nThread	Numero da thread em execucao

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e)

__cError := e:Description
__cCallStk := e:ErrorStack

BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco
@param cComp		Codigo do compromisso

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo,cComp)
Local cArquivo		:= 'sintet_desp_sip_'+ cComp +'.smf'
Default nArquivo	:= 0
Default cOpcao		:= 'A'

Do Case

Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

	nArquivo := FOPEN(cArquivo,2)
	if nArquivo = -1 
		nArquivo := FCreate(cArquivo,0)
	EndIf

Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

	If FClose(nArquivo)
		nArquivo := 0
	EndIf

EndCase

Return nArquivo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Funcao criada para definir o pergunte do schedule

@return aParam		Parametros para a pergunta do schedule 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SchedDef()
Local aOrdem := {}
Local aParam := {}

aParam := { "P",;
			"SIPSDE",;
			,;
			aOrdem,;
			""}


Return aParam
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
Default nTerminal	:= 0
Default cMsg		:= ""

	If nTerminal % 1 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil