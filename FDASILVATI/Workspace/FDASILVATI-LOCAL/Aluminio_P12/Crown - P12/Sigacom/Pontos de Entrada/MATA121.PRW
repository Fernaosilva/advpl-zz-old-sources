#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 30/10/02

User Function Mata121()        // incluido pelo assistente de conversao do AP6 IDE em 30/10/02

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP6 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC7,NCRWRECNOC7,CCRWNUM")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ MATA121  ³ A.Marion (Paiom)    ³ Data ³ 30/06/00       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Ponto de entrada executado apos a inclusao/alteracao   ³±±
±±³          ³ dos PC utilizado para atualizar o campo C7_CRWUSUL.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compras                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano   ³ 20/05/14³ ch: 296946 novo campo C7_A_COMP              ³±±
±±³Guedes    ³         ³ DADOS DO COMPRADOR(GERADOR DO P.C.)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano   ³ 20/05/14³ ch: 300909 novo campo C7_A_COMP              ³±±
±±³Guedes    ³         ³ DADOS DO COMPRADOR(ALTERACA DO P.C.)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³ 18/12/14³ CHAMADO: 311897 - Ajuste na declaracao da    ³±±
±±³Geraldo   ³         ³ variavel cCrwNum qdo inclusao			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC7")                                                                      
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

cCRWNum := SC7->C7_NUM

If Altera
   DbSelectArea("SC7")
   DbSetOrder(1)
   DbGotop()
   DbSeek(xFilial("SC7")+cCRWNum)
   Do While !Eof() .and. SC7->C7_NUM == cCRWNum
      If RecLock("SC7",.F.)
         SC7->C7_CRWUSUL := ""
         SC7->C7_A_COMP  := Alltrim(UsrRetName(SC7->C7_USER))   // Adriano Guedes 28/08/2014 chamado : 300909 
         MsUnlock()
      Endif
      DbSkip()
   Enddo

//-----------------------------------------------------
// ADRIANO GUEDES EM 20/05/14 CH : 296946
//-----------------------------------------------------
Elseif Inclui // Na inclusao grava o nome do usuario comprador (quem gerou o P.C.)
   DbSelectArea("SC7")
   DbSetOrder(1)
   DbGotop()
   DbSeek(xFilial("SC7")+cCRWNum) //Felipe - 18/12/14 - Ajuste na declaracao da variavel cCrwNum qdo inclusao
   Do While !Eof() .and. SC7->C7_NUM == cCRWNum
      If RecLock("SC7",.F.)
         SC7->C7_A_COMP := Alltrim(UsrRetName(SC7->C7_USER))
         MsUnlock()
      Endif
      DbSkip()
   Enddo
Endif

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return() 