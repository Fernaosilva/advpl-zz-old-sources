/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXF820 ³ Autor ³Ronaldo Ricardo        ³ Data ³ 11/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ponto de entrada utilizado no KRMS para acertar a numeracao ³±±
±±³          ³automatica do arquivo SA1                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF820()

Local lKMA030MEM := ExistBlock("KMA030MEM")
Local _aRet := {}
Local _aArea := GetArea()
Local _cArq := "AJUSTSA1.KRM"

//Verifica se existe o arquivo para acertar a numeracao automatica do SA1 
If File(_cArq)
	AcertaSA1()
   Ferase(_cArq)	
EndIf	

If lKMA030MEM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera ³
    //³ executado. 									   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aRet := ExecBlock("KMA030MEM",.F.,.F.)
EndIf

RestArea(_aArea)

SA1->(DBClearFilter())

Return _aRet
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcertaSA1³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acerta numeracao do SXE e SXF do arquivo SA1.				  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertaSA1()

Local _cCod
Local _nTam 	:= TamSx3("A1_COD")[1]
Local _cFil 	:= xFilial("SA1")
Local _cAlias  := "SA1"
Local _aArea   := GetArea()
Local _cNumSX8
Local aCodSA1  := {}
Local _aAreaSA1 := SA1->(GetArea())
Local nCodAux   := 0

//Busca ultimo codigo antes do "999999"
DbSelectArea("SA1")
DbSetOrder(1)     

DbGoTop()
	
While SA1->(!Eof())

	If 	Len(AllTrim(SA1->A1_COD)) == 6 .and.  SA1->A1_COD # Replicate("9",_nTam )
		aAdd(aCodSA1,SA1->A1_COD)
	EndIf
		
	DbSkip()
	
Enddo

aSort(aCodSA1)

If Len(aCodSA1) > 0
	_cCod := Soma1( aCodSA1[Len(aCodSA1)] )
Else
	_cCod := StrZero(1,_nTam)
EndIf

//Cria SXE e SXF, caso nao existam
_cNumSX8 := GetSX8Num("SA1","A1_COD")

//Numero inicial
DbSelectArea("SXF")
DbGoTop()
While !Eof()
	If XF_FILIAL+XF_ALIAS == Padr(xFilial(_cAlias)+x2path(_cAlias),50)+_cAlias
		MsRLock(Recno())	
		Replace XF_FILIAL  with Padr(xFilial(_cAlias)+x2path(_cAlias),50)
		Replace XF_ALIAS   with _cAlias
		Replace XF_TAMANHO with _nTam
		Replace XF_NUMERO  with _cCod		
		DbCommit()
		MsRUnlock(Recno())
		Exit
	EndIf
	DbSkip()
End

//Proximo numero
DbSelectArea("SXE")
DbGoTop()
While !Eof()
	If XE_FILIAL+XE_ALIAS == Padr(xFilial(_cAlias)+x2path(_cAlias),50)+_cAlias
		MsRLock(Recno())	
		Replace XE_FILIAL  with Padr(xFilial(_cAlias)+x2path(_cAlias),50)
		Replace XE_ALIAS   with _cAlias
		Replace XE_TAMANHO with _nTam
		Replace XE_NUMERO  with _cCod
		DbCommit()
		MsRUnlock(Recno())
		Exit
	EndIf
	DbSkip()	
End

ConfirmSX8()
RestArea(_aAreaSA1)
RestArea(_aArea)

Return