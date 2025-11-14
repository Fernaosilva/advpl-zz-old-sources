#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA080CAN ³ Autor ³ Michele Silva         ³ Data ³ 19/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PE na rotina de cancelamento de baixas manual que 'limpa' o³±±
±±³          ³ campo E2_IDCNAB do titulo - Chamado 218104                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINA080, FINA090                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³03/12/13³Projeto³Projeto automação de controle Fechamento ³±±
±±³            ³        ³A014/13³de cambio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³30/03/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Limpa o campo de status no banco        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC   ³14/09/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Qdo Pgto VAN (Finnet) retorna titulos   ³±±
±±³            ³        ³       ³ p/ carteira somente no retorno do       ³±±
±±³            ³        ³       ³ arquivo de remessa enviado pelo banco   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FA080CAN()

Local _aAreaAtu := GetArea()

If SEA->EA_TIPOPAG != "21"	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado validação para voltar titulo em carteira somente quando não for pagamento utilizando VAN (Finnet)
	If !Empty(SE2->E2_IDCNAB)
		SE2->(RecLock("SE2",.F.))
		SE2->E2_IDCNAB := ""	
		SE2->(MsUnlock())
	EndIf
	
	// Alex Borges 03/12/13
	If !Empty(SE2->E2_A_TXCAM)
		SE2->(RecLock("SE2",.F.))
		SE2->E2_A_TXCAM := 0
		SE2->E2_A_DTFEC := Stod("")
		SE2->E2_A_DTCRE := Stod("")
		SE2->E2_A_MODCA := ""
		SE2->(MsUnlock()) 
	EndIf
	
	//Felipe - 30/03/2016 - Chamado 346263 - Limpa status no banco
	If !Empty(SE2->E2_A_STBCO)
		SE2->(RecLock("SE2",.F.))
		SE2->E2_A_STBCO := ""
		SE2->E2_A_APRN1 := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
		SE2->E2_A_DTAN1 := StoD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
		SE2->E2_A_APRN2 := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA		
		SE2->E2_A_DTAN2 := StoD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
		SE2->E2_A_DTARQ	:= StoD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
		SE2->(MsUnlock())
	EndIf
Endif

RestArea(_aAreaAtu)

Return