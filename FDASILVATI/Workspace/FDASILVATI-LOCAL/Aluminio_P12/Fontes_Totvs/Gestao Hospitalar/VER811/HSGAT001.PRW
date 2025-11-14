#INCLUDE "RWMAKE.CH"

user Function HSGAT001
_cAlias := GetAlias()

DbSelectArea("GAO")
DbsetOrder(6)
DbSeek(xFilial("GAO")+GAD->GAD_REGATE)
While !Eof() .And. GAD->GAD_REGATE == GAO->GAO_REGATE 
   If M->GAD_DATALT < GAO->GAO_DATALT
	  M->GAD_DATALT:= CTOD("  /  /  ")
	  MSAlert(" Existem PROCEDIMENTOS posteriores a esta Data ")
	  Return(.F.)
   EndIf      
   GDA->(DbSkip())
End

DbSelectArea("GAK")
DbsetOrder(7)
DbSeek(xFilial("GAK")+GAD->GAD_REGATE)
While !Eof() .And. GAD->GAD_REGATE == GAK->GAK_REGATE 
   If M->GAD_DATALT < GAK->GAK_DATMAT
	  M->GAD_DATALT:= CTOD("  /  /  ")
	  MSAlert(" Existem MATERIAIS/MEDICAMENTOS posteriores a esta Data ")
	  Return(.F.)
   EndIf      
   GDA->(DbSkip())
End

DbSelectArea("GAL")
DbsetOrder(6)
DbSeek(xFilial("GAL")+GAD->GAD_REGATE)
While !Eof() .And. GAD->GAD_REGATE == GAL->GAL_REGATE 
   If M->GAD_DATALT < GAL->GAL_DATTAX
	  M->GAD_DATALT:= CTOD("  /  /  ")
	  MSAlert(" Existem TAXAS posteriores a esta Data ")
	  Return(.F.)
   EndIf      
   GDA->(DbSkip())
End                          

RestArea(_cAlias)
Return(M->GAD_DATALT)