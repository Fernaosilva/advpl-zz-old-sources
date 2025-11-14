#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF070    ºAutor  ³Ronaldo 			     º Data ³  11/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para ajusta os valores quando for aplicada º±±
±±º		    ³a fidelidade, porque nao atualizava a variavel nVlrTot.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXF070()

Local _nV
Local _nposIPI     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIPI"})         
Local _nposPTot    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
Local _nValIpi     := 0, _nValBase := 0
Local _nDescLoj    := 0
Local _nValUni     := 0
Local _nPrecTab    := 0
Local aFidel       := {}

Local _nposProd    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Local _nposDesc    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESCRI"})
Local _nposQuant   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_QUANT"})
Local _nposPunit   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})
Local _nposTes     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TES"})
Local _nposCF      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CF"})
Local _nposUM      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_UM"})
Local _nposLoc     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCAL"})
Local _nposVDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALDESC"})
Local _nposPDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESC"})
Local _nposVEND    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VEND"})
Local _nposTAB     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TABELA"})
Local _nposGRA     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_GRADE"})
Local _nposPTAB    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRCTAB"})
Local _nposEnvelo  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Local _nposCliEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})
Local _nposLojEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})
Local _nposLoteCtl := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOTECTL"})
Local _nposNLote   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NLOTE"})
Local _nPosLocaliz := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCALIZ"})
Local _nposNSerie  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NSERIE"})
Local _nposKit     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_KIT"})
Local _nposBrin    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINDE"})
Local _nposPA2Item := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PA2ITEM"})
Local _nPosFidBrin := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINFID"})
Local _nPosReserva := aScan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_RESERVA"})
Local _nPosLojaRes := aScan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJARES"})
Local _nS

For _nV := 1 to Len(aCols)
	If !aCols[_nV,Len(aHeader)+1]
	   If _nposIPI > 0
		  _nValIpi  += aCols[_nV,_nposIPI]
	   EndIf	                         
	   If _nposPTot > 0            
	      If FunName() $ "LOJA010" .And. ProcName(2) $ "LJW010DESC"              // Mauricio 03/12/04
    		  _nValBase += If(aCols[_nV,_nposPTot] > 0, aCols[_nV,_nposPTot], 0) // nao considera os itens negativos
    		                                                                     // para base de calculo do desconto     
    	  Else	  
    		  _nValBase += aCols[_nV,_nposPTot] // considera os itens negativos para o total da venda
    	  Endif	  
	   EndIf	  
	EndIf
Next _nV

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao da fidelidade neste PE porque caso a premiacao seja    ³
//³desconto deve recalcular os impostos variaveis - Localizacoes      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc != "BRA" .And. FunName() $ "LOJA010" .And. ProcName(2) # "LJW010DESC"
	_nValBase += nValTotIV    //Impostos variaveis
	If oFolder:nOption == 1
		
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Inicializa as variaveis para para credito do valor do brinde para  ³
      //³(El Salvador e Guatemala).                                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Alltrim(FunName()) == "LOJA010" .And. cPaisLoc $ ("SAL|GUA|NIC")
			nCredito := 0
			lTroca := .F.		//	nEntrada := nValorBase
		Endif
		
		aFidel := KEXA940(.T.)
		If Len(aFidel) > 0
			If aFidel[1][1] <> "N"
				If aFidel[1][2] == "P"		//Se o premio da Fidelidade for percentual de desconto
					_nDescLoj  := IIf(_nValBase - nVlrLiq < 0,0,_nValBase - nVlrLiq)
					_nValFid   := Round((_nValBase - _nDescLoj) * aFidel[1][3]/100,nDecimais)
					aImps      := RoteiroCalc(_nValBase,(_nDescLoj + _nValFid))
					nVlrLiq    := (_nValBase - (_nDescLoj + _nValFid)) + Round(nValTotIV,nDecimais)
					_nValBase  -= _nValFid
				ElseIf aFidel[1][2] == "V"		//Se o premio da Fidelidade for valor de desconto
					_nDescLoj  := IIf(_nValBase - nVlrLiq < 0,0,_nValBase - nVlrLiq)
					_nValFid   := aFidel[1][3]
					aImps      := RoteiroCalc(_nValBase,(_nDescLoj + _nValFid))
					nVlrLiq    := (_nValBase - (_nDescLoj + _nValFid)) + Round(nValTotIV,nDecimais)
					_nValBase  -= _nValFid
				ElseIf aFidel[1][2] == "B"		//Se o premio da Fidelidade for um Brinde, adiciona no acols
					AADD(aCols,Array(Len(aHeader)+1))
					n := Len(aCols)
					aCols[n,Len(aHeader)+1] := .F.
					
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1") + aFidel[1][3])
					
					_nValUni := aFidel[1][6]
					
					dbSelectArea("SB0")
					dbSetOrder(1)
					dbSeek(xFilial("SB0") + aFidel[1][3])
					_nPrecTab := SB0->B0_PRV1
					
					// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
					// vazia. - Kelly Christine.
					// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
					If Empty(aCols[N,_nPosTES])
						aCols[N,_nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS)
					EndIf
					
					dbSelectArea("SF4")
					dbSetOrder(1)
					dbSeek(xFilial("SF4")+aCols[N,_nPosTES])
					
					aCols[N,_nPosCF]     := SF4->F4_CF
					aCols[N,_nPosProd]   := SB1->B1_COD     // Produto
					aCols[N,_nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
					aCols[N,_nPosQuant]  := aFidel[1][4]     // Quantidade do Brinde
					aCols[N,_nPosPUnit]  := _nValUni             // Valor Unitario
					aCols[N,_nPosUM]     := SB1->B1_UM
					aCols[N,_nPosLoc]    := SB1->B1_LOCPAD
					aCols[N,_nPosPTot]   := Round(_nValUni * aCols[N,_nPosQuant],nDecimais)
					aCols[N,_nPosVDESC]  := 0
					aCols[N,_nPosPDESC]  := 0
					aCols[N,_nPosVEND]   := IIF(Empty(aCols[N,_nPosVEND]),SA3->A3_COD,aCols[N,_nPosVEND])
					aCols[N,_nPosLoteCtl]:= ""
					aCols[N,_nPosNLote]  := ""
					aCols[N,_nPosLocaliz]:= ""
					aCols[N,_nPosNSerie] := ""
					_nPrecTab := VERTAB(2) 		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
					// 1 - Retorna o numero da Tabela que esta sendo utilizada
					// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
					aCols[N,_nPosPTAB]   := _nValUni
					//aCols[N,_nPostab]    := LJ010DisTb() rafael
					aCols[N,_nPosCliEnv] := ""
					aCols[N,_nPosLojEnv] := ""          // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
					aCols[N,_nPosEnvelo] := ""          // 1 Grava o N.do Envelope
					aCols[N,_nPosPA2Item]:= ""			   // Item do PA2
					aCols[N,_nPosKit]    := ""   	      // 2 Grava "S" se for Kit.
					aCols[N,_nPosBrin]   := ""          // 3 Grava o Produto que originou com Brinde
					aCols[N,_nPosFidBrin]:= "S"			 //Marca que foi dado um brinde da Fidelidade
					aCols[N][_nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
					aCols[N][_nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
					
					n := Len(aCols)
					
					//Variaveis para acertar o valor do orcamento
					nEntrada 	:= nEntrada 	+ aCols[N,_nPosPTot]
					_nValBase   := nValorBase   + aCols[N,_nPosPTot]
				EndIf
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Colocar o brinde como credito para (El Salvador Guatemala) e habilitar  ³
		//³como troca para considerar o brinde como credito.			               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc $ ("SAL|GUA|NIC")
			For _nS := 1 to Len(aCols)
				If !aCols[_nS,Len(aHeader)+1] .And. (!Empty(aCols[_nS,_nposBrin]) .Or. !Empty(aCols[_nS,_nPosFidBrin]))
					nCredito := nCredito + aCols[_nS,_nposPTot]
					nEntrada := nValorBase - aCols[_nS,_nposPTot]
					lTroca := .T.
				EndIf
			Next _nS
		EndIf
		
		//Se aplica fidelidade na mudanca entre os folders 2 e 3, manter os valores da tela
	ElseIf oFolder:nOption >= 2 .And. _lApliFid
		_nValBase  := nValorBase + nCredito	+ nVlrDesc //NAO RETIRAR
		_nValIpi   := 0
	EndIf
EndIf                       

Return({_nValBase,_nValIpi})
