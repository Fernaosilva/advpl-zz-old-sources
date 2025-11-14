//#include "FiveWin.ch"
#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A410Posic ³ Autor ³ Joao Marcelo Selleiro ³ Data ³21.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma tela de consulta do status do pedido de vendas.  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void A410Posic(ExpC1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function A410Posic() //cAlias,nReg,nOpcx)
LOCAL bCampo
LOCAL oDlg, oGet
LOCAL nAcols := 0,nOpca := 0
LOCAL cCampos
LOCAL cSituaca := "",lBloq := .F.
LOCAL cPedido
LOCAL cComprador
LOCAL cStatus
LOCAL aSavCols := aClone(aCols)
LOCAL aSavHead := aClone(aHeader)
LOCAL nSavN		:= n
LOCAL oBold

dbSelectArea("SC9")
DBSetOrder(1)
MSSeek(xFilial("SC9")+SC5->C5_NUM,.T.)
If Empty(SC9->C9_APCRED)
	Aviso("Atencao","Este pedido nao possui controle de aprovacao para Credito.",{"Voltar"})
	
	dbSelectArea("SC5")
	Return nOpca
EndIf
_lCredito := .F.
While !SC9->(Eof()) .AND. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_NUM == SC5->C5_NUM
	
	_lCredito 	:= IIF(!SC9->C9_BLCRED=='  ' .And. SC9->C9_BLCRED<>'10', .T., .F.)
	IF _lCredito
		EXIT
	ENDIF
	SC9->(DBSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo SCR sem filtros    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ChkFile("SCR",.F.,"TMP")
cPedido 	:= SC5->C5_NUM
cUsuario 	:= UsrRetName(SC5->C5_USER)
cStatus  	:= IIF(!lCredito,OemToAnsi("Pedido Respondido"),OemToAnsi("Aguardando Liberacao"))
aCols := {}
aHeader := {}
dbSelectArea("TMP")
dbSetOrder(1)
dbSeek(xFilial("SCR")+"AC"+SC5->C5_NUM)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0],Continua,nUsado:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem do aHeader com os campos fixos.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampos := "CR_NIVEL/CR_OBS/CR_DATALIB"
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SCR")
While !EOF() .And. (x3_arquivo == "SCR")
	IF AllTrim(x3_campo)$cCampos
		nUsado++
		AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
		If AllTrim(x3_campo) == "CR_NIVEL"
			AADD(aHeader,{ OemToAnsi("Usuario"),"bCR_NOME", "@",;    //
			15, 0, "","","C","",""} )
			nUsado++
			AADD(aHeader,{ OemToAnsi("Situacao"),"bCR_SITUACA", "@",;    //
			20, 0, "","","C","",""} )
			nUsado++
			AADD(aHeader,{ OemToAnsi("Usuario Lib."),"bCR_NOMELIB", "@",;    //
			15, 0, "","","C","",""} )
			nUsado++
		EndIf
	Endif
	dbSkip()
End
dbSelectArea("TMP")
While	!Eof() .And. CR_FILIAL+CR_TIPO+Alltrim(CR_NUM) == xFilial("SCR")+"AC"+SC5->C5_NUM
	aadd(aCols,Array(nUsado+1))
	nAcols ++
	For nCntFor := 1 To nUsado
		If aHeader[nCntFor][02] == "bCR_NOME"
			aCols[nAcols][nCntFor] := UsrRetName(TMP->CR_USER)
		ElseIf aHeader[nCntFor][02] == "bCR_SITUACA"
			Do Case
				Case TMP->CR_STATUS == "01"
					cSituaca := OemToAnsi("Aguardando") //
				Case TMP->CR_STATUS == "02"
					cSituaca := OemToAnsi("Em Aprovacao") //
				Case TMP->CR_STATUS == "03"
					cSituaca := OemToAnsi("Aprovado")  //
				Case TMP->CR_STATUS == "04"
					cSituaca := OemToAnsi("Bloqueado") //
					lBloq := .T.
				Case TMP->CR_STATUS == "05"
					cSituaca := OemToAnsi("Nivel Liberado ") //
			EndCase
			aCols[nAcols][nCntFor] := cSituaca
		ElseIf aHeader[nCntFor][02] == "bCR_NOMELIB"
			aCols[nAcols][nCntFor] := UsrRetName(TMP->CR_USERLIB)
		ElseIf ( aHeader[nCntFor][10] != "V")
			aCols[nAcols][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		EndIf
	Next nCntFor
	aCols[nAcols][nUsado+1] := .F.
	dbSkip()
EndDo
If Empty(aCols)
	Aviso("Atencao","Este pedido nao possui controle de aprovacao.",{"Voltar"})
	aCols :={}
	aCols := aClone(aSavCols)
	aHeader :={}
	aHeader := aClone(aSavHead)
	dbSelectArea("TMP")
	dbCloseArea("TMP")
	dbSelectArea("SC5")
	Return nOpca
EndIf
If lBloq
	cStatus := OemToAnsi("PEDIDO BLOQUEADO")
EndIf
Continua := .F.
nOpca := 0
@ 109,95 To 400,600 DIALOG oDlg TITLE "Aprovacao de Credito - Pedido de Venda"
@ 15,7 SAY OemToAnsi("Pedido") SIZE 46,9
@ 14,32 GET cPedido  Picture "@"  When .F. SIZE 38,9
@ 15,103 SAY OemToAnsi("Usuario")  SIZE 33,9
@ 14,138 GET cUsuario Picture "@" When .F. SIZE 103,9
@ 132,8 SAY "Situacao :" SIZE 52,9
@ 132,38 SAY cStatus SIZE 120,9
@ 132,205 BUTTON "Fechar" SIZE 35 ,10  ACTION Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED
aCols :={}
aCols := aClone(aSavCols)
aHeader :={}
aHeader := aClone(aSavHead)
n		:= nSavN
dbSelectArea("TMP")
dbCloseArea("TMP")
dbSelectArea("SC5")
Return nOpca
