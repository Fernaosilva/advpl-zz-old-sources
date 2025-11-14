#INCLUDE "CALA01F.ch"
#include "rwmake.ch"

/*
CALA01F.PRW
Cadastramento da Ficha Tecnica dos produtos - Excluir
Responsavel: SIGASUL/Roberto
*/

Template Function CALA01F()

cCodRef := Left( Sb4->B4_Cod ,Tamp)

CHKTEMPLATE("CAL")

If  MsgBox(Substr(cUsuario,7,13)+ STR0001 + cCodRef + STR0002,STR0003,"YESNO") //",Excluindo a Referencia "###"..? "###"Coonfirmas????"
	Processa({||PExclui()},STR0004,STR0005) //"Excluindo Componentes e Combinacoes"###"Aguarde por favor..."
EndIf
Return

Static Function PExclui()

DbSelectArea( "SG1"); DbSetOrder(1)
ProcRegua( RecCount() )
DbSeek( xFilial("SG1") + cCodRef  )
While !Eof() .and. Left(G1_Cod,Tamp) == cCodRef
	IncProc()
	Reclock("SG1",.f.)
	Dbdelete()
	MsUnlock()
	Dbskip()
EndDo

DbSelectArea("LAK"); DbSetOrder(1)
DbSeek( xFilial("LAK") + cCodRef  )
While !eof() .and. Left(LAK_CodRef,Tamp) == cCodRef
	RecLock("LAK",.f.)
	DbDelete()
	MsUnlock()
	DbSkip()
	IncProc()
End

DbSelectArea( "LAL"); DbSetOrder(1)
DbSeek( xFilial("LAL") + cCodRef  )
While !eof() .and. Left(LAL_CodRef,Tamp) == cCodRef
	RecLock("LAL",.f.)
	DbDelete()
	MsUnlock()
	DbSkip()
	IncProc()
End
MsgBox(Substr(cUsuario,7,13) + STR0006,STR0007,"INFO") //", Excluido Os Componentes e Combinacoes de Cores desta referencia,ok"###"Conclusao"
Return
