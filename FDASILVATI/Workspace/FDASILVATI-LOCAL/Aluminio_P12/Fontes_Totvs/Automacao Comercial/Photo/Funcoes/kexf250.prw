#include "KEXF250.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXF250    ³ Autor ³ Marco Aurelio        	 ³ Data ³ 08.03.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de entrada usado para validar se a quantidade de itens    ³±±
±±³          ³ informada na venda ultrapassa o limite estabelecido para o      ³±±
±±³          ³ formulario de NF quando se tratar de uma venda com sinal.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXF250()    											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF250(lRet)																// Conteudo de retorno

Local nMaxItens    := GetMv("MV_SER"+GetMv("MV_LOJANF"),.f.,GetMV("MV_NUMITEN"))	// Maximo de itens na nota fiscal
Local nPosProd     := aScan(aHeader,{|x|Trim(x[2])=="L2_PRODUTO"})	   				// Posicao referente ao produto no aCols
Local nPosValItem  := aScan(aHeader,{|x|Trim(x[2])=="L2_VLRITEM"})					// Posicao referente ao valor do item no aCols
Local nInd         := 0																// Contador de laco For/Next
Local nTotItens    := 0																// Totalizador de itens do envelope
Local cSinaPro     := AllTrim(GETMV("MV_SINAPRO"))									// Codigo referente ao produto SINAL
Local cKVale	   := IIf( cPaisLoc # "BRA" , Alltrim(GetMV("MV_KVALE")) , "" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para controlar o numero de itens que serao gerados para impressao ³
//³de uma NF quando se tratar de uma venda com sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_KBLOQV") .and. !Empty(GetMv("MV_LOJANF")) .And. lRet
	
	If GetMv("MV_IMFISC")$"AF"
		
		If aScan(aCols,{|x| AllTrim(x[nPosProd]) == cSinaPro .and. x[nPosValItem] < 0}) > 0 .Or. ;
		   aScan(aCols,{|x| AllTrim(x[nPosProd]) == cKVale .and. x[nPosValItem] < 0}) > 0
		   
			For nInd:=1 To Len(aCols)
				nTotItens += Iif(!aCols[nInd,Len(aHeader)+1] .And. !Empty(aCols[nInd,2]),1,0)
			Next
			
			If nTotItens > nMaxItens
				
				MsgAlert(OemtoAnsi(STR0001))
				
				lRet := .f.
				
			Endif
		EndIf
	Else
		If aScan(aCols,{|x| AllTrim(x[nPosProd]) == cKVale .and. x[nPosValItem] < 0}) > 0
			
			For nInd:=1 To Len(aCols)
				nTotItens += Iif(!aCols[nInd,Len(aHeader)+1] .And. !Empty(aCols[nInd,2]),1,0)
			Next
			
			If nTotItens > nMaxItens
				
				MsgAlert(OemtoAnsi(STR0001))
				
				lRet := .f.
				
			Endif
		EndIf		
	EndIf

		
EndIf
 
Return lRet
