#Include "Protheus.ch"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Pls710to811³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina que copia SXs do PLS para o SIGAADV                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pls710to811()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Esta rotina atualiza os SXs do PLS que foram separados pela funcao PLSDELSX.
/*/

Main Function Pls710to811
Local nI
Local aEmp := GetEmp()
For nI := 1 to Len(aEmp)
   ConOut("Processando empresa "+aEmp[nI,1]+"/"+aEmp[nI,2]+" "+aEmp[nI,3])
   Atu710to811(aEmp[nI,1],aEmp[nI,2])
Next
MSGSTOP("Finalizado.")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GetEmp()   ³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array com empresas do sigamat.emp                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GetEmo()                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetEmp()
Local aEmp := {}
DbUseArea(.t.,"DBFCDX",RetStartPath()+"\SIGAMAT.EMP","SIGAMAT",.F.,.F.)

SIGAMAT->(DbGoTop())
While !Eof()
   If !SIGAMAT->(Deleted()) .and. aScan(aEmp,{|x|x[1]==SIGAMAT->M0_CODIGO}) == 0
      aadd(aEmp,{SIGAMAT->M0_CODIGO,SIGAMAT->M0_CODFIL,SIGAMAT->M0_NOME})
   EndIf   
   SIGAMAT->(DbSkip())
EndDo
SIGAMAT->(DbCloseArea())

Return aEmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Atu710to811³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina chamada pela funcao PLS710TO811 que atualiza SIGAADV ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Atu710to811()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Atu710to811(cEmp,cFil)
Local nI,nJ
Local aArq := {}
Default cEmp := "99"
Default cFil := "01"

RpcSetEnv( cEmp, cFil,,,'PLS',, )

aadd(aArq,{"SIX",1,"INDICE+ORDEM"})
aadd(aArq,{"SX1",1,"X1_GRUPO+X1_ORDEM"})
aadd(aArq,{"SX2",1,"X2_CHAVE"})
aadd(aArq,{"SX3",2,"X3_CAMPO"})
aadd(aArq,{"SX6",1,"X6_FIL+X6_VAR"})
aadd(aArq,{"SX7",1,"X7_CAMPO+X7_SEQUENC"})
aadd(aArq,{"SXA",1,"XA_ALIAS+XA_ORDEM"})
aadd(aArq,{"SXB",1,"XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA"})

For nI := 1 to Len(aArq)
   cArq1 := aArq[nI,1]
   cArq2 := "\SXPLS\"+aArq[nI,1]+cEmp+"0"
   ConOut(cArq1)
   DbSelectArea(cArq1)
   DbSetOrder(aArq[nI,2])
   DbUseArea(.t.,"DBFCDX",cArq2,"PLS",.F.,.F.)
   DbSelectArea("PLS")
   While !PLS->(Eof())
      cInd := aArq[nI,3]
      cInd := &cInd
      DbSelectArea(cArq1)
      If !DbSeek(cInd)
         RecLock(cArq1,.t.)
      Else
         RecLock(cArq1,.f.)
      EndIf   
      aCampos := DbStruct()
      For nJ := 1 to Len(aCampos)
         nPos := PLS->(FieldPos(aCampos[nJ,1]))
         If nPos # 0
            xVal := PLS->(FieldGet(nPos))
            nPos := (cArq1)->(FieldPos(aCampos[nJ,1]))
            FieldPut(nPos,xVal)
         EndIf
      Next
      If SubStr(aArq[nI,1],1,3) == "SIX"
         REPLACE SHOWPESQ WITH "S"
      ElseIf SubStr(aArq[nI,1],1,3) == "SX1"
         REPLACE X1_PYME  WITH "S"
      ElseIf SubStr(aArq[nI,1],1,3) == "SX2"
         REPLACE X2_PYME  WITH "S"
      ElseIf SubStr(aArq[nI,1],1,3) == "SX3"
         REPLACE X3_PYME  WITH "S"
      ElseIf SubStr(aArq[nI,1],1,3) == "SX6"
         REPLACE X6_PYME  WITH "S"
      ElseIf SubStr(aArq[nI,1],1,3) == "SX7"
      ElseIf SubStr(aArq[nI,1],1,3) == "SXA"
      ElseIf SubStr(aArq[nI,1],1,3) == "SXB"
      EndIf
      MsUnlock()
      DbSelectArea("PLS")
      PLS->(DbSkip())
   EndDo
   PLS->(DbCloseArea())
Next
RESET ENVIRONMENT
DbCloseAll()
TCQUIT()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetStartPat³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna path do sigaadv                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³RetStartPath()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetStartPath()
Local cStartPath := AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))
If SubStr(cStartPath,Len(cStartPath),1) == "\"
	cStartPath := SubStr(cStartPath,1,Len(cStartPath)-1)
EndIf

Return cStartPath