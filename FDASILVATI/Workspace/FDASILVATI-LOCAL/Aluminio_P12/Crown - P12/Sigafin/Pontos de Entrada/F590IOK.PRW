#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F590IOK  ³ Autor ³ RICARDO LIMA          ³ Data ³ 28/03/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ mostra dados antes da inclusao do titulo no bordero.       ³±±
±±³          ³ Chamado: 342634                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³01/04/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET     ³±±
±±³            ³        ³       ³ Para borderos via van nao permite a in- ³±±
±±³            ³        ³       ³ clusao de titulos com vencimento menor  ³±±
±±³            ³        ³       ³ que o parametrizado					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/

User Function F590IOK()

Local _lRet := .T.
Local _lAprovado:= .T.
Local _aAreaAtu := GetArea()
Local _aAreaSEA := SEA->(GetArea())
Local cCarteira	:= ParamIXB[1]
Local cBordero	:= ParamIXB[2]
Local _nQtDiaVan:= GetNewPar("CE_QDIAVAN",3)			//Felipe - Chamado 346263 - 01/14/16 - Qtd dias para o vencimento
Local _dDtVenVan:= SEA->EA_DATABOR						//Felipe - Chamado 346263 - 01/04/16 - Data inicial do vencto p/ titulos via van

If cCarteira == "P"       // Ctas a Pagar
	
	//SE A VALIDACAO ABAIXO FOR HOMOLOGADA, O RESTANTE DO PE DEVERA SER EXCLUIDO
	_lRet := .F.
	MsgInfo( "Não é permitido a inclusão de títulos em Borderos de pagamentos!!!" , "Não Permitido" )
	Return(_lRet)
	
	//Felipe - Chamado 346263 - 01/04/16 - Nao havia validacao de titulos com divergencia
	If SE2->E2_DIVERG == "S"
		MsgInfo( "Título não pode ser adicionado ao bordero pois está com divergência!!!" , "Não Permitido" )
		_lRet := .F.
	EndIf
	
	If _lRet .AND. MsgYesNo("Deseja Incluir no Borderô " + cBordero + ", o Titulo Abaixo?"+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
		"Titulo: " + SE2->E2_PREFIXO + " - " + SE2->E2_NUM + " - " + Posicione("SA2",1,xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA,"A2_NREDUZ") + CHR(13)+CHR(10)+;
		"Valor: "+Transform(SE2->E2_VALOR, PESQPICT('SE2',"E2_VALOR"))+CHR(13)+CHR(10),OemToAnsi('ATENCAO'))
		
		//Felipe - Chamado 346263 - 01/04/16 - Para borderos via van verifica data de vencto
		If SEA->EA_TIPOPAG == "21"

			dbSelectArea("SEA")
			dbSetOrder(1)
			If dbSeek(xFilial("SEA") + cBordero )
				If Empty(SEA->EA_A_APRN1)
					_lAprovado := .F.
				Else
					_lAprovado := .T.
				EndIf
			Else
				MsgInfo( "Bordero não localizado na filial corrente. Verifique o número informado!!!" , "Não Permitido" )
				_lRet := .F.			
			EndIf
			RestArea(_aAreaSEA)
			
			If SEA->EA_TRANSF == "S" .OR. _lAprovado
				MsgInfo( "Bordero não pode ser alterado pois é via van e já está aprovado ou já foi enviado ao banco!!!" , "Não Permitido" )
				_lRet := .F.
			Else
				For _nI := 1 To _nQtDiaVan
					_dDtVenVan := _dDtVenVan + 1
					_dDtVenVan := DataValida(_dDtVenVan)
				Next _nI
				If SE2->E2_VENCREA >= _dDtVenVan
					_lRet := .T.
				Else
					MsgInfo( "Título não pode ser adicionado ao bordero pois a data de vencimento é menor ao permitido!!!" , "Não Permitido" )
					_lRet := .F.
				EndIf
			EndIf
		
		Else
			_lRet := .T.
		EndIf
		
	Else
		_lRet := .F.
	Endif
	
EndIf

RestArea(_aAreaAtu)

Return(_lRet)