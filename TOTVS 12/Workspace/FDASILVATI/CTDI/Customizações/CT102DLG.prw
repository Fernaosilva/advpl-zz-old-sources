#Include "Protheus.ch"

User Function CT102DLG()
Local nPapInd
If Alltrim(UPPER(FunName())) == "CTBA102"   
oPapDialog := getwnddefault()   
For nPapInd := 1 To Len(oPapDialog:aControls)      
If Upper(oPapDialog:aControls[nPapInd]:ClassName()) == "BRGETDDB"         
oPapDialog:ACONTROLS[nPapInd]:OMOTHER:OBROWSE:NFREEZE := 1         
Exit     
EndIf     
Next
Endif
Return