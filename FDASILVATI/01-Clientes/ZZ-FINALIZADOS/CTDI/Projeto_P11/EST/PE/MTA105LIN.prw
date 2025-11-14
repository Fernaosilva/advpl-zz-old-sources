#Include 'Protheus.ch'

/****************************************************************************************************** 
|*Validação na requisição ao armazém para analisar se o estoque disponivel é suficiente               *
|*para atender a requição.                                                                            *
|*Caso a quantidade seja inferior a solicitada o sistema bloqueará a continuidade da requisição e     *
|*retornará a quantidade disponivél no estoque no momento da requisição;                              *
|*                                                                                                    *
|*Autor: Fernando Silva FDA SILVA TI                                                                  *
|*Data: 15/08/2017                                                                                    *
|*Celular: 19 99115-9970                                                                              *
|*Skype: fernaosilva1                                                                                 *
|******************************************************************************************************/

User Function MTA105LIN()
Local lRet 		:= .T.
Local aAreaSCP 	:= SCP->(GetArea())
Local nProd 	:= GDFieldPos("CP_PRODUTO")
Local nLocal	:= GDfieldPos("CP_LOCAL")
Local nQtd		:= aCols[n,GDfieldPos("CP_QUANT")]
Local nQtdSld	:= 0

//ALERT ("ATÉ AQUI NOS AJUDOU O SENHOR!")
IF !EMPTY(aCols[n,nProd]) 
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbSeek(xFilial("SB2")+aCols[ n , nProd ]+aCols[ n , nLocal ])
		nQtdSld 	:= SB2->B2_QATU
					
// Validação da quantidade da requisição e a quantidade disponivel no armazém selecionado	
	If aCols[n,nLocal] == "IM"
		lRet=.F.
		MsgAlert("O Armazém IM é bloqueado para requisições.")
	ElseIf (nQtd)> nQtdSld
		lRet=.F.
		MsgAlert("NÃO SERÁ POSSIVEL PROSSEGUIR, PRODUTO:" + aCols[ n , nProd ] + " SEM SALDO PARA ATENDER A REQUISIÇÃO!")
		MsgAlert("O SALDO DISPONIVEL NO ARMAZÉM SELECIONADO É: " + STR(nQtdSld))
	ENDIF
ENDIF
Return (lRet)