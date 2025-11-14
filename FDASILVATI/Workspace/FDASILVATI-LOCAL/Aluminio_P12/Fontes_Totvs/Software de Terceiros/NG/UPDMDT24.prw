#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT24 ³ Autor ³ Roger Rodrigues	    ³ Data ³15/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de Campo Filial no Plano de Acao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT24()

	Local cModulo := "MDT"
	Local bPrepar := {|| .T.}
	Local bFinish := {|| fMDT24FIM() }
	Local nVersao := 1

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT24FIM ³ Autor ³ Roger Rodrigues       ³ Data ³15/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT24													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT24FIM()
Local lSigaMdtps := .F.
Local i := nRec := 0, j
Local nIndTN3, cSeekTN3, cSeek2TN3, cCondTN3
Private aArea, nRecTNF
Private lAchou := .F., cAchou := cNumCap := cHora := cSeek := ""
Private dDtAval:= CTOD("")
Private aAlter := {}

dbSelectArea("TNF")
dbSetOrder(1)
dbGoTop()
NGTotalMeter(TNF->(RecCount()))
While !eof()
	NGSetMeter(i++)
	lSigaMdtps := (SuperGetMv("MV_MDTPS",.F.,"N",TNF->TNF_FILIAL) == "S")
	If lSigaMdtps
		nIndTN3		:= 5//"TN3_FILIAL+TN3_CLIENT+TN3_LOJACL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP"
		cSeekTN3	:= xFilial("TN3",TNF->TNF_FILIAL)+TNF->(TNF_CLIENT+TNF_LOJACL+TNF_FORNEC+TNF_LOJA+TNF_CODEPI+TNF_NUMCAP)
	Else
		nIndTN3		:= 1//"TN3_FILIAL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP"
		cSeekTN3	:= xFilial("TN3",TNF->TNF_FILIAL)+TNF->(TNF_FORNEC+TNF_LOJA+TNF_CODEPI+TNF_NUMCAP)
	Endif
	dbSelectArea("TN3")
	dbSetOrder(nIndTN3)
	If !dbSeek(cSeekTN3)
		aAdd(aAlter, xFilial("TNF",TNF->TNF_FILIAL)+TNF->(TNF_FORNEC+TNF_LOJA+TNF_CODEPI+TNF_NUMCAP+TNF_MAT+DTOS(TNF_DTENTR)+TNF_HRENTR))
	Endif
	dbSelectArea("TNF")
	dbSkip()
End

NGTotalMeter(Len(aAlter))
i := 0
For j:=1 to Len(aAlter)
	NGSetMeter(i++)

	dbSelectArea("TNF")
	dbSetOrder(1)
	If dbSeek(aAlter[j])
		lSigaMdtps := (SuperGetMv("MV_MDTPS",.F.,"N",TNF->TNF_FILIAL) == "S")
		If lSigaMdtps
			nIndTN3		:= 5//"TN3_FILIAL+TN3_CLIENT+TN3_LOJACL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP"
			cSeek2TN3	:= xFilial("TN3",TNF->TNF_FILIAL)+TNF->(TNF_CLIENT+TNF_LOJACL+TNF_FORNEC+TNF_LOJA+TNF_CODEPI)
			cCondTN3	:= "TN3->(TN3_FILIAL+TN3_CLIENT+TN3_LOJACL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI)"
		Else
			nIndTN3		:= 1//"TN3_FILIAL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP"
			cSeek2TN3	:= xFilial("TN3",TNF->TNF_FILIAL)+TNF->(TNF_FORNEC+TNF_LOJA+TNF_CODEPI)
			cCondTN3	:= "TN3->(TN3_FILIAL+TN3_FORNEC+TN3_LOJA+TN3_CODEPI)"
		Endif
		
		lAchou	:= .F.
		cAchou	:= ""
		cHora	:= TNF->TNF_HRENTR
		cSeek	:= ""
		cNumCap	:= ""
		dDtAval := CTOD("")
		nRecTNF := TNF->(Recno())
		aArea	:= GetArea()
		//Verifica pelas datas de vencimento e avaliacao
		dbSelectArea("TN3")
		dbSetOrder(nIndTN3)
		dbSeek(cSeek2TN3)
		While !eof() .and. cSeek2TN3 == &(cCondTN3) .and. !lAchou
			If !Empty(TN3->TN3_DTVENC) .and. !Empty(TN3->TN3_DTAVAL) .and. TN3->TN3_DTVENC >= TN3->TN3_DTAVAL .and. ;
				TNF->TNF_DTENTR >= TN3->TN3_DTAVAL .and. TNF->TNF_DTENTR <= TN3->TN3_DTVENC .and. !Empty(TN3->TN3_NUMCAP) ;
				.and. TN3->TN3_DTAVAL > dDtAval
				fAltTNF()
			Endif
			dbSelectArea("TN3")
			dbSkip()
		End
		If !lAchou
			//Verifica pelas datas de vencimento
			dbSelectArea("TN3")
			dbSetOrder(nIndTN3)
			dbSeek(cSeek2TN3)
			While !eof() .and. cSeek2TN3 == &(cCondTN3) .and. !lAchou
				If !Empty(TN3->TN3_DTVENC) .and. TNF->TNF_DTENTR <= TN3->TN3_DTVENC .and. !Empty(TN3->TN3_NUMCAP)
					fAltTNF()
				Endif
				dbSelectArea("TN3")
				dbSkip()
			End
		Endif
		If !lAchou
			//Pega o primeiro nao vazio
			dbSelectArea("TN3")
			dbSetOrder(nIndTN3)
			dbSeek(cSeek2TN3)
			While !eof() .and. cSeek2TN3 == &(cCondTN3) .and. !lAchou
				If !Empty(TN3->TN3_NUMCAP) .and. Empty(TN3->TN3_DTVENC) .and. Empty(TN3->TN3_DTAVAL) .and. !Empty(cAchou)
					fAltTNF()
				Endif
				dbSelectArea("TN3")
				dbSkip()
			End
		Endif
		//Se nao encontrar nenhum sem ser duplicado, incrementa 1 minuto
		If !lAchou .and. !Empty(cAchou)
			//Incrementa 1 minuto enquanto encontrar
			dbSelectArea("TNF")
			dbSetOrder(1)
			While dbSeek(cSeek+cHora)
				cHora := Substr(A620SOMSEG(cHora,60),1,5)
			End
			cNumCap := cAchou
		Endif
	Endif
	
	dbSelectArea("TNF")
	dbSetOrder(1)
	If dbSeek(aAlter[j])
		nRec ++
		RecLock("TNF",.F.)
		TNF->TNF_HRENTR := cHora
		TNF->TNF_NUMCAP := cNumCap
		MsUnlock("TNF")
	Endif
Next j

NGUpdObserv( STR0469+CHR(13)+CHR(10)+;// "Operação realizada com sucesso."
				STR0470 + cValToChar(nRec),.F.) // "Registros corrigidos: "
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAltTNF   ºAutor  ³Roger Rodrigues     º Data ³  17/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza registro                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMDT24                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAltTNF()

dbSelectArea("TNF")
dbSetOrder(1)
If dbSeek(xFilial("TNF",TNF->TNF_FILIAL)+TN3->(TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP)+TNF->(TNF_MAT+DTOS(TNF_DTENTR)+TNF_HRENTR))
	If Empty(cAchou)
		cAchou	:= TN3->TN3_NUMCAP
		cHora	:= TNF->TNF_HRENTR
		cSeek	:= xFilial("TNF",TNF->TNF_FILIAL)+TN3->(TN3_FORNEC+TN3_LOJA+TN3_CODEPI+TN3_NUMCAP)+TNF->(TNF_MAT+DTOS(TNF_DTENTR))
	Endif
Else
	lAchou := .T.
Endif
RestArea(aArea)
dbGoTo(nRecTNF)
If lAchou
	cNumCap := TN3->TN3_NUMCAP
	dDtAval := TN3->TN3_DTAVAL
Endif

Return lAchou