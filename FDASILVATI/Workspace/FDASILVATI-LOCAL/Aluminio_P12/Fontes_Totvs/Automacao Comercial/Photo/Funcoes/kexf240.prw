#include "Rwmake.ch"
#include "KEXF240.CH"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³      	           ³ Analista    ³ Ronaldo Ricardo   ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³KEXF240             ³ Data Inicio ³ 17-Abril-2001            ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada na mudanca de folder para verificar se o    ³±±
 ±±³	      ³ valor pago nao e maior que a venda atraves da funcao   	     ³±±
 ±±³	      ³ FechaVend() feita para o Chile. No Brasil este ponto nao e   ³±±
 ±±³	      ³ utilizado por nao ser possivel mudar o valor pago.	     ³±±
 ±±³	      ³                                                              ³±±
 ±±³ Alterado ³Vanderlei Piasse - 15/04/04                                   ³±±
 ±±³          ³Alteracao da verificacao para todos os paises <> de "BRA"     ³±±
 ±±³          ³para nao permitir faturar quando o pagamento do (sinal) for   ³±±
 ±±³          ³maior que o valor dos itens.                                  ³±±
 ±±³ Alterado ³Priscila Prado   - 12/11/04                                   ³±±
 ±±³          ³Alteracao para nao permitir venda quando o valor total da     ³±±
 ±±³          ³venda for menor ou igual a zero. Contempla Nicaragua.         ³±±
 ±±³          ³                                                              ³±±
 ±±³ Alterado ³Priscila Prado   - 19/11/04                                   ³±±
 ±±³          ³Alteracao para o brinde não influenciar no valor da venda     ³±±
 ±±³          ³Contempla Nicaragua.                                          ³±±
 ±±³          ³                                                              ³±±
 ±±³ Alterado ³Machima          - 04/08/05                                   ³±±
 ±±³          ³Preencher o valor de preco de tabela antes de chamar a funcao ³±±
 ±±³          ³Lj010IPI() porque nesta funcao este campo e utilizado para o  ³±±
 ±±³          ³calculo da base do IPI                                        ³±± 
 ±±³ Inclusao ³Danilo Calil     - 23/11/05                                   ³±±
 ±±³          ³Na venda balcao, ao trabalhar com MV_LOCALIZ = "S", verifica  ³±±
 ±±³          ³se nos itens da venda foram informados os campos que          ³±±
 ±±³          ³utilizam o conceito de LOCALIZACAO.                           ³±± 
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXF240( nDescPer , nFolder , oFolder, aPgtos , _nDescLoj , cCondicao , nLiq )  //1 - Orcamento, 2 - Como Pagar, 3 - Recebimentos

Local aArea 	  := GetArea()
Local lRet 		  := .T.
Local cIMFISC     := GetMV("MV_IMFISC")  
Local cProduto    := GetMv("MV_SINAPRO")
Local ni          := 0
Local nPosProd    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Local _nZ
Local _nMax       := 0
Local _nLiq       := 0
Local nMoeda      := IIf(Type("nMoedaCor")#"U",nMoedaCor,1)
Local nDecs       := MsDecimais(nMoeda)
Local _nI, _nSoma := 0
Local _lEnvelope  := .F.
Local cMV_Localiz := SuperGetMV("MV_LOCALIZ") //Parametro que trabalha com o conceito de LOCALIZACAO (Sim ou Nao).
Local lRetorno
Local lItemLocaliz:= .F. 	// Armazena o campo B1_LOCALIZ (Sim ou Nao)
Local cDescri				// Armazena o campo B1_DESC (descricao do produto)	
Local nX					// Controle de Loop

Private aFidel := {}	//Matriz que contem o premio da Fidelidade

Private _nposProd    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Private _nposDesc    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESCRI"})
Private _nposQuant   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_QUANT"})
Private _nposPunit   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})
Private _nposPTot    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
Private _nposTes     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TES"})
Private _nposCF      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CF"})
Private _nposUM      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_UM"})
Private _nposLoc     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCAL"})
Private _nposIPI     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIPI"})
Private _nposICM     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALICM"})
Private _nposISS     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALISS"})
Private _nposVDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALDESC"})
Private _nposPDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESC"})
Private _nposBASE    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASEICM"})
Private _nposVEND    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VEND"})
Private _nposTAB     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TABELA"})
Private _nposGRA     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_GRADE"})
Private _nposPTAB    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRCTAB"})
Private _nposEnvelo  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Private _nposCliEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})
Private _nposLojEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})
Private _nposLoteCtl := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOTECTL"})
Private _nposNLote   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NLOTE"})
Private _nPosLocaliz := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCALIZ"})
Private _nposNSerie  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NSERIE"})
Private _nposKit     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_KIT"})
Private _nposBrin    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINDE"})
Private _nposPA2Item := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PA2ITEM"})
Private _nPosFidBrin := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINFID"})
Private nPosReserva  := aScan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_RESERVA"})
Private nPosLojaRes  := aScan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJARES"})

If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela - Guatemala
	Private _nBasImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP1"})
	Private _nValImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP1"})
	Private _nBasImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP2"})
	Private _nValImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP2"})
	Private _nBasImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP3"})
	Private _nValImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP3"})
	Private _nBasImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP4"})
	Private _nValImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP4"})
	Private _nBasImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP5"})
	Private _nValImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP5"})
	Private _nBasImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP6"})
	Private _nValImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP6"})
	_nLiq  := nLiq
EndIf

Private nValUni   := 0
Private nPrecTab  := 0
Private nNinicial := 0

If Alltrim(FunName()) == "LOJA020"
	Private nDesc      := MSDecimais(1)	// atender localizacoes Chile
Else
	Private nDesc      := MSDecimais( nMoedaCor ) // atender localizacoes Chile
EndIf

If cPaisLoc <> "BRA" 		//Chile - Mexico - Venezuela
	//Verifica se o valor recebido nao e maior que a venda
    If nFolder == 3       
	   If !FechaVend(aPgtos,_nLiq + nVlrAcrs,0,0) 
	      lRet := .F.
	   EndIf

      lRetorno := .T.
      If lRet
      
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Guatemala - Validacao no Folder 3 caso o cliente seja diferente do padrao. ³
         //³ Abre uma janela para digitacao do codigo para liberacao da venda.          ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If cPaisLoc == "GUA"
            If SA1->A1_COD <> Alltrim(GetMV("MV_CLIPAD"))
               If SE4->E4_CORRENT == "S"
                  If Empty(_cCodLib)
                     lRetorno := Autoriza()
                  Endif
               Endif
            Endif
         Endif

      Endif

      If !lRetorno
         RestArea(aArea)
         Return(.F.)      
      Endif
      
	EndIf 
	//Nao permitir faturar quando o sinal for maior que o valor dos itens
	If lRet .AND. cPaisLoc $ "SAL|CHI|GUA|NIC" .AND. oFolder:nOption == 1 .AND. !lTroca
	   If nValorBase <= 0
	      _lEnvelope  := .F.
	      For _nZ := 1 to Len(aCols)			
			If !aCols[_nZ,Len(aHeader)+1]
			   If _lEnvelope  := !Empty(aCols[_nZ][_nPosEnvelo])   
			      Exit
			   EndIf
			EndIf
		  Next _nZ	
		  If _lEnvelope 
		     //"Nao e possivel finalizar um envelope com valor menor ou igual a zero!"		
		     //"Utilize a opcao de Reutilizacao para a efetuar baixa do mesmo." 				
	         MsgStop(STR0004+chr(13)+STR0005)	      
	      Else              
	         //"Nao e possivel efetuar venda com valor menor ou igual a zero!"		
	         MsgStop(STR0006)	      
	      EndIf   
	      Return(.F.)
	   EndIf         
	EndIf
EndIf

If ALLTRIM(cIMFISC) == "D" 
  	For nI := 1 to Len(Acols)
     	If ALLTRIM(cProduto) == Alltrim(aCols[nI,nPosProd]) .AND.  aCols[nI,Len(aHeader)+1]
          //	#DEFINE STR0001 "Este orcamento possui Envelope com Sinal e Nao pode ser Excluido"
        	MsgInfo(STR0001)
      	    lRet := .F.
        Endif 		                                           
     Next nI  
Endif  

If nFolder == 2
	
	If oFolder:nOption == 1		//Somente quando vier do folder 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera o credito da Fidelidade			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_nValFid    := 0
		
		If Alltrim(FunName()) == "LOJA010"
			If _nKodCre > 0		//Verifica se tem credito qdo MV_IMFISC $ "D/E" e sinal maior que o envelope
				lTroca := .T.
				nCredito := _nKodCre
			Else
				lTroca := .F.
				nCredito := 0
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera os brindes da Fidelidade         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For _nZ := 1 to Len(aCols)
			
			If !aCols[_nZ,Len(aHeader)+1]
				
				//Se voltar para o Folder 1 apaga o brinde da Fidelidade
				If aCols[_nZ,_nPosFidBrin] == "S"
					aCols[_nZ,Len(aHeader)+1] := .T.
					nEntrada  := nEntrada - aCols[_nZ,_nposPTot]
					nNinicial := Len(aCols)
					oGet:oBrowse:Refresh()
					AjustaoGet(@nNinicial)
				EndIf
				
				If !aCols[_nZ,Len(aHeader)+1]
					
					//Verifica qual o desconto maximo que pode ser aplicado
					_nMax := _nMax + ( aCols[_nZ,_nposQuant] * 0.01)
					
				EndIf
				
			EndIf
			
		Next _nZ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o programa de Fidelidade	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			aFidel := KEXA940(.T.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aplica o premio da Fidelidade	  	  		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aFidel) > 0
				
				/*  Estrutura da matriz da Fidelidade
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³[1][pos1] -> utilizou premiacao (S/N) 	 										³
				³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
				³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
				³[1][pos4] -> quantidade do brinde 													³
				³[1][pos5] -> pontos desta premiacao 												³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				
				If aFidel[1][1] <> "N"
					
					If aFidel[1][2] == "P"		//Se o premio da Fidelidade for percentual de desconto
						
						//Habilito Troca para poder usar a variavel nCredito
						If Alltrim(FunName()) == "LOJA010"
							lTroca   := .T.
						Endif
						
						//Recalcula o nValorBase
						nValorBase := Ajusta()[1]
						
						//Soma desconto no credito
						nCredito := nCredito + 	Round((nValorBase - _nDescLoj) * aFidel[1][3]/100,2)
						_nValFid := Round((nValorBase - _nDescLoj) * aFidel[1][3]/100,2)
						
						//Verifica se ValorBase e menor ou igual ao Credito
						If (nValorBase - _nDescLoj) <= nCredito .OR. (nValorBase - _nDescLoj - nCredito ) < _nMax
							
							MsgInfo(OemToAnsi(STR0002)+OemToAnsi(STR0003))
							//"O valor da venda e menor que o desconto! Nao sera aplicada a "
							//"premiacao da Fidelidade."
							
							//Acerta variaveis de controle da Fidelidade para nao considerar este premio
							_lApliFid	:= .F.
							_nPtoUtil   := 0
							_cCodFid		:= Space(6)
							
							//Retorna o valor correto do credito
							nCredito := nCredito - Round((nValorBase - _nDescLoj) * aFidel[1][3]/100,2)
							_nValFid := 0
						EndIf
						
					ElseIf aFidel[1][2] == "V"		//Se o premio da Fidelidade for valor de desconto
						
						//Habilito Troca para poder usar a variavel nCredito
						If Alltrim(FunName()) == "LOJA010"
							lTroca   := .T.
						EndIf
						
						//Recalcula o nValorBase
						nValorBase := Ajusta()[1]
						
						//Soma desconto no credito
						nCredito := nCredito + aFidel[1][3]
						_nValFid := aFidel[1][3]
						
						//Verifica se ValorBase e menor ou igual ao Credito
						If (nValorBase - _nDescLoj) <= nCredito .OR. (nValorBase - _nDescLoj - nCredito ) < _nMax
							
							MsgInfo(OemToAnsi(STR0002)+OemToAnsi(STR0003))
							//"O valor da venda e menor que o desconto! Nao sera aplicada a "
							//"premiacao da Fidelidade."
							
							//Acerta variaveis de controle da Fidelidade para nao considerar este premio
							_lApliFid	:= .F.
							_nPtoUtil   := 0
							_cCodFid		:= Space(6)
							
							//Retorna o valor correto do credito
							nCredito := nCredito - aFidel[1][3]
							_nValFid := 0
							
						EndIf
						
					ElseIf aFidel[1][2] == "B"		//Se o premio da Fidelidade for um Brinde adiciona no acols
						
						AADD(aCols,Array(Len(aHeader)+1))
						N := Len(aCols)
						aCols[n,Len(aHeader)+1] := .F.
						
						dbSelectArea("SB1")
						dbSetOrder(1)
						MsSeek(xFilial("SB1") +  aFidel[1][3])
						
						nValUni := aFidel[1][6]
						
						dbSelectArea("SB0")
						dbSetOrder(1)
						MsSeek(xFilial("SB0") +  aFidel[1][3])
						nPrecTab := SB0->B0_PRV1
						
						// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
						// vazia. - Kelly Christine.
						// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
						If	Empty(aCols[n,_nPosTES])
							aCols[n,_nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS)
						EndIf
						
						dbSelectArea("SF4")
						dbSetOrder(1)
						MsSeek(xFilial("SF4")+aCols[n,_nPosTES])
						
						aCols[n,_nPosCF]     := SF4->F4_CF
						aCols[n,_nPosProd]   := SB1->B1_COD     // Produto
						aCols[n,_nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
						aCols[n,_nPosQuant]  := aFidel[1][4]     // Quantidade do Brinde
						aCols[n,_nPosPUnit]  := nValUni             // Valor Unitario
						aCols[n,_nPosUM]     := SB1->B1_UM
						aCols[n,_nPosLoc]    := SB1->B1_LOCPAD
						aCols[n,_nPosPTot]   := Round(nValUni * aCols[n,_nPosQuant],2) // para o Brasil, mantem o padrao
						aCols[n,_nPosPTAB]   := nValUni						
						/*aCols[n,_nPosIPI]    := LJ010IPI(,,,,"ACOLS")
						aCols[n,_nPosICM]    := LJ010ICMS()
						aCols[n,_nPosISS]    := LJ010ISS()	rafael	*/ 
						aCols[n,_nPosVDESC]  := 0
						aCols[n,_nPosPDESC]  := 0
						aCols[n,_nPosVEND]   := IIF(Empty(aCols[n,_nPosVEND]),SA3->A3_COD,aCols[n,_nPosVEND])
						aCols[n,_nPosLoteCtl]:= ""
						aCols[n,_nPosNLote]  := ""
						aCols[n,_nPosLocaliz]:= ""
						aCols[n,_nPosNSerie] := ""
						nPrecTab := VERTAB(2) 		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
						// 1 - Retorna o numero da Tabela que esta sendo utilizada
						// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
						//aCols[n,_nPostab]    := LJ010DisTb()  rafael
						aCols[n,_nPosCliEnv] := ""
						aCols[n,_nPosLojEnv] := ""          // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
						aCols[n,_nPosEnvelo] := ""          // 1 Grava o N.do Envelope
						aCols[n,_nPosPA2Item]:= ""			   // Item do PA2
						aCols[n,_nPosKit]    := ""   	      // 2 Grava "S" se for Kit.
						aCols[n,_nPosBrin]   := ""          // 3 Grava o Produto que originou com Brinde
						aCols[n,_nPosFidBrin]:= "S"			 //Marca que foi dado um brinde da Fidelidade
						aCols[n][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
						aCols[n][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
						
						n := Len(aCols)
						
						//Variaveis para acertar o valor do orcamento
						nEntrada 	:= nEntrada 	+ aCols[n,_nPosPTot]
						nValorBase 	:= nValorBase 	+ aCols[n,_nPosPTot]
						nVlrLiq		:= nVlrLiq 		+ aCols[n,_nPosPTot]
					EndIf
				Endif
			Endif
		EndIf
		
	EndIf
	
ElseIf nFolder == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permitir que o brinde influencie na venda.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc $ ("SAL|GUA|NIC") .AND. FunName() == "LOJA010"
		nCredito := 0
		lTroca   := .F.
	EndIf
	
	//Soma valores das parcelas para remontar valor liquido e valor base
	If cPaisLoc # "BRA" .AND. FunName() == "LOJA010"
		For _nI := 1 to Len(aPgtos)
			_nSoma := _nSoma + aPgtos[_nI,2]
		Next _nI
		If _nSoma > 0
		   nVlrLiq    := _nSoma + _nValFid
		   nValorBase := _nSoma + _nValFid
		EndIf   
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o credito da Fidelidade		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_nValFid    := 0
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera os brindes da Fidelidade         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For _nZ := 1 to Len(aCols)
		//Se voltar para o Folder 1 apaga o brinde da Fidelidade
		If aCols[_nZ,_nPosFidBrin] == "S"
			If !aCols[_nZ,Len(aHeader)+1]
				If !cPaisLoc $ ("SAL|GUA|NIC")
					nEntrada  := nEntrada - aCols[_nZ,_nposPTot]
				EndIf
				aCols[_nZ,Len(aHeader)+1] := .T.
				nNinicial := Len(aCols)
				oGet:oBrowse:Refresh()
				AjustaoGet(@nNinicial)
			EndIf
		EndIf
	Next _nZ
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando habilitado o parametro MV_LOCALIZ, verifica se nao     ³
//³informar o controle de localização do produto na venda balcao,³ 
//³informa mensagem de restrição e não deixa continuar a venda.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. cMV_Localiz== "S" .AND. _nPosLocaliz > 0 .AND. _nPosNSerie > 0
	If oFolder:nOption == 1		//Somente quando vier do folder 1
	   For nX:= 1 To Len(aCols)
	       If !aCols[nX,Len(aHeader)+1]		//Verifica se nao esta deletado
	       
		       DbSelectArea("SB1")
		       DbSetOrder(1)
		       If MsSeek(xFilial("SB1")+aCols[nX][_nPosProd])
		          lItemLocaliz := SB1->B1_LOCALIZ == "S"
		          cDescri := SB1->B1_DESC
		       EndIf
		       If lItemLocaliz
		  			If Empty(aCols[nX][_nPosLocaliz]) .OR. Empty(aCols[nX][_nPosNSerie])						
					  //"O produto"+"tem controle de localizacao e não foi preenchido a Localização e/ou Número de Série"						
					  MsgAlert(STR0010+AllTrim(cDescri)+STR0011)
				      lRet  := .F.
					EndIf
		       EndIf		       
			EndIf
	   Next nX
	Endif
Endif	

RestArea(aArea)

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Autoriza  º Autor ³ Vanderlei Piasse   º Data ³  05/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Monta tela para informar o codigo de liberacao para venda  º±±
±±º          ³ caso o cliente nao seja padrao e PaisLoc igual a Guatemala º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Autoriza()

Local oDlgPre
Local nOpcA
Local cCodAuto := Space(5)
Local lRet     := .F.         //Retorno se foi confirmada a digitacao do codigo de autorizacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 275,332 TO 390,570 DIALOG oDlgPre TITLE OemToAnsi(STR0007)		// # Codigo de Autorizacao

nOpcA := 2
@ 08,05 TO 40,115
@ 22,15 SAY OemToAnsi(STR0008) Size 16,8              //"Código : "
@ 20,50 GET cCodAuto Picture "99999" Size 50,10
@ 44,54 BMPBUTTON TYPE 1 ACTION (Close(oDlgPre),nOpcA:=1)
@ 44,84 BMPBUTTON TYPE 2 ACTION Close(oDlgPre)

ACTIVATE DIALOG oDlgPre CENTERED

If Empty(cCodAuto)
   If nOpca==1
      //"Código de Autorização inválido!"
      MsgAlert(OemToAnsi(STR0009))
   Endif
   nOpca := 2
Else
   If nOpcA == 1
      _cCodLib := cCodAuto // Variavel _cCodLib Pulica recebe o valor de cCodAuto
   Endif
Endif
If nOpcA == 1
   lRet  := .T.
Endif   

Return (lRet)
