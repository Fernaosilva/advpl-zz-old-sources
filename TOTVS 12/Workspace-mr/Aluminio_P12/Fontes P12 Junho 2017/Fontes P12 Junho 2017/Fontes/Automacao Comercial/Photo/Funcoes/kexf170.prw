#include "Rwmake.ch"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³      	            ³ Analista    ³ Ronaldo Ricardo       ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXF170                ³ Data Inicio ³ 29-Setembro-2000         ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada no Ok da venda balcao para gravar o status  ³±±
 ±±³	        ³ dos envelopes como "O" - Orcamento.							     ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF170(lInclui)

Local aArea   := GetArea(), aAreaPA1
Local a,z,y,nX,nZ,nY

Private nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"}) 
Private nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"}) 
Private nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"}) 
Private aColsClone := aClone(aCols)
Private nPosProduto:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"}) 

Public aItensGeral
Public lVabe

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar se existem Envelopes que foram Deletados do Orcamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItensGeral := {}

//Montar novamente aItensGeral com os itens deletados
For nX := 1 to Len(aColsClone)
	If aColsClone[nX][Len(aHeader)+1] 	//considera somente os deletados
		If !Empty(aColsClone[nX][nPosEnvelo]) .And.;
			(Alltrim(aColsClone[nX][nPosProduto]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")
			a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[nX][nPosEnvelo]+" - "+aColsClone[nX][nPosCliEnv]+aColsClone[nX][nPosLojEnv] } )
			If a = 0
				AADD(aItensGeral,"E" + aColsClone[nX][nPosEnvelo] + " - " + aColsClone[nX][nPosCliEnv] + aColsClone[nX][nPosLojEnv])
			EndIf
		EndIf
	EndIf
Next nX

//Verifica se os envelopes possuem itens que ainda estao no Orcamento, neste caso o Envelope permace na venda
For nZ := 1 to Len(aColsClone)
	If !aColsClone[nZ][Len(aHeader)+1]
		If !Empty(aColsClone[nZ][nPosEnvelo]) .And. ;
			(Alltrim(aColsClone[nZ][nPosProduto]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")
			a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[nZ][nPosEnvelo]+" - "+aColsClone[nZ][nPosCliEnv]+aColsClone[nZ][nPosLojEnv] } )
			If a > 0
				ADEL(aItensGeral,a)
				ASIZE(aItensGeral,Len(aItensGeral)-1)
			EndIf
		EndIf
	EndIf
Next nZ

If Len(aItensGeral) >= 1
	//Altera Status dos Envelopes do Orcamento
	For nY := 1 To Len(aItensGeral)
		DbSelectArea("PA1")
		aAreaPA1 := GetArea()
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+SubStr(aItensGeral[nY],2,10)+SubStr(aItensGeral[nY],15,8) ) .And. PA1->PA1_FLGSTA == "O"
			RecLock("PA1",.F.)  //Grava Situacao no PA1
			PA1_FLGSTA := "P"
			MsUnlock()
			
			dbSelectArea("PA2")
			dbSetOrder(1)
			dbSeek(xFilial("PA2")+ PA1->PA1_ENVELO + PA1->PA1_CODCLI + PA1->PA1_LOJA)
			While !EOF() .and. xFilial("PA2") == PA2->PA2_FILIAL .and. PA1->PA1_ENVELO == PA2->PA2_ENVELO .and. PA1->PA1_CODCLI == PA2->PA2_CLIENT .and. PA1->PA1_LOJA == PA2->PA2_LOJA
				RecLock("PA2",.F.)
				PA2->PA2_NOTA  := CriaVar("F2_DOC")		//Space(6)
				PA2->PA2_SERIE := CriaVar("F2_SERIE")
				MsUnlock()
				dbSkip()
			End

/*			
			DbSelectArea("PA5")
			RecLock("PA5",.T.)   //Grava no Historico do Envelope
			PA5->PA5_FILIAL := xFilial("PA5")
			PA5->PA5_DATA   := dDataBase
			PA5->PA5_ENVELO := PA1->PA1_ENVELO
			PA5->PA5_STATUS := "P"
			PA5->PA5_RESPON := SubStr(cUsuario,7,13)
			PA5->PA5_CLIENT := PA1->PA1_CODCLI
			PA5->PA5_LOJA   := PA1->PA1_LOJA
			MsUnlock()
*/
			GravaPA5(dDataBase,PA1->PA1_ENVELO,"P",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	
			
		EndIf
		RestArea(aAreaPA1)
	Next nY
	aItensGeral := {}  //Zera aItensGeral
EndIf

If lVabe 		//Se Vier do KEXFA30 nao faz nada
	
	lVabe := .F.
	
Else		//Se nao vier do KEXFA30 significa que foi inclusao de Orcamento

	//Volta a variavel lTroca para FALSO quando gravar um orcamento
	If FunName() $ "LOJA010"
		lTroca := .F.
		nCredito := 0	
		_nValFid := 0
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se foram incluidos Envelopes no Orcamento		  		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aItensGeral := {}
	//Montar novamente aItensGeral
	For z := 1 to Len(aColsClone)
		If !aColsClone[z][Len(aHeader)+1]
			If !Empty(aColsClone[z][nPosEnvelo]) .And. ;
				(Alltrim(aColsClone[z][nPosProduto]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")
				a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[z][nPosEnvelo]+" - "+aColsClone[z][nPosCliEnv]+aColsClone[z][nPosLojEnv] } )
				If a = 0
					AADD(aItensGeral,"E" + aColsClone[z][nPosEnvelo] + " - " + aColsClone[z][nPosCliEnv] + aColsClone[z][nPosLojEnv])
				EndIf
			EndIf
		EndIf
	Next z
	
	//Verificar se exitem envelopes
	If Len(aItensGeral) >= 1
		For y := 1 to Len(aItensGeral)
			DbSelectArea("PA1")
			aAreaPA1 := GetArea()
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+SubStr(aItensGeral[y],2,10)+SubStr(aItensGeral[y],15,8) ) .And. PA1->PA1_FLGSTA <> "O"

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o envelope nao foi incluido em outra rotina ao mesmo tempo,   ³
				//³ neste caso nao altero a situacao do envelope.				 						³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If PA1->PA1_FLGSTA $ "F/T/A/E/U/D/C"			
					Loop	//Nao altera situacao do envelope
				EndIf
				
				RecLock("PA1",.F.)  //Grava Situacao no PA1
				PA1_FLGSTA := "O"
				MsUnlock()
				
				dbSelectArea("PA2")
				dbSetOrder(1)
				dbSeek(xFilial("PA2")+ PA1->PA1_ENVELO + PA1->PA1_CODCLI + PA1->PA1_LOJA)
				While !EOF() .and. xFilial("PA2") == PA2->PA2_FILIAL .and. PA1->PA1_ENVELO == PA2->PA2_ENVELO .and. PA1->PA1_CODCLI == PA2->PA2_CLIENT .and. PA1->PA1_LOJA == PA2->PA2_LOJA
					RecLock("PA2",.F.)
					PA2->PA2_NOTA  := cOrcamen
					MsUnlock()
					dbSkip()
				EndDo
				
/*
				DbSelectArea("PA5")
				RecLock("PA5",.T.)   //Grava no Historico do Envelope
				PA5->PA5_FILIAL := xFilial("PA5")
				PA5->PA5_DATA   := dDataBase
				PA5->PA5_ENVELO := PA1->PA1_ENVELO
				PA5->PA5_STATUS := "O"
				PA5->PA5_RESPON := SubStr(cUsuario,7,13)
				PA5->PA5_CLIENT := PA1->PA1_CODCLI
				PA5->PA5_LOJA   := PA1->PA1_LOJA
				MsUnlock()
*/
				GravaPA5(dDataBase,PA1->PA1_ENVELO,"O",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())
				
			EndIf
			RestArea(aAreaPA1)
		Next y
		aItensGeral := {}  //Zera aItensGeral
	EndIf
EndIf

RestArea(aArea)

Return