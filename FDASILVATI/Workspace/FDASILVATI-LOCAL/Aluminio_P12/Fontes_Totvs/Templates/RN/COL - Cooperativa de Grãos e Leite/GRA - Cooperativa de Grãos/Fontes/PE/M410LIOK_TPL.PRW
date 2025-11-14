#Include "Protheus.ch"

Template Function M410LIOK()
  
Local nI       := 0
Local aRec     := {}
Local aAreaAtu := GetArea()
Local aAreaLEW := {}

ChkTemplate("COL")

dbSelectArea("LEW")  
aAreaLEW := GetArea()
dbSetorder(1)
MsSeek(xFilial("LEW")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
While !Eof() .And. (LEW->LEW_Filial == xFilial("LEW"))  .And. ( (LEW->LEW_DOC == SF1->F1_DOC) .And.;
	  (LEW->LEW_SERIE == SF1->F1_SERIE) .And. (LEW->LEW_FORNECE == SF1->F1_FORNECE)	.And.;
	  (LEW->LEW_LOJA == SF1->F1_LOJA))
			
	AAdd(aRec, RecNo())
	dbSkip()
End

For nI := 1 To Len(aRec)
	dbGoTo(aRec[nI])
	Reclock("LEW",.F.)
	dbDelete()
	MsUnlock()
Next nI

// Restaura a area do arquivo LEW
RestArea(aAreaLEW)

// Restaura a area original
RestArea(aAreaAtu)                  

Return(.T.)