#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA310   ºAutor  ³Marcos Farineli     º Data ³  21/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera dados do SC5/SC6 quando o parametro de integracao entreº±±
±±º          ³LOJA/FAT estiver ativado                                    º±±
±±º          ³Ajustado  para novo ponto de chamada a partir da precifica  º±±
±±º          ³cao (KEXA020)                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º   Data   ³ 	                  Alteracao	                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º 16/11/00 ³ Ronaldo - Inclusao da gravacao da Cond. de Pagto e do Tipo º±±
±±º          ³ do Cliente					                          	  º±±
±±º          ³                                                            º±±
±±º 31/07/01 ³ Hruschka - Inclusao da gravacao do campo, C6_QTDEMP, para  º±±
±±º          ³ evitar a duplicacao do SC9, caso este pedido seja "libe-   º±±
±±º          ³ rado".                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA310(cEnvelo,cCliente,cLoja,cOper)

Private cNum, cCli, cLj, cOp, aArea, nCont, cNumSC6, cTES
Private cCodSin := GetMv("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINAPRO")))
Private cImFisc     := ALLTRIM(GETMV("MV_IMFISC"))   

aArea  := GetArea()

cNum := cEnvelo
cCli := cCliente
cLj  := cLoja
cOp  := cOper

If cOp == "P"
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial()+cCli+cLj)
		If GetMV("MV_INTLJFT") == .T. .and. SA1->A1_FATBAT == "S"   // Parametro de integracao e Cliente faturando em batch (SA1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se nao encontrar item do envelope no SC6, inclui³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SC6")
			DbOrderNickName("KEXSC61")			
			If !DbSeek(xFilial()+cNum+cCli+cLj)
				CriaSC6(.T.)
			Else
				If cOp == "C"	//Se for cancelamento
					AjustaSC6()
				Else	//Se for alteracao apago os dados do SC6 e SC9 para criar corretamente se algum item for excluido
					cNumSC6 := SC6->C6_NUM
					DelSC6SC9()		//Apaga os itens do SC6 e SC9
					CriaSC6(.F.)		//Cria novamente os itens no SC6 e SC9
				EndIf	
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso nao encontre SC5 correspondente, inclui³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SC5")
			DbSetOrder(1)
			If !DbSeek(xFilial()+cNumSC6) .and. cOp # "C"
				CriaSC5()
			ElseIf DbSeek(xFilial()+SC6->C6_NUM) .and. (cOp == "C" .and. SC6_C6_ENVELO == cNum)  // Caso seja cancelamento
				ExcluiSC5()
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSC6() ºAutor  ³Marcos Farineli     º Data ³  21/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria novo registro no SC6 a partir do PA2/SB1/SF4          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA310 - Especifico KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSC6(lNovo)

Local lGrvSinal := .F.,cUltItem
Local _lCalcImp  := .T.
Local _lSemIVA   := .F.
Local _nTotItem  := 0
Local _nAliqImp  := 0
Local _nPreco    := 0
Local _aTesImpInf:= {}

DbSelectArea("PA2")
DbSetOrder(1)
DbSeek(xFilial()+cNum+cCli+cLj)
If lNovo	//Se for inclusao pega um novo numero do SC6
	cNumSC6 := GetSX8Num("SC5","C5_NUM")	//GetSX8Num("SC6","C6_NUM") - Alterado para buscar o numero do SC5 para nao fugir da sequencia do sistema
EndIf	
SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+cCli+cLj))
   _lCalcImp  := SA1->A1_TIPO $ "1|2"
EndIf
While !Eof() .and. (PA2->PA2_ENVELO == PA1->PA1_ENVELO .and. PA2->PA2_CLIENT == PA1->PA1_CODCLI .and. PA2->PA2_LOJA == PA1->PA1_LOJA);
                    .and. (PA2->PA2_FILIAL == PA1->PA1_FILIAL)
                    
   lGrvSinal := .T.                 
   cUltItem  := PA2->PA2_ITEM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona para obter informacoes do produto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial()+PA2->PA2_PRODUT)
	cTes := SB1->B1_TS


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no preco do produto              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SB0")
	DbSetOrder(1)
	DbSeek(xFilial("SB0")+PA2->PA2_PRODUT)
	
	cTES := IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona para obter info do TES³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial()+cTES)

    //TES isento de imposto ou IVA 0%
    If cPaisLoc == "SAL"
       _aTesImpInf  := TesImpInf(cTES)
       If (Len(_aTesImpInf) == 0 .Or. !_lCalcImp .Or. Lj010ImpZero(_aTesImpInf))
          SFB->(DbSetOrder(1))
          If SFB->(DbSeek(xFilial("SFB")+"IVA"))
             _nAliqImp  := SFB->FB_ALIQ
          EndIf
          _nPreco    := PA2->PA2_VRUNIT
          _nPreco    := Round((_nPreco/(1+(_nAliqImp/100))),2)
          _nTotItem  := _nPreco * PA2->PA2_QUANT
          _lSemIVA    := .T.
       EndIf   
    EndIf    
	
	DbSelectArea("SC6")
	RecLock("SC6",.T.)
	SC6->C6_FILIAL  := xFilial()
	SC6->C6_NUM     := cNumSC6
	SC6->C6_PRODUTO := PA2->PA2_PRODUT
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³	O Campo SM0->M0_DESZOSE serve para informar o codigo secundario para Zona Franca, utilizado 		³
	//³	exclusivamente para usuarios do modulo de importacao (SIGAEIC), so que no KRMS sera 				³
	//³	utilizado para controlar o almoxarifado da empresa na precificacao conforme da RETES.				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If Empty(SM0->M0_DESZOSE)
		SC6->C6_LOCAL   := SB1->B1_LOCPAD
	Else
		SC6->C6_LOCAL   := Left(AllTrim(SM0->M0_DESZOSE),2)
	Endif	
	SC6->C6_DESCRI  := SB1->B1_DESC
	SC6->C6_ITEM    := PA2->PA2_ITEM
	SC6->C6_UM      := SB1->B1_UM
	SC6->C6_SEGUM   := SB1->B1_SEGUM
	SC6->C6_QTDVEN  := PA2->PA2_QUANT
	SC6->C6_QTDEMP  := PA2->PA2_QUANT       // Incluido em 31/07/2001
	SC6->C6_ENVELO  := PA2->PA2_ENVELO
	//Se o TES nao tiver IVA ou IVA 0% ou cliente Isento ou IVA Zero
	If cPaisLoc == "SAL" .And. _lSemIVA
	   SC6->C6_PRCVEN  := _nPreco      
	   SC6->C6_VALOR   := _nTotItem            	   
	Else
	   SC6->C6_PRCVEN  := PA2->PA2_VRUNIT
	   SC6->C6_VALOR   := (PA2->PA2_VRUNIT*PA2->PA2_QUANT)	
	EndIf   
	SC6->C6_TES     := cTES
	SC6->C6_CF      := SF4->F4_CF
	SC6->C6_CLI     := PA2->PA2_CLIENT
	SC6->C6_LOJA    := PA2->PA2_LOJA
	SC6->C6_ENTREG  := dDataBase
	If !Empty(PA2->PA2_BRINDE) .Or. IIf(cPaisLoc == "SAL",_lSemIVA,.F.)
		SC6->C6_PRUNIT  :=	SC6->C6_PRCVEN
	Else		
		SC6->C6_PRUNIT  := VERTAB(2)		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
												// 1 - Retorna o numero da Tabela que esta sendo utilizada
												// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_
	EndIf	
	
	If cPaisLoc <> "BRA" // Chile e Mexico usam geracao de NF
		SC6->C6_GERANF  := "S"
	EndIf
	
	MsUnlock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao exista SC9, inclui³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC9")
	DbSetOrder(1)
	If !DbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
		RecLock("SC9",.T.)
		SC9->C9_FILIAL  := SC6->C6_FILIAL
		SC9->C9_PEDIDO  := cNumSC6
		SC9->C9_LOCAL   := SC6->C6_LOCAL	//SB1->B1_LOCPAD
		SC9->C9_DATALIB := dDataBase
		SC9->C9_ITEM    := SC6->C6_ITEM
		SC9->C9_QTDLIB  := SC6->C6_QTDVEN
		SC9->C9_ENVELO  := SC6->C6_ENVELO
		SC9->C9_PRCVEN  := SC6->C6_PRCVEN
		SC9->C9_SEQUEN  := "01"
		SC9->C9_CLIENTE := SC6->C6_CLI
		SC9->C9_LOJA    := SC6->C6_LOJA
		SC9->C9_NFISCAL := SC6->C6_NOTA
		SC9->C9_SERIENF := SC6->C6_SERIE
		SC9->C9_PRODUTO := SC6->C6_PRODUTO
		SC9->C9_GRUPO   := SB1->B1_GRUPO
		MsUnlock()
	EndIf
	
	DbSelectArea("PA2")
	DbSkip()
End

If cPaisLoc <> "BRA" // se for Chile e ou Mexico

	//Lancar Sinal Negativo	se parametro MV_IMFISC $ "AF"		
	If PA1->PA1_SINAL > 0 .And. lGrvSinal .And. cImFisc $ "A|F"

		cUltItem	:= StrZero(Val(cUltItem) + 1,2)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+cCodSin)
		
		cTes := IIF(Empty(SB1->B1_TS),GetMv("MV_SINATES"),SB1->B1_TS)

		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial()+cTES)
		
		DbSelectArea("SC6")
		RecLock("SC6",.T.)
		SC6->C6_FILIAL  := xFilial()
		SC6->C6_NUM     := cNumSC6
		SC6->C6_PRODUTO := SB1->B1_COD
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
		//³	O Campo SM0->M0_DESZOSE serve para informar o codigo secundario para Zona Franca, utilizado 		³
		//³	exclusivamente para usuarios do modulo de importacao (SIGAEIC), so que no KRMS sera 				³
		//³	utilizado para controlar o almoxarifado da empresa na precificacao conforme da RETES.				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		If Empty(SM0->M0_DESZOSE)
			SC6->C6_LOCAL   := SB1->B1_LOCPAD
		Else
			SC6->C6_LOCAL   := Left(AllTrim(SM0->M0_DESZOSE),2)
		Endif	
		SC6->C6_DESCRI  := SB1->B1_DESC
		SC6->C6_ITEM    := cUltItem
		SC6->C6_UM      := SB1->B1_UM
		SC6->C6_SEGUM   := SB1->B1_SEGUM
		SC6->C6_QTDVEN  := 1
		SC6->C6_QTDEMP  := 1                      // Incluido em 31/07/2001
		SC6->C6_ENVELO  := PA1->PA1_ENVELO
		SC6->C6_PRCVEN  := (-1) * PA1->PA1_SINAL
		SC6->C6_VALOR   := (-1) * PA1->PA1_SINAL
		SC6->C6_TES     := cTES
		SC6->C6_CF      := SF4->F4_CF
		SC6->C6_CLI     := PA1->PA1_CODCLI
		SC6->C6_LOJA    := PA1->PA1_LOJA
		SC6->C6_ENTREG  := dDataBase		
   	    SC6->C6_GERANF  := "S"
			
		MsUnlock()
		
		DbSelectArea("SC9")
		DbSetOrder(1)
		If !DbSeek(xFilial()+SC6->C6_NUM+SC6->C6_ITEM)
			RecLock("SC9",.T.)
			SC9->C9_FILIAL  := SC6->C6_FILIAL
			SC9->C9_PEDIDO  := cNumSC6
			SC9->C9_LOCAL   := SC6->C6_LOCAL	//SB1->B1_LOCPAD
			SC9->C9_DATALIB := dDataBase
			SC9->C9_ITEM    := SC6->C6_ITEM
			SC9->C9_QTDLIB  := SC6->C6_QTDVEN
			SC9->C9_ENVELO  := SC6->C6_ENVELO
			SC9->C9_PRCVEN  := SC6->C6_PRCVEN
			SC9->C9_SEQUEN  := "01"
			SC9->C9_CLIENTE := SC6->C6_CLI
			SC9->C9_LOJA    := SC6->C6_LOJA
			SC9->C9_NFISCAL := SC6->C6_NOTA
			SC9->C9_SERIENF := SC6->C6_SERIE
			SC9->C9_PRODUTO := SC6->C6_PRODUTO
			SC9->C9_GRUPO   := SB1->B1_GRUPO
			MsUnlock()
		EndIf		
	Endif	
Endif

If lNovo	
	ConfirmSX8()
EndIf	

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSC6 ºAutor  ³Marcos Farineli     º Data ³  21/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acerta os valores do SC6 a partir dos novos dados do PA2    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA310 - Especifico KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSC6()

cNumSC6 := SC6->C6_NUM  // Numero do Pedido

DbSelectArea("PA2")
DbSetOrder(1)
DbSeek(xFilial("PA2")+cNum+cCli+cLj) // Numero do Envelope
nCont := 1
While !Eof() .and. (PA2->PA2_ENVELO == PA1->PA1_ENVELO .and. PA2->PA2_CLIENT == PA1->PA1_CODCLI) ;
              .and. (PA2->PA2_FILIAL == PA1->PA1_FILIAL)

	DbSelectArea("SC6")
	DbOrderNickName("KEXSC61")
	If DbSeek(xFilial("SC6")+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ITEM)
		If cOp == "P" .and. Empty(SC6->C6_NOTA) .and. Empty(SC6->C6_SERIE) // Somente atualiza se ainda nao estiver faturado
			RecLock("SC6",.F.)
			SC6->C6_QTDVEN  := PA2->PA2_QUANT
			SC6->C6_QTDEMP  := PA2->PA2_QUANT			
			SC6->C6_ENVELO  := PA2->PA2_ENVELO
			SC6->C6_PRCVEN  := PA2->PA2_VRUNIT
			SC6->C6_VALOR   := (PA2->PA2_VRUNIT*PA2->PA2_QUANT)
			SC6->C6_ENTREG  := dDataBase
			MsUnlock()
		ElseIf cOp == "C"
			RecLock("SC6",.F.)
			DbDelete()
			MsUnlock()
		EndIf
	ElseIf cOp == "P"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona para obter informacoes do produto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial()+PA2->PA2_PRODUT)
		cTes := SB1->B1_TS

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no preco do produto              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB0")
		DbSetOrder(1)
		DbSeek(xFilial("SB0")+PA2->PA2_PRODUT)
		
		cTES := IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona para obter info do TES³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial()+cTES)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao encontrou o item inclui³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SC6")
		RecLock("SC6",.T.)
		SC6->C6_FILIAL  := xFilial()
		SC6->C6_NUM     := cNumSC6
		SC6->C6_PRODUTO := PA2->PA2_PRODUT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
		//³	O Campo SM0->M0_DESZOSE serve para informar o codigo secundario para Zona Franca, utilizado 		³
		//³	exclusivamente para usuarios do modulo de importacao (SIGAEIC), so que no KRMS sera 				³
		//³	utilizado para controlar o almoxarifado da empresa na precificacao conforme da RETES.				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		If Empty(SM0->M0_DESZOSE)
			SC6->C6_LOCAL   := SB1->B1_LOCPAD
		Else
			SC6->C6_LOCAL   := Left(AllTrim(SM0->M0_DESZOSE),2)
		Endif	
		SC6->C6_DESCRI  := SB1->B1_DESC
		SC6->C6_ITEM    := PA2->PA2_ITEM
		SC6->C6_UM      := SB1->B1_UM
		SC6->C6_SEGUM   := SB1->B1_SEGUM
		SC6->C6_QTDVEN  := PA2->PA2_QUANT
		SC6->C6_QTDEMP  := PA2->PA2_QUANT		
		SC6->C6_ENVELO  := PA2->PA2_ENVELO
		SC6->C6_PRCVEN  := PA2->PA2_VRUNIT
		SC6->C6_VALOR   := (PA2->PA2_VRUNIT*PA2->PA2_QUANT)
		SC6->C6_TES     := cTES
		SC6->C6_CF      := SF4->F4_CF
		SC6->C6_CLI     := PA2->PA2_CLIENT
		SC6->C6_LOJA    := PA2->PA2_LOJA
		SC6->C6_ENTREG  := dDataBase
		If !Empty(PA2->PA2_BRINDE)
			SC6->C6_PRUNIT  :=	SC6->C6_PRCVEN
		Else		
			SC6->C6_PRUNIT  := VERTAB(2)		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
												// 1 - Retorna o numero da Tabela que esta sendo utilizada
												// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_
		EndIf	
		If cPaisLoc <> "BRA" // Chile e Mexico
			SC6->C6_GERANF  := "S"
		EndIf
		
		MsUnlock()		
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao exista SC9, inclui³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC9")
	DbSetOrder(1)
	If !DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
		If Empty(SC6->C6_NOTA) .and. Empty(SC6->C6_SERIE)  // Ou seja, somente atualiza se ainda nao estiver faturado
			RecLock("SC9",.T.)
			SC9->C9_FILIAL  := SC6->C6_FILIAL
			SC9->C9_LOCAL   := SC6->C6_LOCAL				
			SC9->C9_PEDIDO  := cNumSC6
			SC9->C9_DATALIB := dDataBase
			SC9->C9_ITEM    := SC6->C6_ITEM
			SC9->C9_QTDLIB  := SC6->C6_QTDVEN
			SC9->C9_ENVELO  := SC6->C6_ENVELO
			SC9->C9_PRCVEN  := SC6->C6_PRCVEN
			SC9->C9_SEQUEN  := "01"
			SC9->C9_CLIENTE := SC6->C6_CLI
			SC9->C9_LOJA    := SC6->C6_LOJA
			SC9->C9_PRODUTO := SC6->C6_PRODUTO
			MsUnlock()
		EndIf
	Else
		If cOp == "P" .and. Empty(SC6->C6_NOTA) .and. Empty(SC6->C6_SERIE)
			RecLock("SC9",.F.)
			SC9->C9_QTDLIB  := SC6->C6_QTDVEN
			SC9->C9_PRCVEN  := SC6->C6_PRCVEN
			MsUnlock()
		ElseIf cOp == "C"
			RecLock("SC9",.F.)
			DbDelete()
			MsUnlock()
		EndIf
	EndIf
	
	DbSelectArea("PA2")
	DbSkip()
End

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSC5() ºAutor  ³Marcos Farineli     º Data ³  21/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria SC5 a partir dos dados do PA1                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA310 - Especifico KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSC5()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona para obter informacoes do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial()+PA1->PA1_CODCLI+PA1->PA1_LOJA)

RecLock("SC5",.T.)
SC5->C5_FILIAL  := xFilial("SC5")
SC5->C5_NUM     := cNumSC6           // Vem definido das funcoes CriaSC6 ou Ajusta SC6 - e Private
SC5->C5_TIPO    := "N"
SC5->C5_TIPOCLI := SA1->A1_TIPO
If !Empty(SA1->A1_COND)
	SC5->C5_CONDPAG := SA1->A1_COND
Else
	SC5->C5_CONDPAG :=  "001"
EndIf
SC5->C5_CLIENTE := SC6->C6_CLI
SC5->C5_FILIAL  := SC6->C6_FILIAL
SC5->C5_LOJAENT := SC6->C6_LOJA
SC5->C5_LOJACLI := SC6->C6_LOJA
SC5->C5_VEND1   := PA1->PA1_VEND
//SC5->C5_TABELA  := "1"
If Len(TamSX3("C5_KODTAB")) # 0
	SC5->C5_KODTAB	:= "1"
EndIf	
SC5->C5_LIBEROK := "S"
SC5->C5_TIPLIB  := "1"
SC5->C5_MOEDA   :=  1
SC5->C5_EMISSAO := dDataBase
SC5->C5_TXMOEDA := 1
If cPaisLoc <> "BRA"
	SC5->C5_TIPOREM := "0"
EndIf
MsUnlock()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExcluiSC5 ºAutor  ³Marcos Farineli     º Data ³  21/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o SC5 por cancelamento dos itens no SC6/9            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA310 - Especifico KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExcluiSC5()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reposiciona para ver se deve deletar o SC5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SC6")
DbSetOrder(1)
If !DbSeek(xFilial()+cNumSC6)
	DbSelectArea("SC5")
	DbSetOrder(1)
	If DbSeek(xFilial()+cNumSC6)
		RecLock("SC5",.F.)
		DbDelete()
		MsUnlock()
	EndIf
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DelSC6SC9 ºAutor  ³Ronaldo Ricardo	 º Data ³  01/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o SC6 e SC9 quando for reprecificacao para incluir   º±±
±±º          ³corretamente os itens caso seja incluido algum item novo.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA310 - Especifico KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelSC6SC9()

Local cPedido

DbSelectArea("SC6")
DbOrderNickName("KEXSC61")
DbSeek(xFilial("SC6")+cNum+cCli+cLj)
While !SC6->(Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_ENVELO == cNum .And. ;
		SC6->C6_CLI == cCli .And. SC6->C6_LOJA == cLj
	
	cPedido := SC6->C6_NUM		
	RecLock("SC6",.F.)
	DbDelete()
	MsUnlock()

	SC6->(DbSkip())
End			

DbSelectArea("SC9")
DbSetOrder(1)
DbSeek(xFilial("SC9")+cPedido)
While !SC9->(Eof()) .And. SC9->C9_FILIAL == xFilial("SC9") .And. SC9->C9_PEDIDO == cPedido

	RecLock("SC9",.F.)
	DbDelete()
	MsUnlock()
	
	SC9->(DbSkip())
End

Return