#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F590COK  ³ Autor ³ Michele Silva         ³ Data ³ 19/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PE na rotina de MANUTENCAO DE BORDERO (FINA590) que 'limpa'³±±
±±³          ³ o campo E2_IDCNAB, titulo unitário - Chamado 218104        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³06/04/15³316543 ³ Validação da exclusão de um             ³±±
±±³            ³        ³       ³ titulo do bordero                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³01/06/15³323401 ³ limpa campo data do bordero quando o    ³±±
±±³            ³        ³       ³ titulo e excluido do mesmo.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³28/03/16³342634 ³ mostra dados antes da exclusao do titulo³±±
±±³            ³        ³       ³ do bordero.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³30/03/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Limpa o campo de status no banco        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³04/04/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Chamada de funcao para gerar arquivo    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC   ³14/09/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Ajuste para nao tirar titulo de bordero ³±±
±±³            ³        ³       ³ quando pagamento via VAN. Somente sera  ³±±
±±³            ³        ³       ³ retirado qdo do retorno do arq. remessa ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Eduardo Souz³10/04/18³377397 ³ Solicitação para correção do retorno do ³±±
±±³            ³        ³       ³ CNAB e retirar mensagens desnecessárias ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F590COK()

Local _aAreaAtu	:= GetArea()
Local _cNumBor	:= PARAMIXB[2]
Local _cTipo	:= PARAMIXB[1]
Local _lRet		:= .F.
Local _lRunF48	:= .F.
Local cRespMail	:= GETMV("CE_MAILCNB")
Local cCopia	:= Alltrim(UsrRetMail(__cUserId))
Local _cMensag	:= "Foi excluído o titulo "+SE2->E2_PREFIXO+'-'+ALLTRIM(SE2->E2_NUM)+"-"+ALLTRIM(SE2->E2_NOMFOR)+" do borderô "+_cNumBor+", e este borderô já foi gerado o arquivo CNAB e possivelmente já enviado ao banco."

//Ricardo Lima - 28/03/16
IF MsgYesNo("Deseja Cancelar do Borderô " + _cNumBor + ", o Titulo Abaixo?"+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
	"Titulo: " + SE2->E2_PREFIXO + " - " + SE2->E2_NUM + " - " + Posicione("SA2",1,xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA,"A2_NREDUZ") + CHR(13)+CHR(10)+;
	"Valor: "+Transform(SE2->E2_VALOR, PESQPICT('SE2',"E2_VALOR"))+CHR(13)+CHR(10),OemToAnsi('ATENCAO'))
	_lRet := .T.
Endif

If _lRet .AND. _cTipo == "P" .AND. !Empty(SE2->E2_IDCNAB)
	
	// Eduardo Souza - 10/04/2018 - Chamado 377397 - Eliminando perguntas desnecessárias (Solicitado por Kelly Cristina)
	//If MsgYesNo("Este titulo já foi gerado arquivo CNAB e possivelmente já enviado ao banco. Deseja excluir o titulo do borderô mesmo assim?" ,"AVISO") //Alex Borges - 06/04/15 - Chamado 316543
	
	//Felipe - 04/04/16 - Chamado 346263 - Chamada da funcao para geracao de arquivo ao banco
	If _cTipo == "P" .AND. SEA->EA_TRANSF == "S" .AND. SEA->EA_TIPOPAG == "21"
		//If Empty( GetAdvFVal("SE2", "E2_A_TPCAN", xFilial("SE2") + SE2->E2_IDCNAB, 11, "" ) )
		//	While !_lRunF48
		//		_lRunF48 := U_ALUFIN48("U")
		//	EndDo
		//	_lRet := .F.
		//Else
			//Felipe - 30/03/2016 - Chamado 346263 - Limpa campos
			SE2->(RecLock("SE2",.F.))
			SE2->E2_NUMBOR	:= ""
			SE2->E2_A_DTBOR	:= STOD("")
			//SE2->E2_OCORREN := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
			SE2->E2_IDCNAB	:= ""
			//SE2->E2_A_STBCO := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
			SE2->E2_A_APRN1 := ""
			SE2->E2_A_DTAN1 := STOD("")
			SE2->E2_A_APRN2 := ""
			SE2->E2_A_DTAN2 := STOD("")
			//SE2->E2_A_DTARQ	:= STOD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
			SE2->E2_A_IDBCO := ""
			SE2->E2_A_TPCAN := ""
			SE2->(MsUnlock())
		//Endif
	Else
		If _cTipo == "P" .AND. SEA->EA_TIPOPAG != "21"
			//Felipe - 30/03/2016 - Chamado 346263 - Limpa campos
			SE2->(RecLock("SE2",.F.))
			SE2->E2_NUMBOR	:= ""
			SE2->E2_A_DTBOR	:= STOD("")
			//SE2->E2_OCORREN := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
			SE2->E2_IDCNAB	:= ""
			//SE2->E2_A_STBCO := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
			SE2->E2_A_APRN1 := ""
			SE2->E2_A_DTAN1 := STOD("")
			SE2->E2_A_APRN2 := ""
			SE2->E2_A_DTAN2 := STOD("")
			//SE2->E2_A_DTARQ	:= STOD("")	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle da dt de geracao do arquivo REMESSA
			SE2->E2_A_IDBCO := ""
			SE2->E2_A_TPCAN := ""
			SE2->(MsUnlock())
		Endif
	EndIf
	
	Processa( { || U_EnviaEml(cRespMail, cCopia, "Exclusão do Titulo " + SE2->E2_PREFIXO + '-' + SE2->E2_NUM + " do borderô " + _cNumBor, _cMensag, "", .T. ) }, "Envio de E-Mail", "Preparando e-mail para envio")
	
	//SE2->(RecLock("SE2", .F.))		//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado e passado validacao abaixo
	//SE2->E2_IDCNAB  := ""				//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado e passado validacao abaixo
	//SE2->(MsUnlock())					//André (MRC) - 13/07/2016 - Chamado: 346263 - Retirado e passado validacao abaixo
	//Else
	//	_lRet := .F.
	//EndIf
	
EndIf

RestArea(_aAreaAtu)

Return(_lRet)
