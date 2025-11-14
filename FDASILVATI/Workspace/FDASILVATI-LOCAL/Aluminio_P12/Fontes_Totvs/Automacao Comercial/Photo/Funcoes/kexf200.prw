#include "Rwmake.ch"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³      	           ³ Analista    ³ Ronaldo Ricardo   ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXF200             ³ Data Inicio ³ 29-Setembro-2000         ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada na mudanca de pasta para zerar o aItensGeral³±±
 ±±³          ³ e montar novamente, chamado no LOJA010B.		     ³±±
 ±±³          ³ Este programa e chamado tambem pelo ponto de entrada KEXF230³±±
 ±±³	        ³ para remontar a matriz aItensGeral, para validar as NCC's  ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF200(nOrc, nFolder , nRecb )  //1 - Orcamento, 2 - Como Pagar, 3 - Recebimentos

Local aArea   := GetArea()
Local a,z

Private nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"}) 
Private nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"}) 
Private nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"}) 
Private aColsClone := aClone(aCols)
//Private cImFisc    := ALLTRIM(GETMV("MV_IMFISC"))	//Desabilitado por nao ter funcionalidade na mudanca de folder
Private nPosProduto:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"}) 

Public aItensGeral

If nFolder == 2  .Or. nFolder == 3 //Como Pagar e Recebimentos

	//Zerar aItensGeral
	aItensGeral := {}
   nDescAlm    := 0
	
	//Montar novamente aItensGeral
	For z := 1 to Len(aColsClone)
		
		If !aColsClone[z][Len(aHeader)+1]
			
			If !Empty(aColsClone[z][nPosEnvelo]) .And. ;
				(Alltrim(aColsClone[z][nPosProduto]) # Alltrim(GetMV("MV_SINAPRO")) .Or. GetMV("MV_IMFISC") == "C")
				
				a := Ascan(aItensGeral,{ |x| Upper(x) == "E"+aColsClone[z][nPosEnvelo]+" - "+aColsClone[z][nPosCliEnv]+aColsClone[z][nPosLojEnv] } )
				
				If a = 0
					AADD(aItensGeral,"E" + aColsClone[z][nPosEnvelo] + " - " + aColsClone[z][nPosCliEnv] + aColsClone[z][nPosLojEnv])

		         dbSelectArea("PA1")
		         dbSetOrder(1)
		         If dbSeek(xFilial("PA1")+Subs(aItensGeral[LEN(aItensGeral)],2,10)+Subs(aItensGeral[LEN(aItensGeral)],15,8))
	               	nDescAlm := nDescAlm + PA1->PA1_SINAL
			      Endif

				EndIf
				
			EndIf
			
		EndIf
	Next z
	
	If cPaisLoc <> "BRA" 	//Chile - Mexico - Venezuela
		//Verifica se alterou a moeda padrao e nao permite alterar
		If nFolder == 2 .And. nMoedaCor > 1
			nMoedaCor := 1
			nTaxa     := 1
		EndIf
	EndIf
	
	// Desabilitado - Kelly Christine - 14/02/01
	//       ltroca    := .T.
	//       nCredito  := if(cImFisc#"A",nDescAlm,0)  // Caso Cupom Fiscal o sinal vem descontado do produto
	//       nDescAll  := if(cImFisc#"A",nDescAlm,0)  // Caso Cupom Fiscal o sinal vem descontado do produto
ElseIf nFolder == 1
	lFirst2 := .T.
	//Esta matriz foi zerada para que na mudanca de folder seja recalculada, caso o usuario
	//inclua um novo Envelope
	aNccItens := {}
EndIf


RestArea(aArea)

Return