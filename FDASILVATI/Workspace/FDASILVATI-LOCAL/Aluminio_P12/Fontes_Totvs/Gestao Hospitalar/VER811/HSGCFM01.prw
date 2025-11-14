#INCLUDE "TOPCONN.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ HSCFGM01 ³ Autor ³ Claudio Muchiutti     ³ Data ³ 07/06/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ P.E. para execucao do Programa de emissao de etiquetas     ³±±
±±³          ³ de Atendimento.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Emissao de Etiquetas                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function HSGCFM01()

If GAD->GAD_ATENDI == "0"  // indica que e uma Internacao
  // Verifica se a INTERNACAO e ou nao Particulcar
  DbSelectArea("GA9")
  Dbseek(xFilial("GA9")+GAD->GAD_CODCON)
  If GA9->GA9_TIPCON=="1" // indica que e PATICULAR
     MsgStop("Esta Internacao nao necessita de  GUIA !!") // indica que e PATICULAR
  Else
     DbSelectArea("GC9")
     RecLock("GC9",.T.)
     GC9->GC9_FILIAL   := xFilial("GC9")
     GC9->GC9_NRGUIA   := GetSx8Num("GC9","GC9_NRGUIA")
     GC9->GC9_REGATE   := GAD->GAD_REGATE
     GC9->GC9_GUIGAD   := GAD->GAD_NRGUIA
     GC9->GC9_DATSOL   := GAD->GAD_DATATE
     GC9->GC9_CODCON   := GAD->GAD_CODCON
     GC9->GC9_CODPAC   := GAD->GAD_REGGER
     GC9->GC9_STATUS   := "0" // Status.................->0 = Pendente
     GC9->GC9_TIPO     := "1" // Tipo de Atendimento....->1 = Internacao
     MsUnlock()
  EndIf    
EndIf 

SetPrvt("cPerg,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")        

   Define MsDialog oDlgpedebreque TITLE "Emissão de Etiquetas" From 0,0 TO 170,450 Pixel
   Define sButton From 015, 180 Type 1 Action {|| nOpcaP := .T., oDlgpedebreque:end()} Enable
   Define sButton From 035, 180 Type 2 Action {|| nOpcaP := .F., oDlgpedebreque:end()} Enable
   @ 015, 012 Say OemToAnsi("Deseja emitir etiqueta desse Atendimento ? ") Size 100, 009 OF oDlgpedebreque PIXEL COLOR CLR_RED					
   Activate MsDialog oDlgpedebreque Centered //ON INIT (EnchoiceBar(oDlg,{|| oDlg:End(),nOpcaP := 1},{|| oDlg:End() }))
   If nOpcaP == .T.
    Execblock("ETIQATE")
    Return
   Else
    MsgStop("não será impressa a etiqueta.")
    Return
   EndIf 
Return