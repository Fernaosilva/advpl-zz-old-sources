#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

User Function Lp58801()        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP6 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CRWALIAS,CRWORDER,CRWRECNO,CCORDERSF1,CCRECNOSF1,NRET")
SetPrvt("CNUM,CPREFX,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³ LP58801  ³ Autor ³ Pedro (SigaCampinas)  ³ Data ³14.12.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de Compensacao do Contas a Pagar                  ³±±
±±³          ³ Este programa verifica se a NF que gerou o NCC e Formulario³±±
±±³          ³ proprio "S" ou "N". Se "S"im nao contabiliza, porque ja foi³±±
±±³          ³ contabilizado pela geracao da NF de Entrada, se "N"ao  con-³±±
±±³          ³ tabiliza porque a NF de Devolucao do Cliente ainda nao con-³±±
±±³          ³ tabilizou esta compensacao.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ExecBlock acionado no lancamento padrao 588-01, retornando ³±±
±±³          ³ SE1->E1_VALOR quando .T. e 0 quando .F.                    ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva Areas                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CRWAlias := Alias()
CRWOrder := IndexOrd()
CRWRecno := Recno()

DbSelectArea("SF1")
CCOrderSF1 := IndexOrd()
CCRecnoSF1 := Recno()

nRet := SE5->E5_VALOR

cNum   := SubStr(SE5->E5_DOCUMEN,4,6)
cPrefx := SubStr(SE5->E5_DOCUMEN,1,3)

If DbSeek(xFilial("SF1")+cNUM+cPrefx+SE5->E5_CLIFOR+SE5->E5_LOJA)

   If SF1->F1_TIPO == "D" .and. SF1->F1_FORMUL == "S"
      nRet := 0
   EndIf

EndIf

DbSelectArea("SF1")
DbSetOrder(CCOrderSF1)
DbGoTo(CCRecnoSF1)

DbSelectArea(CRWAlias)
DbSetOrder(CRWOrder)
DbGoTo(CRWRecno)

// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==> __Return(nRet)
Return(nRet)        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

