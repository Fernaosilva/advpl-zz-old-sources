#INCLUDE "KEXF280.ch"
#include "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³KEXF280    ³ Autor ³ Fernando Machima      ³ Data ³ 29/09/03 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Troca o valor dos itens referentes ao sinal de negativo para ³ ±± 
±±³          ³ positivo                                                     ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Trocas/Devolucoes(Localizacoes)        				        ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Retorno  ³                                                              ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Chamada  ³ Ponto de entrada(Loja021b)                                   ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF280()

Local aAreaAtu   := GetArea()
Local aAreaPA1   := {}
Local nPosProd   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Local nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Local nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})
Local nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})
Local nPosPTot   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
Local lArea      := .F.
Local lEnvFat    := .F.
Local nI         := 1
Local nX         := 0
Local nTamAcols  := Len(aCols)

/*
Local nX
LOCAL nPosVUnit  := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_VRUNIT"})
LOCAL nPosVlItem := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_VLRITEM"})
LOCAL nPosPrcTab := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_PRCTAB"})
LOCAL nPosProd   := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_PRODUTO"})

If cPaisLoc != "BRA"
   For nX := 1 to Len(aCols)
      If aCols[nX][nPosVlItem] < 0 .And. (AllTrim(aCols[nX][nPosProd]) == GetMV("MV_SINAPRO",,""))
         aCols[nX][Len(aCols[nX])]  := .T.
         aCols[nX][nPosVUnit]   := aCols[nX][nPosVUnit]  * (-1)   
         aCols[nX][nPosVlItem]  := aCols[nX][nPosVlItem] * (-1)   
         aCols[nX][nPosPrcTab]  := aCols[nX][nPosPrcTab] * (-1)                     
      EndIf   
   Next nX
EndIf
*/

If cPaisLoc # "BRA"
	// Verifica se o produto eh um sinal...
	While nI <= nTamAcols
		If AllTrim(aCols[nI][nPosProd]) == AllTrim(GetMV("MV_SINAPRO",,"ANTICIPO")) .And. aCols[nI][nPosPTot] > 0
			// Caso seja sinal verifica se o envelope ja foi faturado...
			cChave := aCols[nI][nPosEnvelo]+aCols[nI][nPosCliEnv]+aCols[nI][nPosLojEnv]
			
			If !lArea
				dbSelectArea("PA1")
				aAreaPA1 := GetArea()
				dbSetOrder(1)
				lArea := .T.
			EndIf
			
			If dbSeek(xFilial("PA1")+cChave) .And. PA1->PA1_FLGSTA == "F"
				// Determina que existem envelopes faturados...
				lEnvFat := .T.
				
				// Caso o envelope ja esteja faturado exclui do aCols a linha do sinal...
				aDel(aCols, nI)
				aSize(aCols, Len(aCols)-1)
				nTamAcols--
				nI--
				
				// Caso o aCols fique vazio eh necessario criar uma linha em branco...
				If Len(aCols) == 0
					aCols := Array(1,Len(aHeader)+1)
					For nX := 1 To Len(aHeader)
						If aHeader[nX][08] == "C"
							If Alltrim(aHeader[nX][02]) == "L2_ITEM"
								aCols[1][nX] := "01"
							Else
								aCOLS[1][nX] := Space(aHeader[nX][04])
							EndIf
						ElseIf aHeader[nX][08] == "N"
							aCOLS[1][nX] := 0
						ElseIf aHeader[nX][08] == "D"
							aCOLS[1][nX] := dDataBase
						EndIf
					Next nX
					aCols[1][Len(aHeader)+1] := .F.
				EndIf
			EndIf
		EndIf
		nI++
	End
	
	
	// Exibe mensagem informando que existem envelopes ja faturados...
	If lEnvFat
		MsgAlert(STR0001) //"Esse orcamento possui um ou mais envelopes faturados. O Sinal, dos respectivos orcamentos, nao estara disponivel para Troca/Devolucao, pois o mesmo ja foi utilizado."
	EndIf
	
	// Caso nao tenha itens na troca exibe mensagem ao usuario...
	If Len(aCols) == 1 .And. Empty(aCOLS[1][nPosProd])
		MsgAlert(STR0002) //"Este orcamento nao possui nenhum item valido para Troca/Devolucao. Sai da rotina e informe um Orcamento com itens validos para Troca/Devolucao."
	EndIf
	
EndIf

// Restaura as areas orginais...         
If lArea
	RestArea(aAreaPA1)
	RestArea(aAreaAtu)
EndIf

Return .T.