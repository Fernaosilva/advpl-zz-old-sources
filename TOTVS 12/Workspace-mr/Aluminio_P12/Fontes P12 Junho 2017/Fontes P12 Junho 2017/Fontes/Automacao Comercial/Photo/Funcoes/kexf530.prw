#include "rwmake.ch"   
#include "KEXF530.ch"   
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KEXF530 ³ Autor ³ Almeida               ³ Data ³ 20/02/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do Desconto Maximo para o cliente, usado nas     ³±±
±±³          ³ vendas Balcao e Rapida.                                    ³±±
±±³          ³ Segue o seguinte criterio:                                 ³±±
±±³          ³                                                            ³±±
±±³          ³ 1) Valida o Desconto Maximo Total em funcao do desconto    ³±±
±±³          ³    concedido por item.                                     ³±±
±±³          ³    Para o item ter desconto e necessario o B1_PERMPRO = "S"³±±
±±³          ³    e SB1_DESCMAX <> 0                                      ³±±
±±³          ³    Brindes nao entram no calculo do desconto.			  ³±±
±±³          ³ 2) Valida o Desconto Maximo para o caixa na Venda Balcao   ³±±
±±³          ³    podendo ser liberado por senha. Na Venda Rapida a vali- ³±±
±±³          ³    dacao e feita pelo padrao e nao e liberado por senha.   ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³12.07.05³083975³Caixa com permissao de desconto mediante  ³±±
±±³            ³        ³      ³senha do superior, a tela de autorizacao  ³±±
±±³            ³        ³      ³de senha estava aparecendo ao digitar a % ³±±
±±³            ³        ³      ³de desconto e ao finalizar a venda na     ³±±
±±³            ³        ³      ³pasta recebimentos.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF530(nDescPer,nDescLoj,nVlrTot,cAutorDesc,aDesc)

Local aArea			 := GetArea()
Local aAreaSB1		 := SB1->(GetArea())
Local lDescOk      :=  .T.
Local nDescMax     :=  0
Local nSomaMax     :=  0
Local nSomaDes     :=  0
Local nPercDes     :=  0
Local nPosProd     :=  0
Local nPosQuant    :=  0
Local nposPunit    :=  0
Local nPosPTot     :=  0
Local nPosVDESC    :=  0
Local nPosPDESC    :=  0
Local nPosBrin     :=  0
Local nY           :=  0
Local lKodaDes	   := GetNewPar("MV_KODADES",.F.)		// Parametro que Abilita a utilizacao de nossas funcoes.
Local lBrinde	   := .F.
Local nItem		   :=  0
Local _lKDesSal	   := GetNewPar("MV_KDESSAL",.F.)
Local aDesc        := {}
Local cAutorDesc

If _lKDesSal .And. nDescPer > 0
	ApMsgAlert(OemToAnsi(STR0011+CHR(13)+STR0012),OemToAnsi(STR0013))
	//"O sistema não está habilitado para trabalhar com desconto no total." ### "Verifique o parametro MV_KDESSAL." ### "Atenção"
	If Alltrim(FunName()) $ "LOJA220|KEXA010"		//Venda Rapida	
		nDescTotal := 0
		nDesPerTot := 0
	EndIf
	Return(.F.)
EndIf

If Alltrim(FunName()) $ "LOJA220|KEXA010"		//Venda Rapida
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao for utilizar as novas regras de desconto sai da rotina  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lKodaDes
		RestArea(aArea)
		Return(lDescOk)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o  valor de desconto valido para o caixa atual ³
	//³em funcao dos descontos concedidos nos itens.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nY = 1 to Len(aItensVenda)
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o item nao e um brinde.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lBrinde := .F.
		nItem := Ascan(aItensPA2, { |x| Upper(x[4])+Str(x[5]) == Upper(aItensVenda[nY,3])+Str(aItensVenda[nY,1]) })
		If nItem > 0
			If aItensPA2[nItem,9] == "S"
				lBrinde := .T.
			EndIf
		EndIf
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+aItensVenda[nY,3])
		
		If SB1->B1_PERMPRO == "S"	 .And. !lBrinde
			
			If SB1->B1_DESCMAX <> 0
				//           Preco Unit * Quantidade * Max. de Desconto
				nSomaMax += NoRound((aItensVenda[nY,8] * aItensVenda[nY,2]+ aItensVenda[nY,6]) * SB1->B1_DESCMAX /100 , 2 )
			Else
				//           Preco Unit * Quantidade
				nSomaMax += NoRound( (aItensVenda[nY,8] + aItensVenda[nY,6] - 0.01 ) * aItensVenda[nY,2])
			Endif
			
			nSomaDes += aItensVenda[nY,6]
			
		Endif
		
	Next nY
	
	nDescMax := nSomaMax - nSomaDes
	nPercDes := NoRound(nSomaMax*100/(nVlrTot),2) - NoRound(nSomaDes*100/(nVlrTot),2)
	
Else		//Venda Balcao e Troca
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³So executa quando for atraves da digitacao do percentual de desconto       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	If !(Alltrim(Upper(ProcName(2))) = "LJW010DESC")
//		Return(.T.)
//	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao for utilizar as novas regras de desconto executa a validacao padrao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lKodaDes
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida o  valor de desconto valido para o caixa atual.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nDescloj > LjGetProfile( "DESCVAL" )
			//	#DEFINE STR0001 "Valor do desconto nao permitido para o caixa atual."
			// #DEFINE STR0002 "Desconto nao autorizado"
			MsgStop( OemToAnsi( STR0001 ), OemToAnsi( STR0002 ) )
			lDescOk := .F.
		Else
			If nDescPer > LjGetProfile( "DESCPER" ) 					// Validacao do desconto em %
				//#DEFINE STR0003 "Percentual do Desconto nao e permitido para o caixa atual"
				//#DEFINE STR0002 "Desconto nao autorizado"
				MsgStop( OemToAnsi( STR0003 ), OemToAnsi( STR0002 ) )
				lDescOk := .F.
			EndIf
		Endif
		RestArea(aArea)
		Return(lDescOk)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o  valor de desconto valido para o caixa atual ³
	//³em funcao dos descontos concedidos nos itens.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosProd    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
	nPosQuant   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_QUANT"})
	nposPunit   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})
	nPosPTot    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
	nPosVDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALDESC"})
	nPosPDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESC"})
	nPosBrin    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINDE"})
	
	For nY = 1 to Len(Acols)
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+aCols[nY,nPosProd])
		
		If Empty(aCols[nY,nPosBrin]) .and. !aCols[nY,Len(aHeader)+1] .and. SB1->B1_PERMPRO == "S"
			
			If SB1->B1_DESCMAX <> 0
				//           Preco Unit * Quantidade * Max. de Desconto
				nSomaMax += NoRound((aCols[nY,nposPunit] * aCols[nY,nPosQuant] + aCols[nY,nPosVDESC]) * SB1->B1_DESCMAX /100 , 2 )
			Else
				//           Preco Unit * Quantidade
				nSomaMax += NoRound( (aCols[nY,nposPunit] + aCols[nY,nPosVDESC] - 0.01 ) * aCols[nY,nPosQuant])
			Endif
			
			nSomaDes += aCols[nY,nPosVDESC]
			
		Endif
		
	Next nY
	
	nDescMax := nSomaMax - nSomaDes
	nPercDes := NoRound(nSomaMax*100/(nVlrTot),2) - NoRound(nSomaDes*100/(nVlrTot),2)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao permite aplicar o desconto se ultrapassar o limite maximo.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nDescloj > nDescMax
	//#DEFINE STR0008 "O desconto total ultrapassou o desconto maximo "
	//#DEFINE STR0009 "liberado para cada item."
	//#DEFINE STR0010 "O desconto que pode ser aplicado e de : "
	MsgInfo(OemToAnsi(STR0008)+CHR(13)+OemToAnsi(STR0009)+CHR(13)+;
	OemToAnsi(STR0010)+Transform(nPercDes,"@E 999.99%"),;
	OemToAnsi( STR0002 ) )
	lDescOk:=.f.
Endif

If Alltrim(FunName()) $ "LOJA010|LOJA020|LOJA021"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o valor de desconto valido para o caixa atual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDescOk
		If nDescloj > LjGetProfile( "DESCVAL" )
			// #DEFINE STR0001 "Valor do desconto nao permitido para o caixa atual"
			// #DEFINE STR0002 "Desconto nao autorizado"
			MsgStop( OemToAnsi( STR0001 ), OemToAnsi( STR0002 ) )
			lDescOk := .F.
		Else
			If nDescPer > LjGetProfile( "DESCPER" ) 					// Validacao do desconto em %
				//#DEFINE STR0003 "Percentual do Desconto nao e permitido para o caixa atual"
				//#DEFINE STR0002 "Desconto nao autorizado"
				MsgStop( OemToAnsi( STR0003 ), OemToAnsi( STR0002 ) )
				lDescOk := .F.
			EndIf
		Endif
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ira liberar o desconto pela senha do superior.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lDescOk         //Magh 12/07/05    
	If nDescPer > 0 
		aDesc := {'P',nDescPer}
	Else
    	aDesc := {'V', nDescLoj}
	EndIf 

	If !Ljprofile(11,@cAutorDesc,aDesc,nDescPer,nDescLoj)
		lDescOk := .F.
	Else
		lDescOk := .T.
    Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o desconto nao seja permitido zera as variaveis da Venda Rapida.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $ "LOJA220|KEXA010"
	If !lDescOk
		nDescTotal := 0
		nDesPerTot := 0
	EndIf
EndIf

RestArea(aAreaSB1)
RestArea(aArea)

Return(lDescOk)