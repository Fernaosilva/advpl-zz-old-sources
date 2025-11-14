#include "rwmake.ch"
#INCLUDE "KEXF600.CH"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³ Anderson Gusmon     ³ Analista    ³ Ronaldo Ricardo       ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXAF600             ³ Data Inicio ³   18-Setembro-2000       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada para validar o desconto por item [F6] na    ³±±
 ±±³          ³ venda rapida				                	     		 ³±± 
 ±±³ Alteracao³ 															 ³±±
 ±±³ 17/05/01 ³ Verificar se desconto nao e maior que o valor do item 		 ³±± 
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXAF600(cCodPro,nValDesc,nPerDesc,lRet,nVlrTotItem)

Local aArea 		  := GetArea()
Local aAreaSB1      
Local _lKDesSal		 := GetNewPar("MV_KDESSAL",.F.)
Local _nDescMax		 := 0
Local nPosTab, nPosPre, nPosValI, nPosValD, nPosQtd
Local _cTabela       := "1"
Local _nValMax := 0, _nValPro := 0

Private lRet  		  := .f.

//Verifica se o desconto nao e maior que o valor total do item
If Len(aItensVenda) > 0
	If nValDesc > aItensVenda[Len(aItensVenda),4] 
	   lRet := .F.
	   Return(lRet)	
	Endif
Endif

//Verifica se o percentual ou o valor do desconto estao zerados
If nPerDesc = 0 .And. nValDesc > 0
   lRet := .F.
   Return(lRet)
EndIF

DbSelectArea("SB1")
aAreaSB1 := GetArea()
DbSetOrder(1)
DbSeek(xFilial("SB1")+cCodPro)
If SB1->B1_PERMPRO == "S"   //Verifica se o produto permite desconto
	
	//Efetua calculo do desconto conforme regra definida pelo cliente RAF - El Salvador
	If _lKDesSal

		//Posicao no aItensVenda		
		nPosTab	 := 17
		nPosPre  := 8
		nPosValI := 4
		nPosValD := 6
		nPosQtd  := 2		
		
		If SA1->A1_DESCMAX < SB1->B1_DESCMAX	//Se o menor desconto for do cliente
			_nDescMax := SA1->A1_DESCMAX
		Else	//Se o menor desconto for do produto
			_nDescMax := SB1->B1_DESCMAX
		EndIf
		
		DbSelectArea("SB0")
		DbSetOrder(1)
		DbSeek(xFilial("SB0")+cCodPro)
		
		_cTabela := Alltrim(aItensVenda[Len(aItensVenda),nPosTab])

		//So considera a promocao aplicada quando o preco de tabela for maior que zero
		If &("SB0->B0_PRV"+_cTabela) > 0
					
			_nValMax := (aItensVenda[Len(aItensVenda),nPosQtd] * &("SB0->B0_PRV"+_cTabela))-((aItensVenda[Len(aItensVenda),nPosQtd] * &("SB0->B0_PRV"+_cTabela) * _nDescMax) / 100)	//valor maximo de desconto
			_nValPro := aItensVenda[Len(aItensVenda),nPosValI] + aItensVenda[Len(aItensVenda),nPosValD]
		
			If _nValPro - _nValMax > 0
				_nDescMax := (_nValPro - _nValMax) * 100/(aItensVenda[Len(aItensVenda),nPosValI]+aItensVenda[Len(aItensVenda),nPosValD])
			ElseIf _nValPro - _nValMax <= 0
				_nDescMax := 0
			Endif
		EndIf
			
		//Se o desconto digitado for maior que o permitido por produto ou cliente
		If nPerDesc > _nDescMax
			ApMsgAlert(OemToAnsi(STR001)+STR(_nDescMax,5,2)+OemToAnsi(STR002),OemToAnsi(STR003))
			//"O desconto permitido para este produto e de : " ### "Atencao!"
			If !KSenhaU(STR006,.F.)	//"Para permitir o desconto a senha deve ser do Superior ou do Administrador"
				lRet := .F.
			Else	
				lRet := .T.			
			EndIf	
		Else 
			lRet := .T.
		EndIf
		
	Else	//Caso contrario efetua o calculo padrao do KRMS
		
		If SB1->B1_DESCMAX > 0 .And. nPerDesc > SB1->B1_DESCMAX    //Verifica limite maximo de desconto
			MsgAlert(OemToAnsi(STR001)+STR(SB1->B1_DESCMAX)+OemToAnsi(STR002),OemToAnsi(STR003))
			//"O desconto permitido para este produto e de : "+STR(SB1->B1_DESCMAX)+"%","Atencao!"
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	EndIf
	
Else  							//Caso nao permite exibe a mensagem
	MsgAlert(OemToAnsi(STR004)+cCodPro+OemToAnsi(STR005),OemToAnsi(STR003))
	//"O produto "+cCodPro+" nao permite desconto.","Atencao!"
	lRet := .F.
EndIf

RestArea(aAreaSB1)

RestArea(aArea)

Return(lRet)