#include "MAT508.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSC1SD1³ Prog. ³ Aline C. Vale          ³ Data ³07.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza Campos C7_QTDSOL e D1_QTDPEDI                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSC1SD1()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()
Local nQtSC1,nQtSol,nIndSC7
Local nQtSD1,nQtPed,nIndSD1
Local cArqTrb:=CriaTrab(NIL,.F.)
Local cArqTrb2:=CriaTrab(NIL,.F.)
Local cSC:="",cPC := ""
Local cSpaceSC7:=Space(Len(SC7->C7_NUMSC))
Local cSpaceSD1:=Space(Len(SD1->D1_PEDIDO))


//Inicio atualizacao do SC1 -->

dbSelectArea("SC1")
dbSetOrder(1)

dbSelectArea("SC7")
IndRegua("SC7",cArqTrb,"C7_FILIAL+C7_NUMSC+C7_ITEMSC",,"C7_NUMSC <>'"+cSpaceSC7+"'")
nIndSC7:=RetIndex("SC7")
#IFNDEF TOP
	dbSetIndex(cArqTrb+OrdBagExt())
#ENDIF

dbSetOrder(nIndSC7+1)
dbSeek(xFilial())
UpdSet01(LastRec())


While !Eof() .And. C7_FILIAL == xFilial()
	UpdInc01(cText+" SC7",.T.)
	If !(cSC == C7_NUMSC+C7_ITEMSC)
		nQtSC1 := 0
		nQtSol := 0
		cSC    := C7_NUMSC+C7_ITEMSC
		dbSelectArea("SC1")
		If dbSeek(xFilial()+cSC)
			nQtSC1 := SC1->C1_QUANT
		EndIf
	EndIf
	dbSelectArea("SC7")
	nQtSol += C7_QUANT
	Reclock("SC7",.F.)
	If nQtSC1 >= nQtSol
		Replace C7_QTDSOL With C7_QUANT
	Else
		Replace C7_QTDSOL With C7_QUANT - (nQtSol - nQtSC1)
	EndIf
	MsUnlock()
	dbSkip()
EndDo

dbSelectArea("SC7")
RetIndex("SC7")
Set Filter to
If File(cArqTrb+OrdBagExt())
	FErase(cArqTrb+OrdBagExt())
EndIf

//Inicio atualizacao do SD1 -->

dbSelectArea("SC7")
dbSetOrder(14)

dbSelectArea("SD1")
IndRegua("SD1",cArqTrb2,"D1_FILIAL+D1_PEDIDO+D1_ITEMPC",,"D1_PEDIDO <>'"+cSpaceSD1+"'")
nIndSD1:=RetIndex("SD1")
#IFNDEF TOP
	dbSetIndex(cArqTrb2+OrdBagExt())
#ENDIF
dbSetOrder(nIndSD1+1)
dbSeek(xFilial())
UpdSet01(LastRec())


While !Eof() .And. D1_FILIAL == xFilial()
	UpdInc01(cText+" SD1",.T.)
	If !(cPC == D1_PEDIDO+D1_ITEMPC)
		nQtSD1 := 0
		nQtPed := 0
		cPC    := D1_PEDIDO+D1_ITEMPC
		dbSelectArea("SC7")
		If dbSeek(xFilial()+cPC)
			nQtSD1 := SC7->C7_QUANT
		EndIf
	EndIf
	dbSelectArea("SD1")
	nQtPed += D1_QUANT
	Reclock("SD1",.F.)
	If nQtSD1 >= nQtPed
		Replace D1_QTDPEDI With D1_QUANT
	Else
		Replace D1_QTDPEDI With D1_QUANT - (nQtPed - nQtSD1)
	EndIf
	MsUnlock()
	dbSkip()
EndDo

dbSelectArea("SD1")
RetIndex("SD1")
Set Filter to
If File(cArqTrb2+OrdBagExt())
	FErase(cArqTrb2+OrdBagExt())
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSB8³ Prog. ³ Rodrigo de Almeida Sart.  ³ Data ³07.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retira conteudo do B8_CHAVE para os campos NOVOS do SB8    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSB8()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()
Local nTamDoc:=0
Local nTamSerie:=0
Local nTamCliFor:=0
Local nTamLoja:=0

dbSelectArea("SB8")
dbGotop()
UpdSet01(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o tamanho dos campos baseado no arquivo criado       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamDoc:=Len(B8_DOC)
nTamLoja:=Len(B8_LOJA)
nTamSerie:=Len(B8_SERIE)
nTamCliFor:=Len(B8_CLIFOR)

While !Eof()
	UpdInc01(cText+" SB8",.T.)
	If Empty(B8_CHAVE)
		dbSkip()
		Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava campos quando o campo CHAVE estiver preenchido       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock("SB8",.F.)
	Replace B8_DOC		With Substr(B8_CHAVE,1,nTamDoc)	
	Replace B8_SERIE	With Substr(B8_CHAVE,1+nTamDoc,nTamSerie)	
	Replace B8_CLIFOR	With Substr(B8_CHAVE,1+nTamDoc+nTamSerie,nTamClifor)
	Replace B8_LOJA	With Substr(B8_CHAVE,1+nTamDoc+nTamSerie+nTamClifor,nTamLoja)
	MsUnlock()
	dbSkip()
EndDo
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSD7³ Prog. ³ Rodrigo de Almeida Sart.  ³ Data ³07.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retira conteudo do D7_CHAVE para os campos NOVOS do SD7     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSD7()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()
Local nTamCod:=0
Local nTamDoc:=0
Local nTamSerie:=0
Local nTamCliFor:=0
Local nTamLoja:=0

dbSelectArea("SD7")
dbSetOrder(1)
dbGotop()
UpdSet01(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o tamanho dos campos baseado no arquivo criado       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamCod:=Len(D7_PRODUTO)
nTamDoc:=Len(D7_DOC)
nTamLoja:=Len(D7_LOJA)
nTamSerie:=Len(D7_SERIE)
nTamCliFor:=Len(D7_FORNECE)

While !Eof()
	UpdInc01(cText+" SD7",.T.)
	If Empty(D7_CHAVE) .Or. D7_ORIGLAN !=  "CP"
		dbSkip()
		Loop
	EndIf
	Reclock("SD7",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava campos quando o campo CHAVE estiver preenchido e o   ³
	//³ tipo de CQ for por NF de Entrada                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Replace D7_DOC      With Substr(D7_CHAVE,1+nTamCod,nTamDoc)	
	Replace D7_SERIE    With Substr(D7_CHAVE,1+nTamCod+nTamDoc,nTamSerie)	
	Replace D7_FORNECE  With Substr(D7_CHAVE,1+nTamCod+nTamDoc+nTamSerie,nTamClifor)
	Replace D7_LOJA     With Substr(D7_CHAVE,1+nTamCod+nTamDoc+nTamSerie+nTamClifor,nTamLoja)
	MsUnlock()
	dbSkip()
EndDo
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSF1³ Prog. ³ Edson Maricate            ³ Data ³07.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o campo F1_STATUS das NF que ja estao classificadas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSF1()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()

dbSelectArea("SD1")
dbSetOrder(1)

dbSelectArea("SF1")
dbSeek(xFilial())
UpdSet01(LastRec())

While !Eof() .And. F1_FILIAL == xFilial()
	UpdInc01(cText+" SF1",.T.)
	dbSelectArea("SD1")
	If dbSeek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA) .And. !Empty(D1_TES)
		dbSelectArea("SF1")
		Reclock("SF1",.F.)
		SF1->F1_STATUS := "A"
		MsUnlock()
	EndIf
	dbSelectArea("SF1")
	dbSkip()
End
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSC9³ Prog. ³Rodrigo de A. Sartorio     ³ Data ³18.07.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o campo C9_LOCAL                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSC9()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()

dbSelectArea("SC6")
dbSetOrder(1)

dbSelectArea("SC9")
dbSetOrder(1)
dbSeek(xFilial())
UpdSet01(LastRec())

While !Eof() .And. C9_FILIAL == xFilial()
	UpdInc01(cText+" SC9",.T.)
	If SC9->C9_BLCRED # "10" .And. SC9->C9_BLEST # "10" .And. Empty(C9_NFISCAL) .And. Empty(C9_SERIENF)
		dbSelectArea("SC6")
		If dbSeek(xFilial()+SC9->C9_PEDIDO+SC9->C9_ITEM)
			Reclock("SC9",.F.)
			Replace C9_LOCAL With SC6->C6_LOCAL
			MsUnlock()
		EndIf
	EndIf
	dbSelectArea("SC9")
	dbSkip()
End
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSB1³ Prog. ³Edney Soares de Souza      ³ Data ³12.09.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o campo B1_BALANCA                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSB1()
Local cText:=STR0001	//"Compatibilizando o arquivo"
Local aArea:=GetArea()

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial())
UpdSet01(LastRec())

While ! Eof() .And. B1_FILIAL == xFilial()
	UpdInc01(cText+" SB1",.T.)
	If ! B1_BALANCA $ "0123" 							// A op‡„o 3 ‚ nova
		Reclock("SB1",.F.)
		If B1_BALANCA == "S" 							// Usa Balan‡a
			If GetNewPar("MV_VENDBAL","Q") == "Q"  // Usa Balan‡a por Peso (Quantidade)
				Replace B1_BALANCA With "2"
			Else 												// Usa Balan‡a por Pre‡o
				Replace B1_BALANCA With "1" 
			Endif
		Else													// N„o usa Balan‡a
			Replace B1_BALANCA With "0"
		Endif
		MsUnlock()
	EndIf
	dbSkip()
End
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuAA1³ Prog. ³ Sergio Silveira           ³ Data ³05/09/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Coloca conteudos padrao nos novos campos - cadastro/tecnicos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuAA1() 
Local cText:=STR0001	//"Compatibilizando o arquivo"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Coloca os conteudos padrao nos novos campos do cadastro de tecnicos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "AA1" ) 
dbGotop()
UpdSet01(LastRec())
While !AA1->( Eof() )
	UpdInc01(cText+" AA1",.T.)
	RecLock( "AA1", .F. ) 
	AA1->AA1_TIPO  := "1" // Tipo Field Service 
	AA1->AA1_ALOCA := "1" // Tecnico disponivel para alocacao 
	AA1->( MsUnlock() ) 
	AA1->( dbSkip() ) 
EndDo        
Return( .T. ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuAA7AAC³ Prog. ³ Sergio Silveira               ³ Data ³05/09/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria os novos registros no AAC dos campos habilidade e nivel do AA7³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuAA7AAC()  
Local cText:=STR0001	//"Compatibilizando o arquivo"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria os novos registros no AAC dos campos habilidade e nivel do AA7 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea( "AA7" )   
AA7->( dbSeek( xFilial( "AA7" ) ) ) 
UpdSet01(LastRec())

While !AA7->( Eof() ) .And. AA7->AA7_FILIAL==xFilial( "AA7" )              
	UpdInc01(cText+" AA7",.T.)
	If !Empty( AA7->AA7_HABIL ) .And. !Empty( AA7->AA7_NIVEL ) 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao encontrar, cria o registro no AAC ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAC->( dbSetOrder( 1 ) )   		
		If !AAC->( dbSeek( xFilial( "AAC" ) + AA7->AA7_CODPRO + AA7->AA7_CODPRB ) )  
			RecLock( "AAC", .T. ) 
			AAC->AAC_FILIAL  := xFilial("AAC")
			AAC->AAC_CODPRO  := AA7->AA7_CODPRO 
			AAC->AAC_CODPRB  := AA7->AA7_CODPRB   
			AAC->AAC_ITEM    := "01"
			AAC->AAC_HABIL   := AA7->AA7_HABIL 
			AAC->AAC_NIVEL   := AA7->AA7_NIVEL     
			AAC->( MsUnLock() ) 
		EndIf 			
	EndIf      
	AA7->( dbSkip() ) 
EndDo                         
Return( .T. )