#INCLUDE "SC2UPDAT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SC2UPDATE³ Prog. ³ Patricia A. Salomao    ³ Data ³02.08.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o arquivo BATCHxxx.OP                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SC2UPDATE()

cNomBat := "BATCH"+cEmpAnt+"0.OP"
cNomInd := "BATCH"+cEmpAnt+"0.OPX"
cNomInd2:= "BATCH"+cEmpAnt+"2.OPX"
cArqCop := "COPIA"+cEmpAnt+"0.OP"
aEstruCOP := {}
aEstruTRB := {}
lFim:=.F.

If !(File("BATCH"+cEmpAnt+"0.OP"))		// Nao ha o arquivo
	Return
Endif

If File(cArqCop)		// Apaga arquivo de copia
	Ferase(cArqcOP)
Endif

USE &cNomBAT Alias BAT SHARED NEW VIA __LocalDriver
If !NetErr()
	If Len(OP) != 13
		Help(" ",1,"C690BAT")
       	Return
	Endif
Endif

// Faz uma Copia do Arquivo BATCH990.OP
If !File(cArqCop)
	dbSelectArea("BAT")
   	UpdSet01(LastRec())	
	aEstruCOP := dbStruct()
	dbCreate(cArqCop,aEstruCOP,__LocalDriver)
	USE &cArqCop Alias COP SHARED NEW VIA __LocalDriver
	dbSelectArea("COP")
	Do While !BAT->(EOF())
  		UpdInc01(STR0001 ,.T.)  //"Aguarde, Realizando Copia de Seguranca ..."
		dbAppend()
		Replace OP with BAT->OP
		Replace OR With BAT->OR
		Replace DATAINI With BAT->DATAINI
		Replace DATAFIM With BAT->DATAFIM
		BAT->(dbSkip())
	EndDo	
Else
    Aviso(STR0003, STR0004,{"OK"} ) //"Atencao"###"Ja foi efetuado o ajuste do arquivo BATCHxxx.OP ..."
	dbCloseArea()    
    Return 	
EndIf

// Apaga  o Arquivo BATCH990.OP
dbSelectArea("BAT")
dbCloseArea()
USE &cNomBAT Alias BAT ExClusive NEW VIA __LocalDriver
IF !NetErr()
	ZAP
	dbClearIndex()
	dbCloseArea()
Endif
Ferase(cNomBAT)

//Cria uma Estrutura Nova para o arquivo BATCH990.OP
If !File(cNomBat)
	AADD(aEstruTRB,{"OP","C",15,0})
	AADD(aEstruTRB,{"OK","C",1,0})
	AADD(aEstruTRB,{"OR","C",1,0})
	AADD(aEstruTRB,{"DATAINI","D",8,0})
	AADD(aEstruTRB,{"DATAFIM","D",8,0})
	dbCreate(cNomBat,aEstruTRB,__LocalDriver)
	lMade := .T.
EndIf

While !lFim
	USE &cNomBAT Alias BAT SHARED NEW VIA __LocalDriver
	lFIm := !NetERR()
End

If lMade
	INDEX ON DTOS(DATAINI)+DTOS(DATAFIM)+OP TO &cNomInd
	INDEX ON OP+DTOS(DATAINI)+DTOS(DATAFIM) TO &cNomInd2
	dbClearIndex()
	dbSetIndex(cNomInd)
	dbSetIndex(cNomInd2)
	dbSetOrder(1)
EndIf

dbSelectArea("COP")
dbGoTop()
UpdSet01(LastRec())

dbSelectArea("BAT")
Do While !COP->(EOF())
  	UpdInc01(STR0002 ,.T.)  //"Aguarde, Atualizando Arquivo BAT ..."
	dbAppend()
	Replace OP with COP->OP
	Replace OR With COP->OR
	Replace DATAINI With COP->DATAINI
	Replace DATAFIM With COP->DATAFIM
	COP->(dbSkip())
EndDo

dbClearIndex()
dbSetIndex(cNomInd)
dbSetIndex(cNomInd2)
dbCloseArea()
dbSelectArea("COP")
dbCloseArea()
Ferase(cArqcOP)
RETURN
