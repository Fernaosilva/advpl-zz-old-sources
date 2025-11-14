#include "rwmake.ch"
#INCLUDE "KEXG100.CH"

/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³ Leandro Degaspari   ³ Analista    ³ Mauricio CAnalle      ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXG100              ³ Data Inicio ³   02/05/2001             ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±± Objetivo: Validar o desconto informado no item na venda balcão, percentual
 ±± e valor, para que não seja maior que o desconto maximo do SB1->B1_DESCMAX
 ±± Parametro nTipo:        
 ±± 1 - Percentual informado                                                   
 ±± 2 - Valor do desconto informado                                           
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/          

Function KEXG100(nTipo)

Local lRet     := .t.
Local nPosPrd 
Local nPosVal 
Local nPosQtd 
Local aArea   
Local cCodPro 
Local nPerDesc
Local nVlrTot 
Local _lKDesSal		 := GetNewPar("MV_KDESSAL",.F.)
Local _nDescMax		 := 0
Local nPosTab, nPosPre, nPosValI, nPosValD
Local _cTabela       := "1"
Local _nValMax := 0, _nValPro := 0

If Alltrim(FunName()) $ "LOJA010|LOJA020|LOJA021"
	nPosPrd  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRODUTO" })  // Ponteiro do Acols 
	nPosVal  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRCTAB" })  // Ponteiro do Acols
	nPosQtd  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "L2_QUANT" })  // Ponteiro do Acols
	aArea    := GetArea()
	cCodPro  := Acols[n,nPosPrd]  // Cod. do produto                                                                          
	nPerDesc := 0
	nVlrTot  := Acols[n,nPosVal] * Acols[n,nPosQtd] // Preco original do item                                                                                                       
	
	If nTipo = 1
	   nPerDesc := M->L2_DESC // % de Desconto informado
	Else 
	   nPerDesc := Round((M->L2_VALDESC * 100)/nVlrTot,2)   // Calculo do % de desconto
	Endif   

	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cCodPro)
	If SB1->B1_PERMPRO == "S"   //Verifica se o produto permite desconto
	
		//Efetua calculo do desconto conforme regra definida pelo cliente RAF - El Salvador
		If _lKDesSal
		
			nPosTab	 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TABELA"})		
			nPosPre  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})		
			nPosValI := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
			nPosValD := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALDESC"})
			
			If SA1->A1_DESCMAX < SB1->B1_DESCMAX	//Se o menor desconto for do cliente
				_nDescMax := SA1->A1_DESCMAX
			Else	//Se o menor desconto for do produto
				_nDescMax := SB1->B1_DESCMAX
			EndIf

			DbSelectArea("SB0")
			DbSetOrder(1)
			DbSeek(xFilial("SB0")+aCols[N,nPosPrd])
			
			_cTabela := Alltrim(aCols[N,nPosTab])
			
			//So considera a promocao aplicada quando o preco de tabela for maior que zero
			If &("SB0->B0_PRV"+_cTabela) > 0
			
				_nValMax := (aCols[N,nPosQtd] * &("SB0->B0_PRV"+_cTabela))-((aCols[N,nPosQtd] * &("SB0->B0_PRV"+_cTabela) * _nDescMax) / 100)	//valor maximo de desconto
				_nValPro := aCols[N,nPosValI] + aCols[N,nPosValD]

				If _nValPro - _nValMax > 0			
					_nDescMax := (_nValPro - _nValMax) * 100/(aCols[N,nPosValI]+aCols[N,nPosValD])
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
	
	RestArea(aArea)	
Endif

Return(lRet)