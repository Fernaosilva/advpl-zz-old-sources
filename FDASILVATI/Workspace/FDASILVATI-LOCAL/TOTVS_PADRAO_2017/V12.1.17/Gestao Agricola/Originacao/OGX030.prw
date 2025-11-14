#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "OGX030.CH"

#DEFINE _CRLF CHR(13)+CHR(10)

/*{Protheus.doc} OGX030
Função para simulação de cálculo de comissões

@author 	ana.olegini
@since 		27/09/2017
@version 	1.0
*/
Function OGX030(cFilContr, cContrato, cRomaneio, cCorretor, cLjCorret, cTipComs, nVlrUniDoc)
	Local lRetorno 	:= .T.

	If .NOT. Empty(cFilContr) .AND. .NOT. Empty(cContrato) .AND. .NOT. Empty(cRomaneio) .AND. .NOT. Empty(cCorretor) .AND. .NOT. Empty(cLjCorret) .AND. .NOT. Empty(cTipComs) 
		lRetorno := OGX030CAL(cFilContr, cContrato, cRomaneio, cCorretor, cLjCorret, cTipComs, nVlrUniDoc)
	Else
		//--SOMENTE PARA TESTAR A FUNÇÃO DE CALCULO - SERA RETIRADO
		MSGINFO("Parâmetros informados incorretamente.")
		lRetorno := .F.
	EndIf
Return(lRetorno)

Function OGX030CAL(cFilContr, cContrato, cRomaneio, cCorretor, cLjCorret, cTipComs, nVlrUniDoc)
	Local aRetorno  := {}
	Local cTexto	:= ""				//-- PARA LOG DE PROCESSAMENTO - SOMENTE PARA TESTAR A FUNÇÃO DE CALCULO -- SERA RETIRADO
	Local cTemp	    := GetNextAlias()
	Local cQuery	:= ""
	Local lRetorno	:= .T.
	Local nQtdRom	:= 0	//Qtd do Romaneio
	Local nVlrUni	:= 0	//Valor Unitario + complemento
	Local nVlrTot	:= 0	//Valor Total do romaneio + complemento
	Local nUniNN8	:= 0	//Resultado das fixações do contrato
	Local nValor	:= 0	//Resultado quando % do contrato
	Local nValor1	:= 0	//Resultado 1
	Local nValor2	:= 0	//Resultado 2
	Local nValor3	:= 0	//Resultado 3
	Local nValor4	:= 0	//Resultado 4
	
	//-- Busca as informações para realizar o calculo.
	cQuery := " SELECT NJR.NJR_CODCTR, NJR.NJR_CODPRO, NJR.NJR_VLRBAS, "
	cQuery += 		 " NJM.NJM_CODROM, NJM.NJM_UM1PRO, NJM.NJM_QTDFIS, NJM.NJM_QTDFCO, NJM.NJM_VLRUNI,"
	cQuery += 		 " NNF.NNF_CODENT, NNF.NNF_LOJENT, NNF.NNF_MODCOM, NNF.NNF_UNIMED, NNF.NNF_VLBCOM, NNF.NNF_QTDCON, NNF.NNF_FATCON"
	cQuery +=   " FROM "+ RetSqlName('NJR')+" NJR"
	cQuery +=  " INNER JOIN "+ RetSqlName('NJM')+" NJM ON NJM.D_E_L_E_T_ = ''"
	cQuery +=                                       " AND NJM.NJM_FILIAL = '"+FWxFilial("NJM")+"'"
	cQuery +=                                       " AND NJM.NJM_CODCTR = NJR.NJR_CODCTR "
	cQuery +=                                       " AND NJM.NJM_CODPRO = NJR.NJR_CODPRO "
	cQuery +=                                       " AND NJM.NJM_CODROM = '"+cRomaneio+"'"'
	cQuery +=  " INNER JOIN "+ RetSqlName('NNF')+" NNF ON NNF.D_E_L_E_T_ = '' "
	cQuery +=                                       " AND NNF.NNF_FILIAL = '"+FWxFilial("NNF")+"'"
	cQuery +=   									" AND NNF.NNF_CODCTR = NJR.NJR_CODCTR "
	cQuery +=   									" AND NNF.NNF_CODENT = '"+cCorretor+"'"
	cQuery +=   									" AND NNF.NNF_LOJENT = '"+cLjCorret+"'"'
	cQuery +=   									" AND NNF.NNF_MODCOM = '"+cTipComs+"'"'
	cQuery +=  " WHERE NJR.D_E_L_E_T_ = '' "
	cQuery +=    " AND NJR.NJR_FILIAL = '"+FWxFilial("NJR")+"'"
	cQuery +=    " AND NJR.NJR_CODCTR = '"+cContrato+"'"
 	cQuery := ChangeQuery( cQuery )

 	//--Identifica se tabela esta aberta e fecha
	If Select(cTemp) <> 0
		(cTemp)->(dbCloseArea())
	EndIf

	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cTemp,.T.,.T.)
	If Select(cTemp) <> 0 .AND. lRetorno

		//Quantidade Considerada
		If (cTemp)->NNF_QTDCON == '1'		//[1= Quantidade Fiscal]
			nQtdRom	:= (cTemp)->NJM_QTDFIS
		ElseIf (cTemp)->NNF_QTDCON == '2'	//[2= Quantidade Fisica]
			nQtdRom	:= (cTemp)->NJM_QTDFCO
		EndIf
				
		aAdd(aRetorno,{'COD_CONTRATO'	, cContrato			  })	//Posicao 01
		aAdd(aRetorno,{'COD_CORRETOR'  	, cCorretor			  })	//Posicao 02
		aAdd(aRetorno,{'LOJ_CORRETOR'   , cLjCorret			  })	//Posicao 03
		aAdd(aRetorno,{'COD_ROMANEIO'   , cRomaneio			  })	//Posicao 04
		
		aAdd(aRetorno,{'QTD_ROMANEIO'   , nQtdRom			  })	//Posicao 05
		aAdd(aRetorno,{'VLR_UNT_CTR'    , (cTemp)->NJM_VLRUNI })	//Posicao 06
		
		//#########################################
		//Tipo de Comissao [1= % Valor Contrato ]
		If (cTemp)->NNF_MODCOM == "1"
			
			If (cTemp)->NJM_UM1PRO <> (cTemp)->NNF_UNIMED
			
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			Else
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			EndIf

			//--------- Vlr Tot do Rom + Complemento se tiver
			nVlrUni :=  (cTemp)->NJM_VLRUNI + nVlrUniDoc 
			nVlrTot := A410Arred( nVlrUni * nQtdRom, 'C6_VALOR')
			
			//----------- Vlr Unitario 		+ Complemento * Vlr Conversao
			nValor1 := nVlrUni * nVlrUM
			
			//--- Qtd Romaneio / Vlr Conversao
			nValor2 := nQtdRom / nVlrUM	
			
			//-------- Result2 * Result1 
			nValor3 := nValor2 * nValor1

			//-------- Result3 * (% Ctr Comissao/100)
			nValor4 := A410Arred( nValor3 * ((cTemp)->NNF_VLBCOM/100), 'C6_VALOR') 

			//--------------- ARRAY RETORNA ROTINA OGC100 --------------------------
			aAdd(aRetorno,{'UM_ROMANEIO'	, (cTemp)->NJM_UM1PRO	})	//Posicao 07
			aAdd(aRetorno,{'UM_CORRETOR'  	, (cTemp)->NNF_UNIMED	})	//Posicao 08
			aAdd(aRetorno,{'VLR_CONVERS'    , nVlrUM				})	//Posicao 09
			aAdd(aRetorno,{'VLR_UNITAR'     , nVlrUni				})	//Posicao 10
			aAdd(aRetorno,{'VLR_CONS_CORR'  , (cTemp)->NNF_VLBCOM	})	//Posicao 11
			aAdd(aRetorno,{'VLR_COMISSAO'   , nValor4				})	//Posicao 12
			aAdd(aRetorno,{'FATOR_CONVERS'  , 0						})	//Posicao 13
			aAdd(aRetorno,{'VLR_COMPLEMEN' 	, nVlrTot				})	//Posicao 14


		//#########################################
		//Tipo de Comissao [2= Valor ]
		ElseIf (cTemp)->NNF_MODCOM == "2"

			//-- Se unidade de medida do romaneio for diferente da unidade de medida da comissão
			If (cTemp)->NJM_UM1PRO <> (cTemp)->NNF_UNIMED
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			Else
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			EndIf
			
			dbSelectArea('NN8')
			dbSetOrder(1)	//NN8_FILIAL+NN8_CODCTR+NN8_ITEMFX
			If dbSeek(FWxFilial('NN8')+cContrato)
				nUniNN8 := 0
				While  .Not. NN8->( Eof() ) .And. NN8->NN8_FILIAL == FWxFilial('NN8') .AND. NN8->NN8_CODCTR == cContrato 
				
					dbSelectArea('NNC')
					dbSetOrder(2)
					If dbSeek(FWxFilial('NNC')+cContrato+cRomaneio)
						nUniNN8 += NN8->NN8_VLRUNI
					EndIf
				
					NN8->(DbSkip())
				EndDo
			EndIf
			
			//--------- Vlr Tot Uni Fixação
			nVlrUni :=  nUniNN8 
			nVlrTot := A410Arred( nVlrUni * nQtdRom, 'C6_VALOR')
								
			//--- Qtd Romaneio / Vlr Conversao
			nValor1	:= nQtdRom / nVlrUM 
		
			//------------------- Result1 * Qtd Considerada
			nValor2	:= A410Arred( nValor1 * (cTemp)->NNF_VLBCOM , 'C6_VALOR')

			//--------------- ARRAY RETORNA ROTINA OGC100 --------------------------
			aAdd(aRetorno,{'UM_ROMANEIO'	, (cTemp)->NJM_UM1PRO	})	//Posicao 07
			aAdd(aRetorno,{'UM_CORRETOR'  	, (cTemp)->NNF_UNIMED	})	//Posicao 08
			aAdd(aRetorno,{'VLR_CONVERS'    , nVlrUM				})	//Posicao 09
			aAdd(aRetorno,{'VLR_UNITAR'     , nVlrUni				})	//Posicao 10
			aAdd(aRetorno,{'VLR_CONS_CORR'  , (cTemp)->NNF_VLBCOM	})	//Posicao 11
			aAdd(aRetorno,{'VLR_COMISSAO'   , nValor2				})	//Posicao 12
			aAdd(aRetorno,{'FATOR_CONVERS'  , 0						})	//Posicao 13
			aAdd(aRetorno,{'VLR_COMPLEMEN' 	, nVlrTot  				})	//Posicao 14

		//#########################################
		//Tipo de Comissao [3= Pontos ]
		ElseIf (cTemp)->NNF_MODCOM == "3"

			//-- Se unidade de medida do romaneio for diferente da unidade de medida da comissão
			If (cTemp)->NJM_UM1PRO <> (cTemp)->NNF_UNIMED
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			Else
				//-- funcao AGRX001 do fonte AGRXESP //-- converte quando unidade de medida
				nVlrUM 	:= AGRX001( (cTemp)->NJM_UM1PRO,(cTemp)->NNF_UNIMED ,1)
			EndIf

			dbSelectArea('NN8')
			dbSetOrder(1)	//NN8_FILIAL+NN8_CODCTR+NN8_ITEMFX
			If dbSeek(FWxFilial('NN8')+cContrato)
				nUniNN8 := 0
				While  .Not. NN8->( Eof() ) .And. NN8->NN8_FILIAL == FWxFilial('NN8') .AND. NN8->NN8_CODCTR == cContrato 
				
					dbSelectArea('NNC')
					dbSetOrder(2)
					If dbSeek(FWxFilial('NNC')+cContrato+cRomaneio)
						nUniNN8 += NN8->NN8_VLRUNI
					EndIf
				
					NN8->(DbSkip())
				EndDo
			EndIf
			
			//--------- Vlr Tot Uni Fixação
			nVlrUni :=  nUniNN8 
			nVlrTot := A410Arred( nVlrUni * nQtdRom, 'C6_VALOR')

			//--- Qtd Romaneio / Vlr Conversao
			nValor1	:= nQtdRom / nVlrUM 

			//-------- Result1 * Qtd Considerada
			nValor2	:= nValor1 * (cTemp)->NNF_VLBCOM
			
			//------------------- Result2 / Fator de Conversao
			nValor3 := A410Arred( nValor2 / (cTemp)->NNF_FATCON , 'C6_VALOR') 
			
			//--------------- ARRAY RETORNA ROTINA OGC100 --------------------------
			aAdd(aRetorno,{'UM_ROMANEIO'	, (cTemp)->NJM_UM1PRO	})	//Posicao 07
			aAdd(aRetorno,{'UM_CORRETOR'  	, (cTemp)->NNF_UNIMED	})	//Posicao 08
			aAdd(aRetorno,{'VLR_CONVERS'    , nVlrUM				})	//Posicao 09
			aAdd(aRetorno,{'VLR_UNITAR'     , nVlrUni				})	//Posicao 10
			aAdd(aRetorno,{'VLR_CONS_CORR'  , (cTemp)->NNF_VLBCOM	})	//Posicao 11
			aAdd(aRetorno,{'VLR_COMISSAO'   , nValor3				})	//Posicao 12
			aAdd(aRetorno,{'FATOR_CONVERS'  , (cTemp)->NNF_FATCON	})	//Posicao 13
			aAdd(aRetorno,{'VLR_COMPLEMEN' 	, nVlrTot				})	//Posicao 14

		EndIf
	Else
		lRetorno := .F.
	EndIF

	//---------------------------------------------------------------------------------------
	//-- LOG DE PROCESSAMENTO - SOMENTE PARA TESTAR A FUNÇÃO DE CALCULO -- SERA RETIRADO
	AutoGrLog(cTexto)
	//MostraErro()

	//-- Fecha tabela temporaria
    (cTemp)->(dbCloseArea())

Return(aRetorno)