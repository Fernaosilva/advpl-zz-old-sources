#include "rwmake.ch" 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³CBMT250GREST º Autor ³ Anderson Rodrigues º Data ³Tue  23/01/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Deleta registro na CB0 no Estorno apontamento - Mata250     	 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAACD                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CBMT250GREST()
Local nQtdOk := 0
Local nQtdErr:= 0
Local aOKs   := {}
Local lErro  := .f.
Local nX

If !SuperGetMV("MV_CBPE011",.F.,.F.)
	Return .t.
EndIf

If Type("l250AUTO") == "L" .and. l250AUTO // ---> Executa somente se for Protheus 
	Return .t.
EndIf

If !GetMV("MV_IMPIPOP") $ "1|2" 
   Return .t.
Endif

CB0->(DbSetOrder(7))
If ! CB0->(DbSeek(xFilial("CB0")+Alltrim(SD3->D3_OP)))
   Return .t.
Endif
				
While ! CB0->(EOF()) .and. CB0->(CB0_FILIAL+CB0_OP == xFilial("CB0")+Alltrim(SD3->D3_OP))
   If nQtdErr >= SD3->D3_QUANT .OR. nQtdOk >= SD3->D3_QUANT
      Exit
   Endif   
   If CB0->CB0_CODPRO # SD3->D3_COD
      CB0->(DbSkip())
      Loop
   Endif
   If CB0->CB0_NUMSEQ # SD3->D3_NUMSEQ
      CB0->(DbSkip())
      Loop
   Endif
   If ! Empty(CB0->CB0_LOCALI)
      lErro:=.t.      
      AutoGrLog("Etiqueta "+CB0->CB0_CODETI+" ja enderecada  - "+CB0->CB0_LOCALI)
   Endif
   If ! Empty(CB0->CB0_NFSAI+CB0->CB0_SERIES)
      lErro:=.t.
	   AutoGrLog("Etiqueta "+CB0->CB0_CODETI+" possui nota de saida - "+CB0->CB0_NFSAI+'-'+CB0->CB0_SERIES  )
	Endif
	If !lErro
	   aadd(aOKs,CB0->(RECNO()))	   
	Endif
	CB0->(DbSkip())
Enddo

If lErro
   MostraErro()			
   Return .f.
EndIf
		
If !Empty(aOKs)
   For nX:= 1 to Len(aOKs)
      CB0->(DbGoto(aOKs[nX]))
      Reclock("CB0",.F.)
 	   CB0->(DbDelete())
	   CB0->(MsUnlock())
	Next
Endif
Return .t.
