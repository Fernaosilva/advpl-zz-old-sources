/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Ponto Entr³ M460SOLI ³ Irina Sanches Pires           ³ Data ³JULHO/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada da preparacao da nota fiscal para calculo ³±±
±±³          ³ da substituicao tributaria                                 ³±±
±±³          ³                                                            ³±±
±±³          ³ Retorna Asolid[1] = Base  do ICMS solidario por item       ³±±
±±³          ³         Asolid[2] = Valor do ICMS solidario por item       ³±±
±±³          ³ Utiliza as variaveis do sistema _BASEICM = base icms proprio±±
±±³          ³ e _VALICM = valor do icms proprio                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustivel/Lubrificantes              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function M460SOLI()

//Devera usar a funcao HasTemplate ao inves de se usar o ChkTemplate. 
//Como esse programa eh um ponto de entrada do pedido de venda padrao, 
//ele sera executado mesmo se o cliente nao possui licença de uso.
//Ex.: Cliente possui 2 empresas, porem compra apenas 1 licenca de template.
//Nesse caso, a empresa que nao possui licenca nao conseguirar executar um pedido
//de venda caso utilize o mesmo RPO da empresa que possui a licenca.
If HasTemplate("DCLFIS") 
	SetPrvt("_area,_aAreaSA1, _aAreaSA2, _AareaSB1, _aAreaSF4, _nBAseICM,_nVlrItem,_nVlICMS,_nICMPP,_nICMSST")
	SetPrvt("_nBaseST")

	_aArea    := GetArea()
	_aAreaSA1 := SA1->(GetArea())
	_aAreaSA2 := SA2->(GetArea())
	_aAreaSB1 := SB1->(GetArea())
	_aAreaSF4 := SF4->(GetArea())
	_nMVA     := _nIcmsST := _nBaseST := _nPMPF := 0
	_nAliqST  := 0
	_reducao  := 1
	_cEst     := ""
	_nBsSTMVA := 0
	_nBsSTPMP := 0
	_nAlqFcpST:= 0
	_nBsFcpSt := 0
	_cTes     := ""
	_cProduto := ""
	_cXTpop   := ""
	_cNfOrig  := ""
	_cNSerie  := ""
	_nValor   := ""
	_cCliente := ""
	_cLoja    := ""
	_cTipo    := ""
	_cXCTcli  := ""
	_cMvEstado:= Alltrim(GetNewPar("MV_ESTADO",""))
	_cTpSolc  := Alltrim(GetNewPar("MV_TPSOLCF",""))
	_cMvBasret:= Alltrim(GetNewPar("MV_BASERET",""))
	_aAliasSC6:= PARAMIXB[1]

	If _lPedDCL == Nil
		_lPedDCL := .F.
	EndIf

//Tratamento para calcular a planilha financeira e/ou documento faturado tabelas SC5 , SC6 ou M quando tiver no pedido de venda - MATA410 / MATA461	                            	

	If !(_lPedDCL) //tem SC5, gravar o pedido.
		_cTes     := SC6->C6_TES
		_cProduto := SC6->C6_PRODUTO
		_cXTpop   := SC6->C6_X_TPOP
		_cNfOrig  := SC6->C6_NFORI
		_cNSerie  := SC6->C6_SERIORI
		_nValor   := SC6->C6_VALOR
		_cCliente := SC5->C5_CLIENTE
		_cLoja    := SC5->C5_LOJACLI
		_cTipo    := SC5->C5_TIPO
		_cXCTcli  := SC5->C5_X_CTCLI
	else  //ainda não tem SC5 para filtrar, então trabalho com o aHeader e memória / apresentar a planilha financeira.
		aHeader   := PARAMIXB[2]

		_nPosTes  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"})
		_nPosProd := aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRODUTO"})
		_nPosTpOp := aScan(aHeader,{|x| AllTrim(x[2])=="C6_X_TPOP"})
		_nNFfOrig := aScan(aHeader,{|x| AllTrim(x[2])=="C6_NFORI"})
		_nSerOrig := aScan(aHeader,{|x| AllTrim(x[2])=="C6_SERIORI"})
		_nValor   := aScan(aHeader,{|x| AllTrim(x[2])=="C6_VALOR"})
		
		_cTes     := _aAliasSC6[_nPosTes]
		_cProduto := _aAliasSC6[_nPosProd]
		_cXTpop   := _aAliasSC6[_nPosTpOp]
		_cNfOrig  := _aAliasSC6[_nNFfOrig]
		_cNSerie  := _aAliasSC6[_nSerOrig]
		_nValor   := _aAliasSC6[_nValor]
		_cCliente := M->C5_CLIENTE
		_cLoja    := M->C5_LOJACLI
		_cTipo    := M->C5_TIPO
		_cXCTcli  := M->C5_X_CTCLI
	endif
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculando a base de ICMS solidario e o valor do ICMS solidario por item,³
	//³para empresas que comercializam combustivel.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/

	SF4->(msSeek(xFilial("SF4")+_cTes))
	//se possuir redução da base de calculo
	if SF4->F4_BSICMST > 0
	   _reducao := SF4->F4_BSICMST / 100
	endif

	//VERIFICA SE POSSUI INCIDENCIA DE ICMS ST CFE A TRIBUTACAO DO TES 
	IF SF4->F4_SITTRIB $ GetMV("MV_ICMSST")
		lNewTab := .T.
		SX3->(dbSetOrder(2))
		If !SX3->(dbSeek("LLA_PROD"))
			If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
				lNewTab := .F.
			Else
				Final("Ambiente desatualizado. Entre em contato com o suporte.")
			Endif
		Endif

		SA1->(dbSetOrder(1))
		SA1->(msSeek(xFilial("SA1")+_cCliente+_cLoja))
		SA2->(dbSetOrder(1))
		SA2->(msSeek(xFilial("SA2")+_cCliente+_cLoja))
		SB1->(dbSetOrder(1))
		SB1->(msSeek(xFilial("SB1")+_cProduto))
		SF4->(dbSetOrder(1))
		SF4->(msSeek(xFilial("SF4")+_cTes))

		if _cTipo $ "D/B"
		    _cEst    := SA2->A2_EST
		else
		    _cEst    := SA1->A1_EST
		endif

		_lFecpSt  := IIF(SA1->A1_TIPO$_cTpSolc,.T.,.F.)

		//Buscando as Aliquotas de ICMS Proprio e Substituto
		dbSelectArea("LBX")
		dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
		msSeek(xFilial("LBX")+_cXTpop)
		While !eof() .and. LBX_FILIAL = xFilial("LBX") .and. LBX_TPOP == _cXTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If  dDataBase >= LBX->LBX_DATADE .and.;
				dDataBase <= LBX->LBX_DATAAT .and.;
				SB1->B1_X_CT $ LBX->LBX_PROD .and.;
				_cEst        $ LBX->LBX_UF .and.;
				_cXCTcli $ LBX->LBX_CTCLI
				//Busca as aliquotas de ICMS proprio e substituto
				_nAliqST := LBX->LBX_ICMSST
				Exit
			Endif
			dbSkip()
		EnDdo

		If lNewTab
			//Buscando a margem de valor agregado e pmpf
			dbSelectArea("LLB")
			dbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
			dbSeek(xFilial("LLB")+_cEst+SB1->B1_X_CT+_cXTpop)
			While !Eof() .And. LLB->LLB_FILIAL = xFilial("LLB") .And. LLB->LLB_PROD == SB1->B1_X_CT .And.;
				_cEst == LLB->LLB_UF .And. LLB->LLB_TPOP == _cXTpop
				If _cTipo $ "D/B"
					SF1->(dbSetOrder(1))
					SF1->(dbSeek(xFilial("SF1")+_cNfOrig+_cNSerie),.t.) //busca dt de emissao da nf de compra
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SF1->F1_EMISSAO >= LLB->LLB_DATADE .And. SF1->F1_EMISSAO <= LLB->LLB_DATAAT
						//Valor PMPF
						_nPMPF := LLB->LLB_PMPF
						//Valor MVA
						If _cEst == SM0->M0_ESTENT // MVA Interna
							_nMVA := LLB->LLB_MVAI
						Else // MVA Interestadual
							_nMVA := LLB->LLB_MVAE
						Endif
						Exit
					Endif
				Else
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If dDataBase >= LLB->LLB_DATADE .And. dDataBase <= LLB->LLB_DATAAT
						//Valor PMPF
						_nPMPF := LLB->LLB_PMPF
						//Valor MVA
						If _cEst == SM0->M0_ESTENT // MVA Interna
							_nMVA := LLB->LLB_MVAI
						Else // MVA Interestadual
							_nMVA := LLB->LLB_MVAE
						Endif
						Exit
					Endif
				Endif
				dbSkip()
			EndDo
		Else
			//Buscando a margem de valor agregado e pmpf
			dbSelectArea("LEZ")
			dbSetOrder(1)
			dbSeek(xFilial("LEZ")+_cEst+SB1->B1_X_CT+_cXTpop)
			While !Eof() .And. LEZ->LEZ_FILIAL = xFilial("LEZ") .And. LEZ->LEZ_PROD == SB1->B1_X_CT .And.;
				_cEst == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cXTpop
				If _cTipo $ "D/B"
					SF1->(dbSetOrder(1))
					SF1->(dbSeek(xFilial("SF1")+_cNfOrig+_cNSerie),.t.) //busca dt de emissao da nf de compra
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SF1->F1_EMISSAO >= LEZ->LEZ_DATADE .And. SF1->F1_EMISSAO <= LEZ->LEZ_DATAAT
						//Valor PMPF
						_nPMPF := LEZ->LEZ_PMPF
						//Valor MVA
						If _cEst == SM0->M0_ESTENT // MVA Interna
							_nMVA := LEZ->LEZ_MVAI
						Else // MVA Interestadual
							_nMVA := LEZ->LEZ_MVAE
						Endif
						Exit
					Endif
				Else
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If dDataBase >= LEZ->LEZ_DATADE .And. dDataBase <= LEZ->LEZ_DATAAT
						//Valor PMPF
						_nPMPF := LEZ->LEZ_PMPF
						//Valor MVA
						If _cEst == SM0->M0_ESTENT // MVA Interna
							_nMVA := LEZ->LEZ_MVAI
						Else // MVA Interestadual
							_nMVA := LEZ->LEZ_MVAE
						Endif
						Exit
					Endif
				Endif
				dbSkip()
			EndDo
		Endif

		If _lFecpSt .And. _cTipo $ "D"
			_lFecpSt := .F.
		Endif

		If _lFecpSt
			If SF4->F4_ISEFECP == "2"
				If CFC->(dbSeek(xFilial("CFC")+_cMvEstado+_cEst+_cProduto))
					_nAlqFcpST :=  CFC->CFC_ALQFCP
					If _nAlqFcpST > 0
						_nAliqST := _nAliqST + _nAlqFcpST
					Endif
				Endif
			Endif
		Endif
		//efetuando o calculo da base do ICMS e do valor do ICMS - se possuir ICMS PP
		if SF4->F4_ICM == "S"

			//MVA
			If _cMvBasret == "S"
				_nBsSTMVA := (_BASEICM * (1+(_nMVA/100))) * _reducao
			Else
				_nBsSTMVA := (_nValor  * (1+(_nMVA/100))) * _reducao
			EndIf
			//PMPF
			_nBsSTPMP := (QUANTITEM * _nPMPF) * _reducao
			_nBaseST  := IIf(_nBsSTMVA > _nBsSTPMP,_nBsSTMVA,_nBsSTPMP)
			_nIcmsST  := Round(_nBaseST  * (_nAliqST/100),2) - _VALICM

		else
			//PMPF
			_nBsSTPMP := (QUANTITEM * _nPMPF) * _reducao
			//MVA
			_nBsSTMVA := (_nValor * (1+(_nMVA/100))) * _reducao 

			_nBaseST  := IIf(_nBsSTMVA > _nBsSTPMP,_nBsSTMVA,_nBsSTPMP)
			_nIcmsST  := Round(_nBaseST  * (_nAliqST/100),2)

		endif

		If _lFecpSt
			If SF4->F4_ISEFECP == "2"
				_nBsFcpSt := Round(_nBaseST  * (_nAlqFcpST/100),2)
			Endif
		Endif

		if _nIcmsST < 0
		   _nIcmsSt := 0
		   _nBaseST := 0
		endif
		SA1->(RestArea(_aAreaSA1))
		SA2->(RestArea(_aAreaSA2))
		SB1->(RestArea(_aAreaSB1))
	ENDIF

	SF4->(RestArea(_aAreaSF4))
	RestArea(_aArea)

	Return({_nBaseST,_nIcmsST,_nAliqST,_nBsFcpSt,_nAlqFcpST})
EndIf

Return({""})
