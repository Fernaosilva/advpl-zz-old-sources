#INCLUDE "Protheus.Ch"
#INCLUDE "GCPA015.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA015 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de envio para pedido manual (Atualizacao do vinculo   º±±
±±º          ³ das solicitacoes de compra envolvidas)                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GCPA015( cAlias1, nRecNo, nOpcX )

Local aAreaAtu:= GetArea()
Local cCodEdt:= CO1->CO1_CODEDT 
Local cNumPro:= CO1->CO1_NUMPRO 
Local nX
Local aVetor	:= {}
Local aSolCmp	:= {}

dbSelectArea("SC1")
dbSetOrder(8)
dbSeek(xFilial("SC1") + cCodEdt + cNumPro)

While !Eof() .And. SC1->C1_CODED == cCodEdt .And. SC1->C1_NUMPR == cNumPro
	aVetor:= {}
	aAdd(aVetor, SC1->(RecNo()) )
	aAdd(aVetor, AllTrim(SC1->C1_NUM) )
	aAdd(aVetor, AllTrim(SC1->C1_ITEM) )
	aAdd(aVetor, AllTrim(SC1->C1_PRODUTO) )
	aAdd(aVetor, AllTrim(SC1->C1_DESCRI) )
	aAdd(aSolCmp, aVetor)
	
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do texto de historico								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDesc:= ""

For nX:= 1 To Len(aSolCmp)
	If Empty(cDesc)
		cDesc+= STR0001 //"Solicitações de compra:"
		cDesc+= chr(13) + chr(10)
	EndIf
	cDesc+= chr(13) + chr(10)
	cDesc+= STR0002 + aSolCmp[nX][2] + chr(13) + chr(10) //"Numero da SC: "
	cDesc+= STR0003 + aSolCmp[nX][3] + chr(13) + chr(10) //"Item da SC: "
	cDesc+= STR0004 + aSolCmp[nX][4] + " - " + aSolCmp[nX][5] + chr(13) + chr(10)//"Produto: "
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desvincula as solicitacoes de compra				 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= 1 To Len(aSolCmp)
	dbGoTo(aSolCmp[nX][1])
	RecLock("SC1",.F.)
	SC1->C1_CODED:= ''
	SC1->C1_NUMPR:= ''
	SC1->C1_TPSC:= '1'
	SC1->C1_APROV:= ''
	MsUnlock()	
Next nX

SC1->(dbCloseArea())

RestArea(aAreaAtu)

Return({.T.,cDesc})



