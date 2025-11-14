#include "Rwmake.ch"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³      	           ³ Analista    ³ Ronaldo Ricardo       ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXF680              ³ Data Inicio ³ 29-Setembro-2000         ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada no cancelamento do orcamento para retornar a³±±
 ±±³	      ³ situacao do envelope para "P" - Precificado.    			 ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF680()

Local aArea   := GetArea(), aAreaPA1 := {}, aAreaPA2 := {}
Local a,z,y
Local cOrcNCC := SL1->L1_NUM
Local cCliNCC := SA1->A1_COD
Local cLojNCC := SA1->A1_LOJA

Private nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"}) 
Private nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"}) 
Private nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"}) 
Private nPosProd   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"}) 
Private aColsClone := aCols

Public  aItensGeral

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for o produto sinal e for pais diferente do Brasil nao atualizar o status do Envelope.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If Alltrim(aColsClone[1,nPosProd]) == Alltrim(GetMv("MV_SINAPRO")) .And. cPaisLoc <> "BRA"
//	Return
//Endif		---- ESTE TRATAMENTO SERA FEITO INDIVIDUALMENTE POR CADA ITEM DO ACOLS MAIS ABAIXO

//Zerar aItensGeral
aItensGeral := {}
	
//Montar novamente aItensGeral
For z := 1 to Len(aColsClone)
    If !Empty(aColsClone[z][nPosEnvelo]) .And. ;
    	(Alltrim(aColsClone[z][nPosProd]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")		//Trata cada item para ver se nao e um sinal
       a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[z][nPosEnvelo]+" - "+aColsClone[z][nPosCliEnv]+aColsClone[z][nPosLojEnv] } )
       If a = 0
          AADD(aItensGeral,"E" + aColsClone[z][nPosEnvelo] + " - " + aColsClone[z][nPosCliEnv] + aColsClone[z][nPosLojEnv])
       EndIf
    EndIf
Next z

//Verificar se exitem envelopes 
If Len(aItensGeral) >= 1
	For y := 1 to Len(aItensGeral)
		DbSelectArea("PA1")
		aAreaPA1 := GetArea()
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+SubStr(aItensGeral[y],2,10)+SubStr(aItensGeral[y],15,8) )
			RecLock("PA1",.F.)  //Grava Situacao no PA1
			PA1_FLGSTA := "P"
			MsUnlock()
			
			//Apaga orcamento e serie do arquivo PA2
			DbSelectArea("PA2")
			aAreaPA2 := GetArea()
			DbSetOrder(1)
			DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			Do While !PA2->(EOF()) .And. PA2->PA2_FILIAL == PA1->PA1_FILIAL .And. PA2->PA2_ENVELO == PA1->PA1_ENVELO ;
				.And. PA2->PA2_CLIENT == PA1->PA1_CODCLI .And. PA2->PA2_LOJA == PA1->PA1_LOJA
				RecLock("PA2",.F.)
				PA2->PA2_NOTA  := CriaVar("F2_DOC")		//Space(6)
				PA2->PA2_SERIE := CriaVar("F2_SERIE")		//Space(3)
				MsUnlock()
				DbSelectArea("PA2")
				DbSkip()
			End

/*			
			DbSelectArea("PA5")
			RecLock("PA5",.T.)   //Grava no Historico do Envelope
			PA5->PA5_FILIAL := xFilial("PA5")
			PA5->PA5_ENVELO := PA1->PA1_ENVELO
			PA5->PA5_DATA   := dDataBase
			PA5->PA5_STATUS := "P"
			PA5->PA5_RESPON := SubStr(cUsuario,7,13)
			PA5->PA5_CLIENT := PA1->PA1_CODCLI
			PA5->PA5_LOJA   := PA1->PA1_LOJA
			MsUnlock()
*/
			GravaPA5(dDataBase,PA1->PA1_ENVELO,"P",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	         			
			
		EndIf
		RestArea(aAreaPA1)
	   RestArea(aAreaPA2)            		
	Next y
	aItensGeral := {}  //Zera aItensGeral
EndIf

RestArea(aArea)

Return