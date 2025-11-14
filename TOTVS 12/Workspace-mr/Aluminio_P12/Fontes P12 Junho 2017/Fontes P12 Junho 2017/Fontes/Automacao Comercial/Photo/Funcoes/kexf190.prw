#Include "FIVEWIN.Ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ KEXF190   ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Forma  de Pagamento                                          ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    					                                ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±³                         ATUALIZACOES SOFRIDAS                             ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Magh Moura  ³16/09/05³003054³Para cliente tipo Conta Corrente nas Baixas ³ ±±
±±³            ³        ³200500³de Titulos (KEXA170 e KEXA172) se o param.  ³ ±±
±±³            ³        ³      ³MV_CONFCLI == S, o A1_COND == E4_CODIGO e   ³ ±±
±±³            ³        ³      ³E4_CORRENT == S, não devera exibir a condi- ³ ±±
±±³            ³        ³      ³cao de pagto setada no A1_COND uma vez que  ³ ±±
±±³            ³        ³      ³nao se baixa um titulo com a cond. pagto    ³ ±±
±±³            ³        ³      ³conta corrente.                             ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function KEXF190()

Local aXCondicoes := {}
Local cCliPadrao := AllTrim(GetMv("MV_ORCLIPD"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega com as condi‡”es gravadas no SE4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SE4")
DbSetOrder(1)
dbSeek(xFilial("SE4"))
While !Eof() .and. SE4->E4_FILIAL == xFilial("SE4")
      If (SE4->E4_CORRENT == "S" .And.	Empty(SA1->A1_DIAFIXO) .And. Empty(SA1->A1_DIAFIX2) .And. Empty(SA1->A1_DIASPRA));
      	.Or. (SE4->E4_CORRENT == "S" .And. SA1->A1_COD = SUBSTR(cCliPadrao,1,6));
      	.OR. (FunName()$ "KEXA172|KEXA170" .AND. SE4->E4_CORRENT == "S" .AND. GETMV("MV_CONFCLI") == "S" .AND. SA1->A1_COND == SE4->E4_CODIGO)      	
         DbSkip()
         Loop
      Endif   
	  Aadd(aXCondicoes ,SE4->E4_CODIGO + " - " + SubStr(SE4->E4_DESCRI, 1, 20 ))
	  dbSkip()
EndDo

Return(aXCondicoes)
