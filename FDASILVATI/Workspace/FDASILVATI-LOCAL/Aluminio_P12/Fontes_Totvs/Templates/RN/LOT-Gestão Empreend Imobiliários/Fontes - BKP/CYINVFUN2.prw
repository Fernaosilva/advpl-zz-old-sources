#include "protheus.ch"

Template Function GetMemo(xMemo)
Local oDlg, oMemo, cMemo := space(1000)
cMemo := trim(xMemo) + space(1000 - len(trim(xMemo)))
DEFINE MSDIALOG oDlg FROM 0,0 TO 400,330 PIXEL TITLE "Descricao das Despesas"
oMemo := tMultiget():New(10,07,{|u|if(Pcount()>0,cMemo:=u,cMemo)},oDlg,150,170,,.T.,,,,.T.)
@ 185,132 BUTTON oBtn PROMPT "OK" OF oDlg PIXEL ACTION oDlg:End()
ACTIVATE MSDIALOG oDlg CENTERED

Return cMemo