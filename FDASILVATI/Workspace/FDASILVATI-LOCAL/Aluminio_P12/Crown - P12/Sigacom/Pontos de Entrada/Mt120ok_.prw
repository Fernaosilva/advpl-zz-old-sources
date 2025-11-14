#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120OK  ³ Autor ³ Cristiane Giabardo    ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para bloquear pedido sem taxa             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³06/05/13³268694 ³PROJETO A033/10 - TABELA DE PRECOS:      ³±±
±±³            ³        ³       ³Valida campos importados de tabelas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³27/06/13³275364 ³PROJETO A009/13 SEA - Valida se ha grupos³±±
±±³            ³        ³       ³de aprovacao diferentes no mesmo PC e se ³±±
±±³            ³        ³       ³o grupo de aprovacao tem limite		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³01/08/14³301935 ³PROJETO A025/13 SEA II Busca na tabela PCF±±
±±³            ³        ³       ³pelo Tipo e Grupo de produto, se existir ³±±
±±³            ³        ³       ³o grupo de aprovação é a da PCF, caso    ³±±
±±³            ³        ³       ³contrario continua os criterios de defini³±±
±±³            ³        ³       ³ção de Grupo de aprovação.               ³±±
±±³            ³13/10/14³301935 ³PROJETO A025/13 SEA II Mudanca de escopo. ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³16/09/15³331095 ³Definição do Grupo de aprovação quando   ³±±
±±³            ³        ³       ³a AE pertencer ao RH.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³16/08/17³362811 ³Projeto Protheus 12. Adaptação nova alçada±±
±±³            ³        ³       ³de aprovação.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT120OK()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aAreaAIB  := AIB->(GetArea())
Local _aAreaZZA  := ZZA->(GetArea())
Local _aAreaCTT  := CTT->(GetArea())
Local _aAreaSBM  := SBM->(GetArea())
Local _aAreaSC1  := SC1->(GetArea())
Local _aAreaSC3  := SC3->(GetArea())
Local _aAreaSB1  := SB1->(GetArea())
Local _aAreaSAL  := SAL->(GetArea())
Local _cMensagem := "Aguarde, validando os itens do Pedido..."

//Variaveis Privadas
Private _lRet     := .T.
Private _lContAlc := GetNewPar("CE_CONTALC",.T.)

//Rotina que valida o pedido
Processa({|| VldItPC() }, _cMensagem )

//Restaura Areas
RestArea(_aAreaSC1)
RestArea(_aAreaSC3)
RestArea(_aAreaZZA)
RestArea(_aAreaCTT)
RestArea(_aAreaSBM)
RestArea(_aAreaSB1)
RestArea(_aAreaAIB)
RestArea(_aAreaSAL)
RestArea(_aAreaAtu)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldItPC  ³ Autor ³ Felipe Geraldo        ³ Data ³ 28.06.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de validacao dos itens do pedido		  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldItPC()

//Variaveis Locais
Local _nQtdReg   := Len(aCols) *2
Local _nPosCdTab := aScan(aHeader,{|x| Trim(x[2])=="C7_CODTAB"})
Local _nPosItTab := aScan(aHeader,{|x| Trim(x[2])=="C7_A_ITABP"})
Local _nPosCodPr := aScan(aHeader,{|x| Trim(x[2])=="C7_PRODUTO"})
Local _nPosCeCus := aScan(aHeader,{|x| Trim(x[2])=="C7_CC"})
Local _nPosParNu := aScan(aHeader,{|x| Trim(x[2])=="C7_PARNUM"})
Local _nPosItem  := aScan(aHeader,{|x| Trim(x[2])=="C7_ITEM"})
Local _nPosNumSC := aScan(aHeader,{|x| Trim(x[2])=="C7_NUMSC"})
Local _nPosItSC  := aScan(aHeader,{|x| Trim(x[2])=="C7_ITEMSC"})
Local _nPosTotal := aScan(aHeader,{|x| Trim(x[2])=="C7_TOTAL"})  
Local _nTotalPC  := 0
Local _cCodTab   := ""
Local _cItTab    := ""
Local _cCodProd  := ""
Local _cCenCus   := ""
Local _cParNum   := ""
Local _cItemPC   := ""
Local _cNumSC    := "" 
Local _cItSC     := ""
Local _cGrpProd  := ""
Local _cGrpApr   := ""
Local _lAutEnt   := Iif(Alltrim(FunName())=="MATA122",.T.,.F.) //Alex Borges - 16/09/15 - Chamado 331095

//Regra de processamento
ProcRegua(_nQtdReg)

//Valida se foi informada a taxa da moeda
If (xMoeda(1,nmoedaped,1,ddatabase)) == 0
    Alert("ATENCAO! Informar a taxa da moeda !") 
	_lRet := .F.
Endif

//Felipe - 06/05/13 - Validacoes tabela de precos
If _lRet .AND. (Inclui .OR. Altera) .AND. Alltrim(Funname()) == "MATA121" .AND. _nPosCdTab > 0 .AND. _nPosItTab > 0

	//Verifica todos os itens utilizados da tabela
	For _ni:=1 To Len(aCols)
        
		//Incrementa reggua de processamento
		IncProc("Validando Tabela de Preço do item: " + Alltrim(aCols[_ni,_nPosItem]) )
		
		//Atualiza as variaveis conforme o item
		_cCodTab := aCols[_ni,_nPosCdTab]
		_cItTab  := aCols[_ni,_nPosItTab]
		
		//Se a linha nao esta deletada e o sistema puxou os dados de uma tabela de precos
		If !aCols[_ni,Len(aHeader)+1] .AND. !Empty(_cCodTab) .AND. !Empty(_cItTab)
		
			//Posiciona no item da tabela de precos
			dbSelectArea("AIB")
			dbSetOrder(1)
			If dbSeek( xFilial("AIB") + cA120Forn + cA120Loj + _cCodTab + _cItTab )

				//Se a cond pagto do cabecalho eh diferente do item da tabela de precos
				If Alltrim(cCondicao) <> Alltrim(AIB->AIB_A_COND)
					_lRet := .F.
					MsgInfo( "A Condição de Pagamento informada no cabeçalho do pedido é diferente da condição cadastrada no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + " (" + Alltrim(AIB->AIB_A_COND) + "). Alteração não será permitida!!!" , "Não Permitido" )
					Exit
	
				//Se a moeda do cabecalho eh diferente do item da tabela de precos
				ElseIf nMoedaPed <> AIB->AIB_MOEDA
					_lRet := .F.
					MsgInfo( "A moeda informada no cabeçalho do pedido é diferente da moeda cadastrada no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + " (" + Alltrim(Str(AIB->AIB_MOEDA)) + "). Alteração não será permitida!!!" , "Não Permitido" )
					Exit
	
				//Se o tipo de frete da aba Frete/Despesas eh diferente do item da tabela de precos
				ElseIf Upper(Substr(cTpFrete,1,1)) <> AIB->AIB_A_TPFR
					_lRet := .F.
					MsgInfo( "O tipo de frete informado na aba Frete/Despesas do pedido é diferente do tipo de frete cadastrado no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + " (" + AIB->AIB_A_TPFR + "). Alteração não será permitida!!!" , "Não Permitido" )
					Exit					
				EndIf
			
			EndIf
		
		EndIf
		        
	Next

EndIf

//Felipe - 27/06/13 - Validacoes grupo de aprovacao
If _lRet .AND. (Inclui .OR. Altera)
	
	For _nj:=1 To Len(aCols)

		//Incrementa reggua de processamento
		IncProc("Validando Grupo de Aprovação do item: " + Alltrim(aCols[_nj,_nPosItem]) )

		//Se a linha nao esta deletada
		If !aCols[_nj,Len(aHeader)+1]  

			//Atualiza as variaveis conforme o item
			_cCodProd := Alltrim(aCols[_nj,_nPosCodPr])
			_cItemPC  := Alltrim(aCols[_nj,_nPosItem])
			_cNumSC   := Alltrim(aCols[_nj,_nPosNumSC])
			_cItSC    := Alltrim(aCols[_nj,_nPosItSC])
			_cCenCus  := Alltrim(aCols[_nj,_nPosCeCus])
			_nTotalPC := _nTotalPC + Iif(nMoedaPed=1,aCols[_nj,_nPosTotal],aCols[_nj,_nPosTotal]*nTxMoeda)
			
			//Busca o numero da PAR e do CC na SC
			If Empty(_cNumSC)
				_cParNum := Alltrim(aCols[_nj,_nPosParNu])
			Else
				If !_lAutEnt
					dbSelectArea("SC1")                                  
					dbSetOrder(1)
					If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
						_cParNum := Alltrim(SC1->C1_PARNUM)
					EndIf
				Else
					_cParNum := Alltrim(aCols[_nj,_nPosParNu])
				EndIf
			EndIf

			If !Empty(_cParNum) //Grupo de aprovacao pela PAR
		
				//Posiciona no cadastro da PAR
				dbSelectArea("ZZA")
				dbSetOrder(1)
				If dbSeek( xFilial("ZZA") + _cParNum )
					If Empty(ZZA->ZZA_A_GAPR)
						_lRet := .F.
						MsgInfo( "A PAR informada no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrada. Favor verificar o cadastro da PAR " + _cParNum + " !!!" , "Não Permitido" )
						Exit
					Else
						If Empty(_cGrpApr)
							_cGrpApr := Alltrim(ZZA->ZZA_A_GAPR)
						Else
							If _cGrpApr <> Alltrim(ZZA->ZZA_A_GAPR)
								_lRet := .F.
								MsgInfo( "Existem itens no pedido com grupos de aprovações diferentes. Favor verificar os campos PAR, Centro de Custo e Produto!!!" , "Não Permitido" )
								Exit
							EndIf
						EndIf
					EndIf
				EndIf
					
		    Else 
		    	lContinua := .T. //Alex Borges - 01/08/14 - Chamado 301935
		    	
		    	///busca o grupo de aprovação na tabela PCF. //Alex Borges - 01/08/14 - Chamado 301935
				/*_cGrupo := POSICIONE("SB1",1,xFilial("SB1")+_cCodProd,"B1_GRUPO")
				_cTipo  := POSICIONE("SB1",1,xFilial("SB1")+_cCodProd,"B1_TIPO")
				dbSelectArea("PCF")
				dbSetOrder(1)
				If dbSeek(xFilial("PCF")+_cTipo+_cGrupo)
					_cGrpApr := PCF->PCF_APROV
					Exit
				Else
					lContinua := .T.
				EndIf*/   // Alex Borges 13/10/2014 - Chamado 301935  - Mudança de escopo
				
				//Alex Borges - 16/09/15 - Chamado 331095
				If _lAutEnt
					//Busca o contrato
					dbSelectArea("SC3")                                  
					dbSetOrder(1)
					If dbSeek( xFilial("SC3") + _cNumSC + _cItSC )
						// Se for do RH, o grupo de aprovação sera o especifico
						If SC3->C3_A_RH = 'S'
							_cGrpApr := GETMV("CE_GRPRH")
							lContinua := .F.
						EndIf
					EndIf		
		        Else
		        	//Busca a solicitacao de compra
		        	dbSelectArea("SC1")                                  
					dbSetOrder(1)
					If dbSeek( xFilial("SC1") + _cNumSC + _cItSC )
						// Se for do RH, o grupo de aprovação sera o especifico
						If SC1->C1_A_RH = 'S'
							_cGrpApr := GETMV("CE_GRPRH")
							lContinua := .F.
						EndIf
					EndIf
		        EndIf
		        
		    	If lContinua
				    If !Empty(_cCenCus) //Grupo de aprovacao pelo centro de custo
		
						//Posiciona no cadastro do centro de custo
						dbSelectArea("CTT")
						dbSetOrder(1)
						If dbSeek( xFilial("CTT") + _cCenCus )
							If Empty(CTT->CTT_A_GAPR)
								_lRet := .F.
								MsgInfo( "O Centro de Custo informado no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Centro de Custo " + Alltrim(_cCenCus) + " !!!" , "Não Permitido" )
								Exit
							Else
								If Empty(_cGrpApr)
									_cGrpApr := Alltrim(CTT->CTT_A_GAPR)
								Else
									If _cGrpApr <> Alltrim(CTT->CTT_A_GAPR)
										_lRet := .F.
										MsgInfo( "Existem itens no pedido com grupos de aprovações diferentes. Favor verificar os campos PAR, Centro de Custo e Produto!!!" , "Não Permitido" )
										Exit
									EndIf
								EndIf
							EndIf
						EndIf
		
					Else //Grupo de aprovacao pelo grupo de produto
					
						//Posiciona no cadastro do grupo do produto
						_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
						dbSelectArea("SBM")
						dbSetOrder(1)
						If dbSeek( xFilial("SBM") + _cGrpProd )
							If Empty(SBM->BM_A_GAPR)
								_lRet := .F.
								MsgInfo( "O grupo do produto informado no item " + _cItemPC + " do pedido não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Grupo do Produto " + Alltrim(_cCodProd) + " !!!" , "Não Permitido" )
								Exit
							Else
								If Empty(_cGrpApr)
									_cGrpApr := Alltrim(SBM->BM_A_GAPR)
								Else
									If _cGrpApr <> Alltrim(SBM->BM_A_GAPR)
										_lRet := .F.
										MsgInfo( "Existem itens no pedido com grupos de aprovações diferentes. Favor verificar os campos PAR, Centro de Custo e Produto!!!" , "Não Permitido" )
										Exit
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		        
	Next
	
	//Verifica se no grupo existem aprovadores com limite por operacao
	If _lRet

		//Se foi encontrado o grupo de aprovacao
		If !Empty(_cGrpApr)

			//Verifica Nivel 1
			dbSelectArea("SAL")
			dbSetOrder(2)
			If dbSeek( xFilial("SAL") + _cGrpApr + "01")
				While SAL->(!Eof()) .AND. xFilial("SAL") + _cGrpApr == SAL->AL_FILIAL + SAL->AL_COD .AND. Alltrim(SAL->AL_NIVEL)=="01"
					//If SAL->AL_AUTOLIM == "S" .AND. !MaAlcLim( SAL->AL_APROV , _nTotalPC , nMoedaPed , nTxMoeda ) //Alex Borges  - 16/08/17 - Chamado 362811
					If SAL->AL_AUTOLIM == "S" .AND. !U_ALUCOM78(_nTotalPC,SAL->AL_COD,SAL->AL_NIVEL,SAL->AL_APROV)
						_lOkNiv1 := .F.
					Else
						_lOkNiv1 := .T.
						Exit
					EndIf	
					SAL->(dbSkip()) 
	     		End
			Else
				_lOkNiv1 := .F.
			EndIf
	
			//Verifica Nivel 2
			dbSelectArea("SAL")
			dbSetOrder(2)		
			If dbSeek( xFilial("SAL") + _cGrpApr + "02")
				While SAL->(!Eof()) .AND. xFilial("SAL") + _cGrpApr == SAL->AL_FILIAL + SAL->AL_COD .AND. Alltrim(SAL->AL_NIVEL)=="02"
					//If SAL->AL_AUTOLIM == "S" .AND. !MaAlcLim( SAL->AL_APROV , _nTotalPC , nMoedaPed , nTxMoeda )//Alex Borges  - 16/08/17 - Chamado 362811
					If SAL->AL_AUTOLIM == "S" .AND. !U_ALUCOM78(_nTotalPC,SAL->AL_COD,SAL->AL_NIVEL,SAL->AL_APROV)
						_lOkNiv2 := .F.
					Else
						_lOkNiv2 := .T.
						Exit
					EndIf	
					SAL->(dbSkip()) 
	     		End
			Else
				_lOkNiv2 := .F.
			EndIf
	         
			If _lContAlc //Controle de alcada habilitado - PC nao eh gerado caso nao exista limite no grupo (N1 e N2)

				//Se aprovadores do grupo nao tem limite N1 e nem N2
				If !_lOkNiv1 .AND. !_lOkNiv2
					_lRet := .F.
					MsgInfo( "O grupo de aprovação para esse pedido " + _cGrpApr + " não possui nenhum aprovador Nivel 1 e Nivel 2 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )				
	
				//Se aprovadores do grupo nao tem limite nem N1
				ElseIf !_lOkNiv1
					_lRet := .F.
					MsgInfo( "O grupo de aprovação para esse pedido " + _cGrpApr + " não possui nenhum aprovador Nivel 1 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )
	
				//Se aprovadores do grupo nao tem limite nem N1 e nem N2				
				ElseIf !_lOkNiv2
					_lRet := .F.
					MsgInfo( "O grupo de aprovação para esse pedido " + _cGrpApr + " não possui nenhum aprovador Nivel 2 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )
	
				EndIf
	
			EndIf
        
    	Else //Nao localizou grupo de aprovacao
			If _lContAlc //Controle de alcada habilitado - PC nao eh gerado caso nao exista grupo de aprovacao
				_lRet := .F.
				MsgInfo( "Não foi localizado o grupo de aprovação para para envio via Workflow, por isso o pedido não será gerado. Verifique as amarrações no cadastro da PAR, Centro de Custo e Grupo de Produto !!!" , "Não pemritido" )
			EndIf
	    EndIf
    	
	EndIf
	
EndIf

Return