#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ MAAVCRPR() º Autor ³ William Rodriguesº Data ³ 23/03/2018 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Ponto de entrada para validacao do credito do cliente no  º±±
±±º           ³ momento da liberacao do pedido de venda.         		  º±±
±±º           ³                                                           º±±
±±º           ³                                                       	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ Analisa Credito quando existe Bloqueio por valor (01)     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MAAVCRPR()

	// Fonte:
	// http://tdn.totvs.com/display/public/PROT/MAAVCRPR

	Local _aAreaPE  	:= GetArea()
	Local _lRet     	:= ParamIXB[7]		   	   		 // lRetorno: Resulado da rotina padrao, indicando se o credito sera liberado ou nao. (Logico)
	Local _lBlqValor	:= ParamIXB[8]         			 // lRetorno: Resulado da rotina padrao, indicando o codigo do bloqueio de Credito
	Local _Habilit		:= GetMv("CE_ACRDCRW",,".F.")   // Habilita analise de credito quando faturamento for negado por falta de credito

	IF _Habilit
		// Verifica apenas casos de não aprovação de credito
		If !_lRet
			// Se for igual "01" (Bloqueio de Credito por Valor) passa pela verificacao de credito customizada
			If _lBlqValor == "01"

				// Se for Risco "B" ou "C" ou "D" verifica credito
				If SA1->A1_RISCO $ "B\C\D"
					_lRet := U_MLAvCred(ParamIXB[1], ParamIXB[2], ParamIXB[3], ParamIXB[4], ParamIXB[5], ParamIXB[7], ParamIXB[8])
				EndIf

			EndIf
		EndIF
	ENDIF

	RestArea(_aAreaPE)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MLAvCred ³ Autor ³ William Rodrigues   ³ Data ³ 23/03/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao Generica de Avaliacao de Credito de Clientes        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1: Credito (Sim/Nao)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Codigo do Cliente                                   ³±±
±±³          ³ ExpC2: Loja do Cliente                                     ³±±
±±³          ³ ExpN3: Valor a ser avaliado                                ³±±
±±³          ³ ExpN4: Moeda do valor a ser avaliado                       ³±±
±±³          ³ ExpL5: Considera acumulados de Pedido de Venda do SA1      ³±±
±±³          ³ ExpC6: Codigo do Bloqueio.                                 ³±±
±±³          ³ ExpC7: Credito sera liberado ou nao (.T. ou .F.)           ³±±
±±³          ³ ExpN8: Codigo do bloqueio                                  ³±±
±±³          ³                                                            ³±±
±±³          ³ Retirado da funcao padrao da Microsiga: MaAvalCred()       ³±±
±±³          ³                                  Fonte: FATXFUN.prw        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MLAvCred(_cCodCli,_cLoja,_nValor,_nMoeda,_lPedido,_lCredit,_cCodBlq)

	Local _aArea       	:= GetArea()
	Local _aAreaSA1    	:= SA1->(GetArea())
	Local _aAreaSE1    	:= SE1->(GetArea())
	Local _cTipoLim    	:= SuperGetMv("MV_CREDCLI")
	Local _cQuery      	:= ""
	Local _cQuery2		:= ""
	Local _cAliasQry   	:= GetNextAlias()
	Local _cAliasE1	  	:= GetNextAlias()
	Local _nSaldoRA	  	:= 0
	Local _nSaldoE1	  	:= 0                     
	Local _nDias		:= 0
	Local _nRstFin		:= 0
	Local _cNome		:= ""
	Local _lMaAvCred   	:= ExistBlock("MAAVCRED")
	Local _lQuery      	:= .F.
	Local _lRetorno    	:= .F.          
	Local _cRiscoB		:= GetMv("MV_RISCOB")
	Local _cRiscoC		:= GetMv("MV_RISCOC")
	Local _cRiscoD		:= GetMv("MV_RISCOD")
	Private _cMVTITRA	:= FormatIn(GetMv("CE_ACRDTRA",,"RA"),'/')  // Pega os Tipos de Titulos a serem considerados como acrecimo de Credito
	Private _cMVTITNF	:= FormatIn(GetMv("CE_ACRDTNF",,"NF"),'/')  // Pega os tipos de titulos a serem considerados como decrecimo de credito

	dbSelectArea("SA1")
	dbSetOrder(1)
	If ( SuperGetMv("MV_BLOQUEI" ) .And. !_lMaAvCred )

		Do Case

			// ================================================================== \\
			// ==> Aqui e Verificado o Cliente Por Codigo + Loja ================ \\
			Case ( _cTipoLim == "L" )   	// Para controle de credito por loja.

			If ( MsSeek(xFilial("SA1") + _cCodCli + _cLoja) )

				// ==> Aqui e verificado o Grau de Risco do Cliente + Loja.
				If ( !Empty(SA1->A1_RISCO) .And. !SA1->A1_RISCO $ "E,Z")       
					
					IF	SA1->A1_RISCO == 'B'   
						_nDias	:= _cRiscoB
					ELSEIF SA1->A1_RISCO == 'C'
						_nDias	:= _cRiscoC
					ELSEIF SA1->A1_RISCO == 'D'
						_nDias	:= _cRiscoD				
					ENDIF	   
					
					_dDtVen	:= DDATABASE - _nDias				
                                                                                 
					_lQuery     := .T.

					_cQuery := "SELECT A1_COD  ,  A1_LOJA , A1_NREDUZ,  SUM(E1_SALDO) E1_SALDO "
					_cQuery += "FROM  "+RetSqlName("SA1")+" SA1, "
					_cQuery +=          RetSqlName("SE1")+" SE1  "
					_cQuery += "WHERE "
					_cQuery +=        "A1_FILIAL      = '"+xFilial("SA1")+"' "
					_cQuery +=   " AND A1_COD         = '"+_cCodCli       +"' "
					_cQuery +=   " AND SA1.D_E_L_E_T_ = ' ' "
					//_cQuery +=   " AND E1_FILIAL      = '"+xFilial("SE1")+"' "   - Considerar todos as Filiais
					_cQuery +=   " AND E1_CLIENTE     = A1_COD  "
					_cQuery +=   " AND E1_LOJA        = A1_LOJA "
					_cQuery +=   " AND E1_STATUS      = 'A' "
					_cQuery +=   " AND E1_TIPO	     in " + _cMVTITRA  
					_cQuery +=   " AND SE1.D_E_L_E_T_ = ' ' "
					_cQuery += "GROUP BY A1_COD  , A1_LOJA ,  A1_NREDUZ"

					_cQuery := ChangeQuery(_cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),_cAliasQry,.T.,.T.)

					IF (_cAliasQry)->(!Eof())

						_nSaldoRa 	:= (_cAliasQry)->E1_SALDO
						_cNome		:= (_cAliasQry)->A1_NREDUZ

						If Select(_cAliasQry) > 0
							(_cAliasQry)->(DbCloseArea())
						EndIf

						_lQuery     := .T.

						_cQuery2 := "SELECT A1_COD  , A1_LOJA , A1_NREDUZ,  SUM(E1_SALDO) E1_SALDO "
						_cQuery2 += "FROM  "+RetSqlName("SA1")+" SA1, "
						_cQuery2 +=          RetSqlName("SE1")+" SE1  "
						_cQuery2 += "WHERE "
						_cQuery2 +=        "A1_FILIAL      = '"+xFilial("SA1")+"' "
						_cQuery2 +=   " AND A1_COD         = '"+_cCodCli       +"' "
						_cQuery2 +=   " AND SA1.D_E_L_E_T_ = ' ' "
					   	//_cQuery2 +=   " AND E1_FILIAL      = '"+xFilial("SE1")+"' " - Considerar todas Filiais
						_cQuery2 +=   " AND E1_CLIENTE     = A1_COD  "
						_cQuery2 +=   " AND E1_LOJA        = A1_LOJA "
						_cQuery2 +=   " AND E1_STATUS      = 'A' "
						_cQuery2 +=   " AND E1_TIPO	     in " + _cMVTITNF  
						_cQuery2 +=   " AND E1_VENCTO	   < '" + DTOS(_dDtVen) + "'"
						_cQuery2 +=   " AND SE1.D_E_L_E_T_ = ' ' "
						_cQuery2 += "GROUP BY A1_COD  , A1_LOJA ,  A1_NREDUZ"

						_cQuery2 := ChangeQuery(_cQuery2)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery2),_cAliasE1,.T.,.T.)

						IF (_cAliasE1)->(!Eof())

							_nSaldoE1 := (_cAliasE1)->E1_SALDO

							_nRstFin := _nSaldoRA - _nSaldoE1

							If  _nRstFin < _nValor
								_lRetorno := .F.		// Bloqueio de Credito
							ELSE
								_lRetorno	:= .T.  // Liberacao de Credito
							EndIf

							If Select(_cAliasE1) > 0
								(_cAliasE1)->(DbCloseArea())
							EndIf

						ELSE

							_nRstFin := _nSaldoRA

							// Se valor a faturar for maior que Saldo bloqueia
							If _nSaldoRA < _nValor
								_lRetorno := .F.		// Bloqueio de Credito
							ELSE
								_lRetorno	:= .T.  // Liberacao de Credito
							EndIf

						ENDIF

					EndIF

				EndIf

			EndIf

			// ================================================================== \\
			// ==> Aqui e verificado apenas o Codigo (MATRIZ) =================== \\
			Case ( _cTipoLim == "C" )	// Para controle de credito por cliente.

			If ( MsSeek(xFilial("SA1")+_cCodCli) )

				// ==> (*Inicio*)  Aqui é avaliado o Risco do Cliente - (MATRIZ+FILIAIS)
				If ( !Empty(SA1->A1_RISCO) .And. !SA1->A1_RISCO$"E,Z" )
								
					IF	SA1->A1_RISCO == 'B'   
						_nDias	:= _cRiscoB
					ELSEIF SA1->A1_RISCO == 'C'
						_nDias	:= _cRiscoC
					ELSEIF SA1->A1_RISCO == 'D'
						_nDias	:= _cRiscoD				
					ENDIF		   
					
					_dDtVen	:= DDATABASE - _nDias			
					
					dbSelectArea("SE1")
					dbSetOrder(8)		// --> Indice: E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_STATUS + DtoS(E1_VENCREA)

					_lQuery     := .T.

					_cQuery := "SELECT A1_COD  , E1_TIPO,  SUM(E1_SALDO) E1_SALDO "
					_cQuery += "FROM  "+RetSqlName("SA1")+" SA1, "
					_cQuery +=          RetSqlName("SE1")+" SE1  "
					_cQuery += "WHERE "
					_cQuery +=        "A1_FILIAL      = '"+xFilial("SA1")+"' "
					_cQuery +=   " AND A1_COD         = '"+_cCodCli       +"' "
					_cQuery +=   " AND SA1.D_E_L_E_T_ = ' ' "
				   //_cQuery +=   " AND E1_FILIAL      = '"+xFilial("SE1")+"' "   - Considerar todas Filiais
					_cQuery +=   " AND E1_CLIENTE     = A1_COD  "
					_cQuery +=   " AND E1_LOJA        = A1_LOJA "
					_cQuery +=   " AND E1_STATUS      = 'A' "
					_cQuery +=   " AND E1_TIPO	     in " + _cMVTITRA
					_cQuery +=   " AND SE1.D_E_L_E_T_ = ' ' "
					_cQuery += "GROUP BY A1_COD,  E1_TIPO"

					_cQuery := ChangeQuery(_cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),_cAliasQry,.T.,.T.)

					IF (_cAliasQry)->(!Eof())

						_nSaldoRa := (_cAliasQry)->E1_SALDO

						If Select(_cAliasQry) > 0
							(_cAliasQry)->(DbCloseArea())
						EndIf

						_cQuery2 := "SELECT A1_COD  , E1_TIPO,  SUM(E1_SALDO) E1_SALDO "
						_cQuery2 += "FROM  "+RetSqlName("SA1")+" SA1, "
						_cQuery2 +=          RetSqlName("SE1")+" SE1  "
						_cQuery2 += "WHERE "
						_cQuery2 +=        "A1_FILIAL      = '"+xFilial("SA1")+"' "
						_cQuery2 +=   " AND A1_COD         = '"+_cCodCli       +"' "
						_cQuery2 +=   " AND SA1.D_E_L_E_T_ = ' ' "
						//_cQuery2 +=   " AND E1_FILIAL      = '"+xFilial("SE1")+"' "   - Considerar todas Filiais
						_cQuery2 +=   " AND E1_CLIENTE     = A1_COD  "
						_cQuery2 +=   " AND E1_LOJA        = A1_LOJA "
						_cQuery2 +=   " AND E1_STATUS      = 'A' "
						_cQuery2 +=   " AND E1_TIPO	     in " + _cMVTITNF 
						_cQuery2 +=   " AND E1_VENCTO	   < '" + DTOS(_dDtVen) + "'"
						_cQuery2 +=   " AND SE1.D_E_L_E_T_ = ' ' "
						_cQuery2 += "GROUP BY A1_COD  ,  E1_TIPO"

						_cQuery2 := ChangeQuery(_cQuery2)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery2),_cAliasE1,.T.,.T.)

						IF (_cAliasE1)->(!Eof())

							_nSaldoE1 := (_cAliasE1)->E1_SALDO

							_nRstFin := _nSaldoRA - _nSaldoE1

							If  _nRstFin < _nValor
								_lRetorno := .F.		// Bloqueio de Credito
							ELSE
								_lRetorno	:= .T. 		// Liberacao de Credito
							EndIf

							If Select(_cAliasE1) > 0
								(_cAliasE1)->(DbCloseArea())
							EndIf

						ELSE

							_nRstFin := _nSaldoRA

							If _nSaldoRA < _nValor
								_lRetorno := .F.		// Bloqueio de Credito
							ELSE
								_lRetorno	:= .T.  	// Liberacao de Credito
							EndIf

						ENDIF

					EndIF

				EndIf

			EndIf

		EndCase

	EndIf

	// ==> Restaura a Entrada da Rotina.
	RestArea(_aAreaSA1)
	RestArea(_aAreaSE1)
	RestArea(_aArea)

Return( _lRetorno )
