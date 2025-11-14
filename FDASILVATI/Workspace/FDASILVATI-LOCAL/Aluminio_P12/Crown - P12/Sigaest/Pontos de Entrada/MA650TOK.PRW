#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ MA650TOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/04/14   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ PE que valida tipo de movimentacao na Inclusão das OP's	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamado: 293842												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³André MRC   ³29/08/16³ Chamado 353522, Projeto A020/15                   ³±±
±±³            ³        ³ Adicionado validação por tipo de mvto             ³±±
±±³            ³        ³ Qdo Tp. Movimento especifico bloquear OP          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³21/03/17³ Chamado 361896 - Retirado regra para bloqueio de  ³±±
±±³            ³        ³ ordem de produção                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MA650TOK()

Local _aAreaAnt	:= GetArea()
Local _aAreaSF5	:= SF5->(GetArea())
Local _lRet		:= .T.
Local _cTmOp	:= M->C2_CRWTM

If Alltrim( FUNNAME() ) == "MATA650"

	dbSelectArea("SF5")
	dbSetOrder(1)
	If dbSeek( xFilial("SF5") + _cTmOp )
		If SF5->F5_A_INCLU <> "S"
			_lRet := .F.
			MsgInfo( "O Tipo de Movimentação " + SF5->F5_CODIGO + ", não pode ser utilizada para inclusão de OP's manuais !!!", "Não Permitido" )
		EndIf
	Else
		_lRet := .F.
		MsgInfo( "Tipo de Movimentação não localizado !!!", "Não Permitido" )
	EndIf

	//---André (MRC) - 29/08/2016 - Projeto A020/15 - Chamado: 353522 - Adicionado parametro para controlar "Tipo de Movimentacao" utilizadas para bloquear a OP e parametro que ativa validação
	//---André (MRC) - 21/03/2017 - Chamado: 361896 - Removido validação e transferido para FONTE : ALUEST29.PRW
	//If M->C2_CRWTM $ GetMV("CE_BLQTM") .AND. GetMV("CE_ETAPA2")
	//	M->C2_A_MSBLQ := "1"
	//	MsgInfo("Ordem de Produção Bloqueada !!!!" + CRLF + "Contate Supervisor para Liberação", "Bloqueio de OP")
	//Endif

EndIf

RestArea(_aAreaSF5)
RestArea(_aAreaAnt)

Return _lRet