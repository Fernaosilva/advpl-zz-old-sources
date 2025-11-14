#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F240PCB  ³ Autor ³ Michele Silva         ³ Data ³ 19/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PE na rotina de BORDERO PAGAMENTOS (FINA240) que 'limpa' o ³±±
±±³          ³ campo E2_IDCNAB de todos os titulos. executado qdo a rotina³±±
±±³          ³ cancelamento de bordero é acionada  - Chamado 218104       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³15/10/14³306736 ³ Limpar o campo E2_A_DTBOR               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³30/03/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Limpa o campo de status no banco        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC      ³21/07/16³346263 ³ Adicionado campo E2_A_DTARQ          ³±±
±±³               ³        ³       ³ para tratar a questao da data de     ³±±
±±³               ³        ³       ³ geracao do arquivo remessa enviado ao³±±
±±³               ³        ³       ³ banco. Solicitacao da Kelly          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC     ³14/09/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET   ³±±
±±³              ³        ³       ³ Qdo Pgto VAN (Finnet) retorna titulos ³±±
±±³              ³        ³       ³ p/ carteira somente no retorno do     ³±±
±±³              ³        ³       ³ arquivo de remessa enviado pelo bancos³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F240PCB()

Local _aAreaAtu:= GetArea()
Local _lRet    := .T.


If SEA->EA_TIPOPAG != "21"	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado validação para voltar titulo em carteira somente quando não for pagamento utilizando VAN (Finnet)
	If _lRet .AND. !Empty(SE2->E2_IDCNAB)
		SE2->(RecLock("SE2",.F.))
		SE2->E2_IDCNAB  := ""
		SE2->(MsUnlock())
	EndIf
	
	// Alex Borges - 15/10/14 - Chamado 306736
	If _lRet .AND. !Empty(SE2->E2_A_DTBOR)
		SE2->(RecLock("SE2",.F.))
		SE2->E2_A_DTBOR := sTod("") 
		SE2->(MsUnlock())
	EndIf
	
	//Felipe - 30/03/2016 - Chamado 346263 - Limpa campos
	If _lRet
		SE2->(RecLock("SE2",.F.))
		SE2->E2_A_STBCO := "" 
		SE2->E2_A_APRN1 := ""
		SE2->E2_A_DTAN1 := StoD("")
		SE2->E2_A_APRN2 := ""		
		SE2->E2_A_DTAN2 := StoD("")	
		SE2->E2_A_DTARQ	:= StoD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
		SE2->(MsUnlock())
	EndIf
Endif

RestArea(_aAreaAtu)

Return(_lRet)