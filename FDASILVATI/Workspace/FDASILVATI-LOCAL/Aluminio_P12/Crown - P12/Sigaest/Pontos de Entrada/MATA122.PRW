#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 30/10/02

User Function Mata122()        // incluido pelo assistente de conversao do AP6 IDE em 30/10/02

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
  ±±³PROGRAMA  ³ MATA122  ³ ALBERTO             ³ Data ³ 10/08/07       ³±±
  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
  ±±³Descri‡Æo ³ Ponto de entrada executado apos a inclusao/alteracao   ³±±
  ±±³          ³ dos PC utilizado para atualizar o campo C7_CRWUSUL.    ³±±
  ±±³          ³ Esse ponto de entrada foi criado com base no MATA121.  ³±±
  ±±³          ³ O MATA121 e utilizado no pedido de compra e o MATA122  ³±±
  ±±³          ³ na autorizacao de entrega.                             ³±±
  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
  ±±³ Uso      ³ Compras                                                ³±±
  ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_aArea  := GetArea()

DbSelectArea("SC7")
_aAreaSC7  := GetArea()

_cCRWNum := SC7->C7_NUM

If Altera
   DbSelectArea("SC7")
   DbSetOrder(1)
   DbGotop()
   DbSeek(xFilial("SC7")+_cCRWNum)
   Do While !Eof() .and. SC7->C7_NUM == _cCRWNum
      If RecLock("SC7",.F.)
         SC7->C7_CRWUSUL := ""
         MsUnlock()
      Endif
      DbSkip()
   Enddo
Endif

DbSelectArea("SC7")
RestArea(_aAreaSC7)

RestArea(_aArea)

Return() 

