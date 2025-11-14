#include "rwmake.ch"

Function KEXABTR()

Private cAreaDir := {}
Private cArq

cAreaDir := Directory("\DADOSBTV\*.DAT")

Processa({|| KxBtrProc()},"Deletando indices do banco de dados... ")

Return

Static Function KxBtrProc()

Local I

ProcRegua(len(cAreaDir))

For I := 1 to len(cAreaDir)
    cArq := "\DADOSBTV\"+Substr(cAreaDir[I,1],1,6)
    cAlias := Substr(cAreaDir[I,1],1,3)
	If ChkFile(cAlias,.T.)	
	DbSelectArea(cAlias)
	BTVDropIdxs()
	DBCloseArea(cAlias)
	Else
	Dbusearea(.t.,"BTVCDX",cArq,cAlias,.f.,.f.)   
	DbSelectArea(cAlias)
	BTVDropIdxs()
	DBCloseArea(cAlias)
	EndIf
	IncProc()
next

Return