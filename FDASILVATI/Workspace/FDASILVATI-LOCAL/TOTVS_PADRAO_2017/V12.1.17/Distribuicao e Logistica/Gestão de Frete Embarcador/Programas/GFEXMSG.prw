#include "PROTHEUS.CH" 

#DEFINE MAXHELP      40

Function GFEHelp(cProblema,cSolucao,cTitle)
Local aSolucao  := {}
Local nLines    := 0
Local nCnt      := 0
Default cTitle := "SIGAGFE"

   If Empty(cSolucao)
      Help( ,1,cTitle,,cProblema,1,0)
   Else
      nLines := MlCount(cSolucao, MAXHELP)
      For nCnt := 1 To nLines
         AAdd(aSolucao, MemoLine(cSolucao, MAXHELP, nCnt))
         //O máximo de linhas possíveis é 5
         If nCnt == 5
            Exit 
         EndIf
      Next nCnt
      //Help - Ajuda para o campo ( [ uPar1 ] [ uPar2 ] [ cCampo ] [ cNome ] [ cMensagem ] [ nLinha1 ] [ nColuna ] [ lPop ] [ uPar9 ] [ uPar10 ] [ uPar11 ] [ lGravaLog ][aSoluc] )
      Help(,1,cTitle,,cProblema,1,0,,,,,,aSolucao)
      //ShowHelpDlg(cTitle,aProblema,Len(aProblema),aSolucao,Len(aSolucao))
   EndIf
Return Nil
