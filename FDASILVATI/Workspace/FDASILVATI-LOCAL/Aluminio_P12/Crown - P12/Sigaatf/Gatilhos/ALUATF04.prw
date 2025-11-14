#include "rwmake.ch"       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³ExecBlock ³ ALUATF04 ³ Autor ³ Marion                ³ Data ³ 28/11/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Este programa altera o a descricao do ativo.                  ³±±
±±³          ³Disparado por gatilho no campo N1_GRUPO seq 003               ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     

User Function ALUATF04()        

Local _cRet := ""   
Local _aArea := GetArea()

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial("SD1") + N1_NFISCAL + N1_NSERIE + N1_FORNEC + N1_LOJA)
Do While !Eof() .and. N1_NFISCAL == SD1->D1_DOC ;
                .and.  N1_NSERIE == SD1->D1_SERIE ; 
                .and. N1_FORNEC == SD1->D1_FORNECE ;
                .and. N1_LOJA == SD1->D1_LOJA
   If Substr(SD1->D1_CBASEAF,1,10) == Alltrim(N1_A_CBASE)
      _cRet :=Alltrim( SD1->D1_CDESCRI)
      Exit
   Endif   
   DbSelectArea("SD1")
   DbSkip()
Enddo   

RestArea(_aArea)

Return(_cRet)