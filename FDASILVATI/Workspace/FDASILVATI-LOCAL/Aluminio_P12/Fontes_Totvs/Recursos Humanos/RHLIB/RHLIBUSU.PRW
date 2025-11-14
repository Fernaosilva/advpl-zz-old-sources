#INCLUDE "TOTVS.CH"
#INCLUDE "RHLIBUSU.CH"

Function PosSRAUser(lShowHelp)
	Local lFound:= .F.
	Local cFuncFil 
	Local cFuncMat

	Default lShowHelp:= .T.

	PswOrder(1)
	
	If PswSeek(__cUserId)
		cFuncFil := Subs(PswRet()[1][22],3,2)
		cFuncMat := Subs(PswRet()[1][22],5)
		
		If Empty(cFuncMat)
			If lShowHelp
				MsgAlert(STR0001, STR0002)		//"A matricula do funcionario nao foi definida para o usuario atual!" "Atencao!"			
			EndIf
		Else
			DBSelectArea("SRA")
			DBSetOrder(1)
			lFound := DBSeek(cFuncFil + cFuncMat)	
		EndIf		
	EndIf
Return lFound
