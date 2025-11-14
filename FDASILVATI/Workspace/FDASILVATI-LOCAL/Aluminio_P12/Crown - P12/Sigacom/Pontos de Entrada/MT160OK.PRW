#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT160OK  ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 28/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para validar os itens da cotacao		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³27/04/16³ Projeto A009/16. Chamado 346533. Valida o valor ³±±
±±³            ³        ³ da cotacao, somente a gerencia de suprimentos   ³±±
±±³            ³        ³ pode analisar a cotacao.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT160OK()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aAreaSC1  := SC1->(GetArea())
Local _aAreaSC8  := SC8->(GetArea())
Local _aAreaZZA  := ZZA->(GetArea())
Local _aAreaCTT  := CTT->(GetArea())
Local _aAreaSBM  := SBM->(GetArea())
Local _aAreaSB1  := SB1->(GetArea())
Local _aAreaSAL  := SAL->(GetArea())
Local _cMensagem := "Aguarde, validando os itens da Cotação..."

//Variaveis Privadas
Private _lRet      := .T.
Private _lContAlc  := GetNewPar("CE_CONTALC",.T.)
Private _aDadosCot := PARAMIXB
Private nValCot    := 0 //Alex Borges - 27/04/16 - Chamado 999999

//Rotina que valida o pedido
Processa({|| VldItCot(cA160num) }, _cMensagem )

//Restaura Areas
RestArea(_aAreaSC1)
RestArea(_aAreaSC8)
RestArea(_aAreaZZA)
RestArea(_aAreaCTT)
RestArea(_aAreaSBM)
RestArea(_aAreaSB1)
RestArea(_aAreaSAL)
RestArea(_aAreaAtu)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldItCot ³ Autor ³ Felipe Geraldo        ³ Data ³ 28/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de validacao dos itens da cotacao					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldItCot(_cNumCota)

//Variaveis Locais
Local _nQtdReg   := Len(_aDadosCot)
Local _aFornec   := {}
Local _cCodProd  := ""
Local _cCenCus   := ""
Local _cParNum   := ""
Local _cGrpProd  := ""
Local _cGrpApr   := ""
Local _lOkNiv1   := .F. 
Local _lOkNiv2   := .F.

//Regra de processamento
ProcRegua(_nQtdReg)

//Felipe - 27/06/13 - Validacoes grupo de aprovacao
For _ni:=1 To Len(_aDadosCot)

	//Incrementa reggua de processamento
	IncProc("Validando Cotação: " + _cNumCota + " / " + Strzero(_ni,4) )
	
	//Verifca por item de cotacao
	For _nj:=1 To Len(_aDadosCot[_ni]) 

        //Se eh a cotacao vencedora (selecionada)
		If !Empty(_aDadosCot[_ni,_nj,1]	) .AND. _lRet

			//Posiciona no registro do SC8
			dbSelectArea("SC8")
			dbSetOrder(1)
			If dbSeek( xFilial("SC8") + _cNumCota + _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3] + _aDadosCot[_ni,_nj,13] )

				//Alex Borges - 27/04/16 - Chamado 346533
				If SC8->C8_MOEDA > 1
					nValCot += (SC8->C8_TOTAL + SC8->C8_VALIPI + C8_VALICM)* SC8->C8_TXMOEDA
				Else
					nValCot += (SC8->C8_TOTAL + SC8->C8_VALIPI + C8_VALICM) 
				EndIf 
				
				//Posiciona no registro do SC1
				dbSelectArea("SC1")
				dbSetOrder(1)
				If dbSeek( xFilial("SC1") + SC8->C8_NUMSC + SC8->C8_ITEMSC )
				
					//Guarda os dados item da SC
					_cCodProd := Alltrim(SC1->C1_PRODUTO)
					_cCenCus  := Alltrim(SC1->C1_CC)
					_cParNum  := Alltrim(SC1->C1_PARNUM)
					
					If !Empty(_cParNum) //Grupo de aprovacao pela PAR
				
						//Posiciona no cadastro da PAR
						dbSelectArea("ZZA")
						dbSetOrder(1)
						If dbSeek( xFilial("ZZA") + _cParNum )

							//Se nao ha grupo de aprovacao cadastrado na PAR
							If Empty(ZZA->ZZA_A_GAPR)
								
								_lRet := .F.
								MsgInfo( "A PAR informada no item " + SC1->C1_ITEM + " da SC " + SC1->C1_NUM + " não possui grupo de aprovação cadastrada. Favor verificar o cadastro da PAR " + _cParNum + " !!!" , "Não Permitido" )
								Exit
								
							Else
								
								//Salva o grupo de aprovacao da PAR
								_cGrpApr :=  Alltrim(ZZA->ZZA_A_GAPR)

								//Verifica se o fornecedor ja nao esta no array
								_nPos := aScan( _aFornec , { |x| Alltrim(x[1]) == _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3] })
								
								//Se o fornecedor nao esta no array ele eh cadastrado
								If _nPos <= 0
									Aadd(_aFornec, { _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3]  , _cGrpApr , Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA) })
								Else
									//Se o grupo de aprovacao eh diferente para o mesmo fornecedor
									If _aFornec[_nPos,2] <> _cGrpApr
										_lRet := .F.
										MsgInfo( "Existem itens na cotação/solicitação com grupos de aprovações diferentes. Verifique os campos PAR, Centro de Custo e Produto cadastrados na SC ou marque apenas as cotações de mesmo grupo de aprovação!!!" , "Não Analisada" )
										Exit
									Else
										//Soma o valor da cotacao atual
										_aFornec[_nPos,3] := _aFornec[_nPos,3] + Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA)
									EndIf
								EndIf
								
							EndIf
						EndIf
							
				    ElseIf !Empty(_cCenCus) //Grupo de aprovacao pelo CC
		
						//Posiciona no cadastro do centro de custo
						dbSelectArea("CTT")
						dbSetOrder(1)
						If dbSeek( xFilial("CTT") + _cCenCus )

							//Se nao ha grupo de aprovacao cadastrado no CC
							If Empty(CTT->CTT_A_GAPR)

								_lRet := .F.
								MsgInfo( "O Centro de Custo informado no item " + SC1->C1_ITEM + " da SC " + SC1->C1_NUM + " não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Centro de Custo" + Alltrim(_cCenCus) + " !!!" , "Não Permitido" )
								Exit

							Else

								//Salva o grupo de aprovacao do CC
								_cGrpApr := Alltrim(CTT->CTT_A_GAPR)

								//Verifica se o fornecedor ja nao esta no array
								_nPos := aScan( _aFornec , { |x| Alltrim(x[1]) == _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3] })
								
								//Se o fornecedor nao esta no array ele eh cadastrado
								If _nPos <= 0
									Aadd(_aFornec, { _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3]  , _cGrpApr , Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA) })
								Else
									//Se o grupo de aprovacao eh diferente para o mesmo fornecedor
									If _aFornec[_nPos,2] <> _cGrpApr
										_lRet := .F.
										MsgInfo( "Existem itens na cotação/solicitação com grupos de aprovações diferentes. Verifique os campos PAR, Centro de Custo e Produto cadastrados na SC ou marque apenas as cotações de mesmo grupo de aprovação!!!" , "Não Analisada" )
										Exit
									Else
										//Soma o valor da cotacao atual
										_aFornec[_nPos,3] := _aFornec[_nPos,3] + Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA)
									EndIf
								EndIf
								
							EndIf
						EndIf
		
					Else //Grupo de aprovacao pelo grupo do produto
					
						//Posiciona no cadastro do grupo do produto
						_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
						dbSelectArea("SBM")
						dbSetOrder(1)
						If dbSeek( xFilial("SBM") + _cGrpProd )

							//Se nao ha grupo de aprovacao cadastrado no Grupo do Produto
							If Empty(SBM->BM_A_GAPR)
								_lRet := .F.
								MsgInfo( "O grupo do produto informado no item " + SC1->C1_ITEM + " da SC " + SC1->C1_NUM + " não possui grupo de aprovação cadastrado. Favor verificar o cadastro do Grupo do Produto " + Alltrim(_cCodProd) + " !!!" , "Não Permitido" )
								Exit

							Else

								//Salva o grupo de aprovacao do Grupo do Produto
								_cGrpApr := Alltrim(SBM->BM_A_GAPR)

								//Verifica se o fornecedor ja nao esta no array
								_nPos := aScan( _aFornec , { |x| Alltrim(x[1]) == _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3] })
								
								//Se o fornecedor nao esta no array ele eh cadastrado
								If _nPos <= 0
									Aadd(_aFornec, { _aDadosCot[_ni,_nj,2] + _aDadosCot[_ni,_nj,3]  , _cGrpApr , Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA) })											
								Else
									//Se o grupo de aprovacao eh diferente para o mesmo fornecedor
									If _aFornec[_nPos,2] <> _cGrpApr
										_lRet := .F.
										MsgInfo( "Existem itens na cotação/solicitação com grupos de aprovações diferentes. Verifique os campos PAR, Centro de Custo e Produto cadastrados na SC ou marque apenas as cotações de mesmo grupo de aprovação!!!" , "Não Analisada" )
										Exit
									Else
										//Soma o valor da cotacao atual
										_aFornec[_nPos,3] := _aFornec[_nPos,3] + Iif(SC8->C8_MOEDA=1,SC8->C8_TOTAL,SC8->C8_TOTAL*SC8->C8_TXMOEDA)
									EndIf
								EndIf

							EndIf
						EndIf
					
					EndIf
                
				Else
					_lRet := .F.
					MsgInfo( "Falha ao localizar Solicitação de Compras. Entre em contato com a área de TI!!!" , "Falha SC" )
					Exit
				EndIf
			
			EndIf
			
		EndIf
                                              
	Next
	
	//Alex Borges - 27/04/16 - Chamado 346533
	If _lRet   
		nValCotGer  := GETMV("CE_NVLCOT")
		If nValCot > nValCotGer
			
			cHieUsr := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+__cUserID,2,"") 
			cHiePerm := Alltrim(GETMV("CE_HIEPERM"))
			
			If !(cHieUsr $ cHiePerm)
				_lRet := .F.
				MsgInfo( "Devido ao valor da cotação. Somente a gerência de suprimentos poderá efetuar a análise desta cotação!" , "Bloqueio de valor de Cotação!!!" )
			EndIf
		EndIf
	EndIf
	
Next

//Valida o limite dos grupos de aprovacaoo
If _lRet

	If Len(_aFornec) > 0

		//Verifica os grupos de cada um dos pedidos (pedido por fornecedor)
		For _nl:=1 To Len(_aFornec)
		
			//Verifica Nivel 1
			dbSelectArea("SAL")
			dbSetOrder(2)
			If dbSeek( xFilial("SAL") + _aFornec[_nl,2] + "01")
				While SAL->(!Eof()) .AND. xFilial("SAL") + _aFornec[_nl,2] == SAL->AL_FILIAL + SAL->AL_COD .AND. Alltrim(SAL->AL_NIVEL)=="01"
					If SAL->AL_AUTOLIM == "S" .AND. !MaAlcLim( SAL->AL_APROV , _aFornec[_nl,3] ) // , nMoedaPed , nTxMoeda )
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
			If dbSeek( xFilial("SAL") + _aFornec[_nl,2] + "02")
				While SAL->(!Eof()) .AND. xFilial("SAL") + _aFornec[_nl,2] == SAL->AL_FILIAL + SAL->AL_COD .AND. Alltrim(SAL->AL_NIVEL)=="02"
					If SAL->AL_AUTOLIM == "S" .AND. !MaAlcLim( SAL->AL_APROV , _aFornec[_nl,3] )//, nMoedaPed , nTxMoeda )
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
					MsgInfo( "O grupo de aprovação " + _cGrpApr + " do pedido do fornecedor " + _aFornec[_nl,1] + " não possui nenhum aprovador Nivel 1 e Nivel 2 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )
					Exit
	
				//Se aprovadores do grupo nao tem limite nem N1
				ElseIf !_lOkNiv1
					_lRet := .F.
					MsgInfo( "O grupo de aprovação " + _cGrpApr + " do pedido do fornecedor " + _aFornec[_nl,1] + " não possui nenhum aprovador Nivel 1 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )
					Exit
	
				//Se aprovadores do grupo nao tem limite nem N1 e nem N2				
				ElseIf !_lOkNiv2
					_lRet := .F.
					MsgInfo( "O grupo de aprovação " + _cGrpApr + " do pedido do fornecedor " + _aFornec[_nl,1] + " não possui nenhum aprovador Nivel 2 com limite suficiente. O pedido não será cadastrado!!!" , "Não Permitido" )
					Exit
					
				EndIf
	
			EndIf
	
		Next
	
	Else //Nao localizou grupo de aprovacao
		If _lContAlc //Controle de alcada habilitado - PC nao eh gerado caso nao exista grupo de aprovacao
			_lRet := .F.
			MsgInfo( "Não foi localizado o grupo de aprovação para para envio via Workflow, por isso o pedido não será gerado. Verifique as amarrações no cadastro da PAR, Centro de Custo e Grupo de Produto !!!" , "Não pemritido" )
		EndIf
    EndIf

EndIf

Return