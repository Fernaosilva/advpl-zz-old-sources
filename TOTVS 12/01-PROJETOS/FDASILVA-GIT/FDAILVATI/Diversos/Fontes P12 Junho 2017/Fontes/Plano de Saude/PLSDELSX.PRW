#Include "Protheus.ch"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsDelSx  ³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina para deletar todos os SXs referente ao PLS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PlsDelSx()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Main Function PlsDelSx
Local nI
Local aEmp := GetEmp()
For nI := 1 to Len(aEmp)
   ConOut("Processando empresa "+aEmp[nI,1]+"/"+aEmp[nI,2]+" "+aEmp[nI,3])
   DelSx(aEmp[nI,1],aEmp[nI,2])
Next
MSGSTOP("Finalizado.")
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DelSx()    ³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina chamada pela funcao PLSDELSX que deleta os SXs do PLS³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DelSx()                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DelSx(cEmp,cFil)
Local aDel := {}
Local cArq := ""
Default cEmp := "99"
Default cFil := "01"
RpcSetEnv( cEmp, cFil,,,'PLS',, )
AtuCpoErp()
MakeDir("\SXPLS")
conout("Deletando SXB")
DbSelectArea("SXB")
SET FILTER TO (substr(XB_ALIAS,1,1) == "B" .and. ! AllTrim(XB_ALIAS) $ "B00,B01,B02,B03,B04,B05,B06,B07,B08,B09,B10,B11,B12,B13,B14,B15,B16,B17,B18,B19,B1Q,B1q,B1R,B1S,BA1,BC1,BC2,BC3,BC4,BC5,BC6,BC7,BCO,BF1,BM2,BM5,BMS,BOX")
GO TOP
WHILE !EOF()
   AADD(aDel,XB_ALIAS)
   SKIP
ENDDO
SET FILTER TO
GO TOP
cArq := "\SXPLS\SXB"+cEmp+"0"
Copy To &cArq For XB_ALIAS="B" .and. ! AllTrim(XB_ALIAS) $ "B00,B01,B02,B03,B04,B05,B06,B07,B08,B09,B10,B11,B12,B13,B14,B15,B16,B17,B18,B19,B1Q,B1q,B1R,B1S,BA1,BC1,BC2,BC3,BC4,BC5,BC6,BC7,BCO,BF1,BM2,BM5,BMS,BOX"
GO TOP
WHILE !EOF()
   If aScan(aDel,XB_ALIAS) > 0
      RecLock("SXB")
      DELE RECO RECNO()
      SXB->(DbUnlock())
   ELSE   
      SKIP
   EndIf
ENDDO
conout("Deletando SX1")
DbSelectArea("SX1")
cArq := "\SXPLS\SX1"+cEmp+"0"
Copy To &cArq For ! (X1_GRUPO # "PL")
GO TOP
WHILE !Eof()
   IF X1_GRUPO = "PL"
      RecLock("SX1")
      DELE RECO RECNO()
      SX1->(DbUnlock())
   ELSE
      SKIP
   ENDIF
EndDo
conout("Deletando Sindex")
DbSelectArea("SIX")
cArq := "\SXPLS\SIX"+cEmp+"0"
Copy To &cArq For ! (INDICE # "B")
DBGOOP()
WHILE !Eof()
   IF INDICE = "B"
      RecLock("SIX")
      DELE RECO RECNO()
      SIX->(DbUnlock())
   ELSE
      SKIP
   ENDIF
EndDo
conout("Deletando SX2")
DbSelectArea("SX2")
cArq := "\SXPLS\SX2"+cEmp+"0"
Copy To &cArq For ! (X2_CHAVE # "B")
GO TOP
WHILE !Eof()
   IF X2_CHAVE = "B"
      RecLock("SX2")
      DELE RECO RECNO()
      SX2->(DbUnlock())
   ELSE
      SKIP
   ENDIF
EndDo
conout("Deletando SX3")
DbSelectArea("SX3")
cArq := "\SXPLS\SX3"+cEmp+"0"
Copy To &cArq For !(X3_ARQUIVO # "B")
GO TOP
WHILE !Eof()
   IF X3_ARQUIVO = "B"
      RecLock("SX3")
      DELE RECO RECNO()
      SX3->(DbUnlock())
   ELSE   
      SKIP
   ENDIF
EndDo
conout("Deletando SX6")
DbSelectArea("SX6")
cArq := "\SXPLS\SX6"+cEmp+"0"
Copy To &cArq For !(X6_VAR # "MV_PL")
GO TOP
WHILE !Eof()
   IF X6_VAR = "MV_PL"
      RecLock("SX6")
      DELE RECO RECNO()
      SX6->(DbUnlock())
   ELSE   
      SKIP
   ENDIF
EndDo
conout("Deletando SX7")
DbSelectArea("SX7")
cArq := "\SXPLS\SX7"+cEmp+"0"
Copy To &cArq For X7_CAMPO = "B" .AND. SUBSTR(X7_CAMPO,4,1) == "_"
GO TOP
WHILE !Eof()
   IF X7_CAMPO = "B" .AND. SUBSTR(X7_CAMPO,4,1) == "_"
      RecLock("SX7")
      DELE RECO RECNO()
      SX7->(DbUnlock())
   ELSE   
      SKIP
   ENDIF
EndDo
conout("Deletando SXA")
DbSelectArea("SXA")
cArq := "\SXPLS\SXA"+cEmp+"0"
Copy To &cArq For !(XA_ALIAS # "B")
GO TOP
WHILE !Eof()
   IF XA_ALIAS = "B"
      RecLock("SXA")
      DELE RECO RECNO()
      SXA->(DbUnlock())
   ELSE   
      SKIP
   ENDIF
EndDo
ConOut("Finalizado.")
RESET ENVIRONMENT
DbCloseAll()
TCQUIT()
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuCpoErp()³ Autor ³ Eduardo Motta         ³ Data ³ 26.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza campos do PLS em alias do ERP com X3_PROPRI := 'U' ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AtuCpoErp()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuCpoErp()
Local aCampos := {}
Local nI
SX3->(DbSetOrder(2))
aadd(aCampos,"E1_MESBASE")
aadd(aCampos,"E1_ANOBASE")
aadd(aCampos,"E1_PLNUCOB")
aadd(aCampos,"E1_CODINT ")
aadd(aCampos,"E1_CODEMP ")
aadd(aCampos,"E1_TIPREG ")
aadd(aCampos,"E1_MATRIC ")
aadd(aCampos,"E1_PLCOEMP")
aadd(aCampos,"E1_PLTPCOE")
aadd(aCampos,"E1_CONEMP ")
aadd(aCampos,"E1_VERCON ")
aadd(aCampos,"E1_SUBCON ")
aadd(aCampos,"E1_VERSUB ")
aadd(aCampos,"E1_PLLOTE ")
aadd(aCampos,"E1_PLOPELT")
aadd(aCampos,"E1_CODRDA ")
aadd(aCampos,"E1_NUMCON ")
aadd(aCampos,"E2_ANOBASE")
aadd(aCampos,"E2_MESBASE")
aadd(aCampos,"E2_PLLOTE ")
aadd(aCampos,"E2_CODRDA ")
aadd(aCampos,"E2_PLNUCOB")
aadd(aCampos,"E2_CODINT ")
aadd(aCampos,"E2_CODEMP ")
aadd(aCampos,"E2_MATRIC ")
aadd(aCampos,"E2_TIPREG ")
aadd(aCampos,"E2_CONEMP ")
aadd(aCampos,"E2_VERCON ")
aadd(aCampos,"E2_SUBCON ")
aadd(aCampos,"E2_VERSUB ")
aadd(aCampos,"E2_PLOPELT")
aadd(aCampos,"E3_PREFIXO")
aadd(aCampos,"E3_PARCELA")
aadd(aCampos,"E3_TIPO   ")
aadd(aCampos,"E3_PRESE2 ")
aadd(aCampos,"E3_NUMSE2 ")
aadd(aCampos,"E3_PARSE2 ")
aadd(aCampos,"E3_TIPSE2 ")

For nI := 1 to Len(aCampos)
   If SX3->(DbSeek(aCampos[nI]))
      RecLock("SX3")
      SX3->X3_PROPRI := "U"
      SX3->(DbUnlock())
   EndIf   
Next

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

