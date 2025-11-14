#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA070CHK  ºAutor  ³ Marcel Yamamoto    º Data ³  14/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Nao permitir que efetuem baixas antes da ultima baixa      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Cia City de Desenvolvimento                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function FA070CHK

Local _lRet      := .T.
Local _aAreaAtu  := GetArea()
Local _aAreaSE1  := SE1->(GetArea())
Local _aAreaLEB  := LEB->(GetArea())
Local _aAreaLF7  := LF7->(GetArea())

Local  _cPrefixo :=	SE1->E1_PREFIXO
Local  _cNum     :=	SE1->E1_NUM
Local  _cParcela :=	SE1->E1_PARCELA
//Local  _cMsFil   :=	SE1->E1_MSFIL
Local  _dVencRea :=	SE1->E1_VENCREA

// Verifica quando ja foi feito alguma baixa parcial para o titulo, se a baixa que 
// esta sendo feita agora e superior a data da ultima baixa
If dDataBase < SE1->E1_BAIXA
	_lRet	:=	.F.
   	Aviso("Atencao!","Ultima baixa realizada em " + Dtoc(SE1->E1_BAIXA), {"Ok"} )
EndIf

// Verifica se existe alguma parcela com vencimento inferior ao da parcela que esta
// sendo baixada agora.
If _lRet .AND. SE1->E1_CYROTQ <> "S" .AND. SE1->E1_CYROTQ <> "Q" .AND. SE1->E1_CYROTQ <> "D"
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cNum))
		While !SE1->(Eof()) .and. xFilial("SE1") == SE1->E1_FILIAL .and. SE1->E1_PREFIXO == _cPrefixo .and. SE1->E1_NUM == _cNum
			If SE1->E1_VENCREA < _dVencRea .and. SE1->E1_SALDO > 0 .and. _lRet
				_lRet	:=	.F.				
			   	Aviso("Atencao", "Existe parcela em aberto para o contrato " + alltrim(_cNum) + ", com vencimento inferior a parcela que voce esta tentando baixar. Caso isso seja realmente necessario ser efetuado, utilize a rotina de Quitacao!", {"Ok"} )
			EndIf                
			SE1->(DbSkip())
		End
	EndIf	
EndIf           

// Verifica se a parcela esta negociada para quitacao.
// Beraldo 14/10/03
If _lRet .AND. SE1->E1_CYROTQ <> "S" .AND. SE1->E1_CYROTQ <> "Q" .AND. SE1->E1_CYROTQ <> "D"
	LEB->(DbSetOrder(2))
	If dbSeek(xFilial("LEB") + _cNum)
		LF7->(dbSetOrder(2))
		If dbSeek(xFilial("LF7") + _cPrefixo + LEB->LEB_PROPOS + _cParcela)
			If LF7->LF7_QUITAR == "S"
				If !MsgYesNo("ATENÇÃO, esta parcela faz parte de uma Negociação de Quitação. Baixar assim mesmo ? ","Confirmação")	
					_lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

SE1->(RestArea(_aAreaSE1))
LEB->(RestArea(_aAreaLEB))
LF7->(RestArea(_aAreaLF7))
RestArea(_aAreaAtu)

Return(_lRet)	