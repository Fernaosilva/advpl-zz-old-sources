#include "protheus.CH"
#include "colors.CH"

User Function HSALTDLD()
Local oHSDataLD
 
 @ 015, 150 Say "Data Desp" PIXEL COLOR CLR_BLUE OF oDlg
 @ 015, 180 MSGet oHSDataLD Var dHSDataLD Picture "@D" Valid FS_VldDLD() PIXEL COLOR CLR_BLACK OF oDlg
 
Return(Nil)

Static Function FS_VldDLD()
 Local lRet := .T.
 
 If     dHSDataLD < GAD->GAD_DATATE
  MsgStop("Data das despesas não pode ser menor que a data do atendimento " + DToC(GAD->GAD_DATATE), "Atenção")
  lRet := .F.
 ElseIf !Empty(GAD->GAD_DATALT) .And. dHSDataLD > GAD->GAD_DATALT
  MsgStop("Data das despesas não pode ser maior que a data da alta " + DToC(GAD->GAD_DATALT), "Atenção")
  lRet := .F.
 ElseIf dHSDataLD > dDataBase
  MsgStop("Data das despesas não pode ser maior que a data basse do sistema " + DToC(dDataBase), "Atenção")
  lRet := .F.
 EndIf
Return(lRet)