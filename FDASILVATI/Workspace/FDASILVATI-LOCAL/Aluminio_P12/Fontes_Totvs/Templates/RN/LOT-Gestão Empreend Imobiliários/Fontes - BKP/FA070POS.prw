#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA070POS  ºAutor  ³ Marcel Yamamoto    º Data ³  16/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada, para carrega o valor da Multa, Juros e   º±±
±±º          ³ e CM Atrazo, em caso de atraso.                            º±±
±±º          ³ A taxa da multa estah no cadastro de vendas                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRotina    ³ FINA070 - Baixas a Receber                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cia City de Desenvolvimento                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function FA070POS

Local  _aArea		:=	GetArea()
//Local  _cPrefixo	:=	SE1->E1_PREFIXO
Local  _cNum	  	:=	SE1->E1_NUM
Local  _cMsFil		:=	SE1->E1_MSFIL
//Local  _nQtDias		:=	0
Local  _nValor		:=	(SE1->E1_SALDO + SE1->E1_SDACRES)
Local  _lCM			:=	.F.
Local  _nCMAc	:=	0
Local  _nValAcum	:=	0
Local  _aRetorno    := {}
Public _nTotAcum	:=	0

aAdd(_aRetorno,{0,0,0})                                    

// Evita que esse PE seja executado quando a baixa e proveniente de uma QUITACAO,
// pois os valores de multa, juros e CM ja foram negociadas previamente.
if SE1->E1_CYROTQ = "S"
	_nTotAcum := SE1->E1_CYCMATR
	Return(_aRetorno)
EndIf

// Evita que esse PE seja executado quando a baixa e proveniente de uma DISTRATO,
// pois os valores de multa, juros e CM nao devem ser aplicados.
if SE1->E1_CYROTQ = "D"
	nMulta	:= 0
	nJuros	:= 0
	nValRec := SE1->E1_SALDO+SE1->E1_SDACRES
	Return(_aRetorno)
EndIf

_aRetorno    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo de Juros Diarios ( Taxa de Permanencia )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(SE1->E1_BAIXA)  				// Parcela em Aberto
	If dDataBase > SE1->E1_VENCREA 		// Atrasada
		_nDias	:= dDataBase - SE1->E1_VENCTO
		_nFator	:=	( _nDias * SE1->E1_PORCJUR ) /100
		nJuros	:=	_nValor * _nFator
	Else	 							// Antes do Vencimento
		nJuros 	:= 0
	Endif
Else
	nJuros	:=	0
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Calculo da Multa    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If dDataBase > SE1->E1_VENCREA .and. SE1->E1_CYFLPEN <> "S"  // Flag de Multas.
	
	dbSelectArea("LEB")			// Cadastro de Contratos
	dbSetOrder(2)
	dbSeek(_cMsFil + _cNum)
	nMulta	:=	 _nValor * ( LEB->LEB_MULTA / 100 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CM por Atrazo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If (dDataBase - SE1->E1_VENCREA) >= 30
		dbSelectArea("LF8")			// Cadastro de Parcelas da Proposta
		LF8->(DbSetOrder(2))
		LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS+SE1->E1_CYTIPO))
		
		dbSelectArea("AAD")			// Cadastro de Indices
		dbSetOrder(1)
		dbSeek(xFilial("AAD") + LF8->LF8_INDICE)
		
		If !Empty(AAD->AAD_CYINDA)	.And. AAD->AAD_CYPERI > 1	//	Indice Acumulado e Periodicidade.
			_nCMAc	:=	_nValor + nMulta + nJuros
			_lCM 			:=	.T.
		
			If SE1->E1_CYDTCOR	>	SE1->E1_VENCTO  // Considerar base para correcao proporcional da ultima correcao ou data vencimento
				dbSelectArea("AAE")		// Cadastro de Taxas dos Indices
				dbSetOrder(1)
				dbSeek(xFilial("AAE") + AAD->AAD_CYINDA + Dtos(LastDay(SE1->E1_CYDTCOR)+1),.T. )	// Data Ultima Correcao
			Else
				dbSelectArea("AAE")		// Cadastro de Taxas dos Indices
				dbSetOrder(1)
				dbSeek(xFilial("AAE") + AAD->AAD_CYINDA + Dtos(LastDay(SE1->E1_VENCREA)) )
			EndIf
   	
		
			If Month(SE1->E1_VENCREA) == Month(dDataBase) .And. Year(SE1->E1_VENCREA) == Year(SE1->E1_VENCREA)	// Verifica se o mes da baixa eh igual a data base
				_nCMAc	:=	0
				_lCM		:=	.F.
			Else 
				Do While AAE->AAE_CODIND == AAD->AAD_CYINDA .AND. AAE->AAE_DATA <= dDatabase .AND. !AAE->(Eof())                                                         
					If _nCMAc == _nValor + nMulta + nJuros
						
						_nValAcum	:=	_nCMAc * ( AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1) /100 )
						_nCMAc	+= _nValAcum
						_nTotAcum	+=	_nValAcum
					Else
						_nValAcum	:= _nCMAc * ( AAE->AAE_INDICE * Iif(AAE->AAE_SINAL == "2", -1, 1) /100 )
						_nTotAcum	+=	_nValAcum
						_nCMAc	+= _nValAcum
					EndIf
					AAE->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

// Beraldo - 03/09/03
_aRetorno := {}
aAdd(_aRetorno,{nMulta,nJuros,_nTotAcum})
// ------------

nMulta	:=		nMulta + _nTotAcum

RestArea(_aArea)              

//Return  // Beraldo - 03/09/03


Return(_aRetorno)
