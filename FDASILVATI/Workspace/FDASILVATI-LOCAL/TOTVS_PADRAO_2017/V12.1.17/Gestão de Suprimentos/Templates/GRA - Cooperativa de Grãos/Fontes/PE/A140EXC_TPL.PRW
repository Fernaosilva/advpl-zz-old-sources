#Include "Protheus.ch"

Template Function A140EXC()

Local aAreaAtu := GetArea()
Local aAreaLEW := {}

If HasTemplate("COL")

	dbSelectArea("LEW")  
	aAreaLEW := GetArea()
	dbSetorder(1)
	MsSeek(xFilial("LEW")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
	While !Eof() .And. (LEW->LEW_Filial == xFilial("LEW"))  .And. ( (LEW->LEW_DOC == SF1->F1_DOC) .And.;
		  (LEW->LEW_SERIE == SF1->F1_SERIE) .And. (LEW->LEW_FORNECE == SF1->F1_FORNECE)	.And.;
		  (LEW->LEW_LOJA == SF1->F1_LOJA))
				
		Reclock("LEW",.F.)
		dbDelete()
		MsUnlock()
	
		dbSkip()
	End
	
	// Restaura a area do arquivo LEW
	RestArea(aAreaLEW)
	
	// Restaura a area original
	RestArea(aAreaAtu)                  
EndIf
	
Return .T.