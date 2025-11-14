#include "rwmake.ch"

User Function CLP66007()

SetPrvt("_NAREA,_NINDEX,_NRECNO,_NVALOR,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CLP66007  ³AUTOR: ³Carlos Eduardo         ³DATA: ³ 23/09/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Lancamento Padrao 660/07                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Efetua o lancamento na conta fornecedor pelo valor liquido ³±±  
±±³          ³ quando houver incidencia de IRRF ou INSS 				  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - CEMA AMAZONIA                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ewerton        ³03/07/02³Conversão para AP6.                           ³±±
±±³Marion         ³17/07/07³Projeto CEMA       	  						  ³±±  
±±³ Allan Bonfim  ³18/11/09³Descontar o ISS, INSS, IRRF do total          ³±±
±±³               ³        ³EMPRESA - CEMA AMAZONIA                       ³±±
±±³Cristiane      ³24/05/11³Acrescentei o TES 398						  ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_nArea  := Select()
_nIndex := IndexOrd()
_nRecno := Recno()
_nValor := 0

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA)

DbSelectArea("SE2")
DbSetOrder(6)
DbSeek(xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_SERIE + SF1->F1_DOC)

DbSelectArea("SED")
DbSetOrder(1)
DbSeek(xFilial("SED") + SE2->E2_NATUREZ)

If (SED->ED_CALCINS == "S") .or. (SED->ED_CALCIRF == "S") // Trata
	   // a contabilizacao do IRRF ou INSS - Carlos 23/09/99
	_nValor := (SF1->F1_VALBRUT-(SF1->F1_IRRF+SF1->F1_VALINSS+;
				   SF1->F1_DESCONT))
EndIf          

*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//IF ((SM0->M0_CODIGO="02".AND.SM0->M0_CODFIL="02") .AND. SD1->D1_TES="155") 
IF ((SM0->M0_CODIGO="01".AND.SM0->M0_CODFIL="03") .AND. SD1->D1_TES="155")
*-------------------------------------------*
    // Cristiane - contabilizar o pis, cofins e csll 23/08/05
    _nValor := (SF1->F1_VALBRUT-(SF1->F1_IRRF+SF1->F1_VALINSS+;
				   SF1->F1_DESCONT+SF1->F1_VALPIS+SF1->F1_VALCSLL+SF1->F1_VALCOFI))
ENDIF

/*-------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 18/11/2009                      *
*  Alterado por Cristiane    - 24/05/2011                      *
*--------------------------------------------------------------*/
IF SM0->M0_CODIGO+SM0->M0_CODFIL="0101" .AND. SD1->D1_TES$"328/376/398"
	_nValor := SF1->F1_VALBRUT - SF1->F1_ISS - SF1->F1_IRRF - SF1->F1_INSS
ENDIF                                                 

/*-------------------------------------------------------------*/

dbSelectArea(Alias(_nArea))
dbSetOrder(_nIndex)
Go _nRecno

Return(_nValor)