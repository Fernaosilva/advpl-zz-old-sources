/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RFISA002 º Autor ³ Irina Sanches Piresº Data ³  13/08/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Utilizado para calcular a Base e o Valor do ICMS ST do Oleo³±±
±±³          ³ Diesel a ser destacado na mensagem de Nota Fiscal          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Total Distribuidora                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºArquivos  ³ SM4 - Cadastro de Formulas                                 º±±
±±º          ³ LBV - Cadastro de Tes Inteligente                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Update    ³ Efetuar a Gravação das Informações da Base e do ICMS ST    ³±±
±±³18/11/03  ³ em campos especificos a serem emitidos em relatorio        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Update    ³ Manutencao no Calculo das Formulas                         ³±±
±±³19/02/04  ³ Quando se tratar de Cliente Consumidor a e for venda Interna±±
±±³Irina     ³ sera utilizado o valor da mercadoria como base de calculo   ±±
±±³          ³ de destino                                                  ±±
±±³          ³ Quando se tratar de Cliente Consumidor a e for venda Inter- ±±
±±³          ³ estadual, sera utilizado o PMPF/MVA para calculo da origem  ±±
±±³          ³ e o valor da mercadoria como base de calculo de destino     ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

User Function RFISA002()

SetPrvt("_cAlias,_nIndex,_nRecno")

_cAlias := Alias()
_nIndex := IndexOrd()
_nRecno := Recno()

lNewTab := .T.

//variaveis genericas
cMens     := _cClastb := _cTpop    := _cClas    := cClassTrib := _cTpCli := ""
_nQuant   := _nValor  := _nBaseDes := _nBaseOri := 0
_nReducao := _nRedOri := _nRedDes  := 0
_nComp    := _nCompD  := 1

//variaveis de Origem
_nPrOriM := _nPrOri := _nBaseO := _nIcmO := _nAliqSTO := _nMVAO := _nPMPFO := 0

//variaveis de Destino
_nPrDesM := _nPrDes := _nBaseD := _nIcmD := _nAliqSTD := _nMVAD := _nPMPFD := 0

cOriDest := ""

cAliasSD2 := Iif (type("PARAMIXB")=="U","SD2",PARAMIXB[1])

If Empty(cAliasSD2)
	Return(cMens)
Endif

SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)
Endif

nQuantOD  := GetNewPar("MV_QUANTOD",1) // Quantidade de Oleo Diesel

dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial("SB1")+SD2->D2_COD)
	_cClastb := SB1->B1_X_CT //classificacao tributaria do cliente
	_cTpCli  := SB1->B1_TIPO
Else
	MsgAlert(" Produto nao Cadastrado! ")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca tipo de operação no Pedido de Vendas para busca das    ³
//³ aliquotas de ICMS PP e ST                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
dbSetOrder(1)
If dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
	_cTpop := SC6->C6_X_TPOP
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca o percentual de Redução da Base de ICMS ST para alguns ³
//³ UF´s.Configuração efetuada no TES, no campo F4_BSICMST       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF4->(dbSetOrder(1))
SF4->(msSeek(xFilial("SF4")+SD2->D2_TES))
if SF4->F4_BSICMST > 0
	_nReducao := ((100-SF4->F4_BSICMST)/100)
endif

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("LLA_PROD"))
	If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
		lNewTab := .F.
	Else
		Final("Ambiente desatualizado. Entre em contato com o suporte.")
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de Destino - Venda Interna    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
If dbSeek(xFilial("LBX")+_cTpop)
	While !Eof() .And. LBX->LBX_FILIAL == xFilial("LBX") .And. LBX->LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If SD2->D2_EMISSAO >= LBX->LBX_DATADE .And. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .And.;
			_cClastb        $ LBX->LBX_PROD .And.;
			SA1->A1_EST     $ LBX->LBX_UF .And.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTD := LBX->LBX_ICMSST
			If LBX->LBX_REDDES > 0
				_nRedDes	:= ((100-LBX->LBX_REDDES)/100) // Só existe redução se Destino for BA
			Else
//Alterado por Pinheiro em 08/10/2014.Solicitado pela PB.
//				_nRedDes	:= _nReducao
				_nRedDes	:= LBX->LBX_REDDES
			Endif
			Exit
		Endif
		dbSkip()
	EndDo
Else
	MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas!")
Endif

If lNewTab
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de destino - Venda Interna  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LLB")
	dbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
	If dbSeek(xFilial("LLB")+SA1->A1_EST+_cClastb+_cTpop)
		While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == _cClastb .And.;
			SA1->A1_EST == LLB->LLB_UF .And. LLB->LLB_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LLB->LLB_DATADE .And. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
				If LLB->LLB_PMPF > 0
					_nPMPFD := LLB->LLB_PMPF
				EndIf
				If SM0->M0_ESTENT == SA1->A1_EST  //Venda Interna
					_nMVAD  := LLB->LLB_MVAI/100  // MVA Interna
				Else
					_nMVAD  := LLB->LLB_MVAE/100  // MVA Interestadual
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF nao cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interna    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Findfunction("T_cFA009PBASE")
		_nBaseDes:=T_CFA009PBASE(xFilial("LLA"),SA1->A1_EST,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO,"LLA")
		If _nBaseDes<=0
			If _nMVAD > 0
				MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Else
		dbSelectArea("LLA")
		dbSetOrder(1)
		If dbSeek(xFilial("LLA")+SA1->A1_EST+_cClastb)
			While !Eof() .And. LLA->LLA_FILIAL == xFilial("LLA") .And. LLA->LLA_PROD == _cClastb .And.;
				SA1->A1_EST == LLA->LLA_UF
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LLA->LLA_DATADE .And. SD2->D2_EMISSAO <= LLA->LLA_DATAAT
					_nBaseDes := LLA->LLA_PRBASE //preco base
					Exit
				Endif
				dbSkip()
			EndDo
		Elseif _nMVAD > 0
			MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
		Endif
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de destino - Venda Interna  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LEZ")
	dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
	If dbSeek(xFilial("LEZ")+SA1->A1_EST+_cClastb+_cTpop)
		While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == _cClastb .And.;
			SA1->A1_EST == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .And. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
				If LEZ->LZE_PMPF > 0
					_nPMPFD := LEZ->LEZ_PMPF
				EndIf
				If SM0->M0_ESTENT == SA1->A1_EST  //Venda Interna
					_nMVAD  := LEZ->LEZ_MVAI/100  // MVA Interna
				Else
					_nMVAD  := LEZ->LEZ_MVAE/100  // MVA Interestadual
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF nao cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interna    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Findfunction("T_cFA009PBASE")
		_nBaseDes:=T_CFA009PBASE(xFilial("LEY"),SA1->A1_EST,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO,"LEY")
		If _nBaseDes<=0
			If _nMVAD > 0
				MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Else
		dbSelectArea("LEY")
		dbSetOrder(1)
		If dbSeek(xFilial("LEY")+SA1->A1_EST+_cClastb)
			While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == _cClastb .And.;
				SA1->A1_EST == LEY->LEY_UF
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LEY->LEY_DATADE .And. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
					_nBaseDes := LEY->LEY_PRBASE //preco base
					Exit
				Endif
				dbSkip()
			EndDo
		Elseif _nMVAD > 0
			MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
		Endif
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de origem - Venda Interestadual     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
If dbSeek(xFilial("LBX")+_cTpop)
	While !Eof() .And. LBX_FILIAL == xFilial("LBX") .And. LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If SD2->D2_EMISSAO >= LBX->LBX_DATADE .And. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .And.;
			_cClastb        $ LBX->LBX_PROD .And.;
			SM0->M0_ESTENT  $ LBX->LBX_UF .And.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTO := LBX->LBX_ICMSST
			If LBX->LBX_REDORI > 0
				_nRedOri := ((100-LBX->LBX_REDORI)/100) // Só existe redução se Origem for BA
			Else
				_nRedOri := _nReducao
			Endif
			Exit
		Endif
		dbSkip()
	EndDo
Else
	MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas! ")
Endif

If SM0->M0_ESTENT <> SA1->A1_EST	
	If lNewTab
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LLB")
		dbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
		If dbSeek(xFilial("LLB")+SM0->M0_ESTENT+_cClastb+_cTpop)
			While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == _cClastb .And.;
				SM0->M0_ESTENT == LLB->LLB_UF .And. LLB->LLB_TPOP == _cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LLB->LLB_DATADE .And. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
					If LLB->LLB_PMPF > 0
						_nPMPFO := LLB->LLB_PMPF
					EndIf
					If LLB->LLB_MVAI > 0
						_nMVAO  := LLB->LLB_MVAI/100  //MVA Interna
					Endif
					Exit
				Endif
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF nao cadastrados! ")
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de destino - venda interestadual    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Findfunction("T_cFA009PBASE")
			_nBaseOri:=T_CFA009PBASE(xFilial("LLA"),SM0->M0_ESTENT,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO,"LLA")
			If _nBaseOri<=0
				If _nMVAO > 0
					MsgAlert("Preco Base -> UF Origem / Produto nao cadastrados! ")
				Endif
			Endif
		Else
			dbSelectArea("LLA")
			dbSetOrder(1)
			If dbSeek(xFilial("LLA")+SM0->M0_ESTENT+_cClastb)
				While !Eof() .And. LLA->LLA_FILIAL == xFilial("LLA") .And. LLA->LLA_PROD == _cClastb .And.;
					SM0->M0_ESTENT == LLA->LLA_UF
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SD2->D2_EMISSAO >= LLA->LLA_DATADE .And. SD2->D2_EMISSAO <= LLA->LLA_DATAAT
						_nBaseOri := LLA->LLA_PRBASE //preco base
						Exit
					Endif
					dbSkip()
				EndDo
			ElseIf _nMVAO > 0
				MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LEZ")
		dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
		If dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+_cClastb+_cTpop)
			While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == _cClastb .And.;
				SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .And. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
					If LEZ->LEZ_PMPF > 0
						_nPMPFO := LEZ->LEZ_PMPF
					EndIf
					If LEZ->LEZ_MVAI > 0
						_nMVAO  := LEZ->LEZ_MVAI/100  //MVA Interna
					Endif
					Exit
				Endif
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF nao cadastrados! ")
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de destino - venda interestadual    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Findfunction("T_cFA009PBASE")
			_nBaseOri:=T_CFA009PBASE(xFilial("LEY"),SM0->M0_ESTENT,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO,"LEY")
			If _nBaseOri<=0
				If _nMVAO > 0
					MsgAlert("Preco Base -> UF Origem / Produto nao cadastrados! ")
				Endif
			Endif
		Else
			dbSelectArea("LEY")
			dbSetOrder(1)
			If dbSeek(xFilial("LEY")+SM0->M0_ESTENT+_cClastb)
				While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == _cClastb .And.;
					SM0->M0_ESTENT == LEY->LEY_UF
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SD2->D2_EMISSAO >= LEY->LEY_DATADE .And. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
						_nBaseOri := LEY->LEY_PRBASE //preco base
						Exit
					Endif
					dbSkip()
				EndDo
			ElseIf _nMVAO > 0
				MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Endif
Endif

/*
±±³ Memoria de calculo Operação Interna / Interestadual - PMPF E MVA
±±³
±±³ Pauta = (Preço Base / 100-Alíquota Interna)*Redução*MVA
±±³ PMPF: considera o PMPF informado no cadastro de MVA / PMPF
±±³ Redução: parametrização em F4_BSICMST Ou LBX->LBX_REDORI / LBX->LBX_REDDES
±±³
±±³ Detalhe da mensagem impressa no DANFE em informações complementares
±±³
±±³ Base ST = Pauta * Quantidade
±±³ ICMS = Base ST * Aliquota Origem
±±³ // QUANDO A ORIGEM FOR BA IRÁ EXISTIR REDUCAO
*/

if _nPMPFD > 0
	If _cTpCli == "MP"
		_nPrDes := (_nPMPFD / nQuantOD)
	Else
		//_nPrdes :=  _nPMPFD
		_nPrDes :=  (_nPMPFD/nQuantOD)
	Endif
	//Aplica reducao PMPF conforme Artigo 268 do RICMS-BA, inciso XXIII
	If SM0->M0_ESTENT <> SA1->A1_EST
		IF _nRedDes > 0
			_nPrDes := _nPrDes * _nRedDes
		Endif
	Else
		If _nRedDes > 0
			_nPrDes := _nPrDes * _nRedDes
		Endif
		If _nRedOri > 0
			_nPrDes := _nPrDes * _nRedOri
		Endif
	Endif
EndIf
If _nMVAD >0
	if SM0->M0_ESTENT <> SA1->A1_EST
		_nPrDesM := (_nBaseDes/((100-_nAliqSTD)/100)) * _nRedDes * (1+_nMVAD)
	else
		_nPrDesM := (_nBaseDes/((100-_nAliqSTD)/100)) * _nRedOri * (1+_nMVAD)
	endif
EndIf

//Faz a conta com PMPF e MVA e fica com o preco maior
If _nPrDesM > _nPrDes
	_nPrDes := _nPrDesM
EndIf

if SM0->M0_ESTENT <> SA1->A1_EST
	if _nPMPFO > 0
		If _cTpCli == "ME" .Or. _cTpCli == "MP"   // Alterado - Airton Solicitação do Fiscal - Planilha Icms Dados Adcionais (Diesel B)
			_nPrOri := (_nPMPFO / nQuantOD)
		//Else
			//_nPrOri := _nPMPFO
			//_nPrOri := (_nPMPFO / nQuantOD)
		Endif
		//Aplica redução PMPF conforme Artigo 268 do RICMS-BA, inciso XXIII
		If _nRedOri > 0
			_nPrOri := _nPrOri * _nRedOri
		EndIf
	EndIf
	If _nMVAO > 0
		_nPrOriM := ((_nBaseOri/((100-_nAliqSTO)/100)) * _nRedOri * (1+_nMVAO))
	EndIf
	//Faz a conta com PMPF e MVA e fica com o preço maior
	If _nPrOriM > _nPrOri
		_nPrOri := _nPrOriM
		_nPMPFO := 0
	EndIf

EnDif


//********************************************************************************* //
//acumula as quantidades do memso produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //

//********************************************************************************* //
Sb1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
_cClas := SB1->B1_X_CT

If SB1->B1_X_CT == _cClas //verifica se pertence ao mesmo grupo de produtos 
	_nQuant += SD2->D2_QUANT
	_nValor += SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI
	Reclock("SD2",.F.)
	If SA1->A1_X_CT $ alltrim(GetMV("MV_X_CTCLI")) //cliente consumidor
		SD2->D2_BRICMSD := Round((Round(_nPrDes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp,2)
		SD2->D2_ICMRETD := Round(((Round(_nPrDes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp) * (_nAliqSTD/100),2)
	Else  //cliente revendedor
		SD2->D2_BRICMSD := Round(_nPrDes*(SD2->D2_QUANT * _nComp),2)
		SD2->D2_ICMRETD := Round((_nPrDes*(SD2->D2_QUANT * _nComp))* (_nAliqSTD/100),2)
	Endif
	If SM0->M0_ESTENT <> SA1->A1_EST
		SD2->D2_BRICMSO := Round(_nPrOri*(SD2->D2_QUANT * _nComp),2)
		SD2->D2_ICMRETO := Round((_nPrOri*(SD2->D2_QUANT * _nComp))* (_nAliqSTO/100),2)
	Endif
	MsUnLock()
Endif

/*
±±³ -- IMPRESSAO DE MENSAGEM NO DANFE
±±³ Memoria de Calculo para demonstrar a mensagem
±±³ Pauta = (Preco Base / 100-Aliquota Interna)*Reducao*MVA
±±³ Base ST = Pauta * Quantidade
±±³ ICMS = Base ST * Aliquota Origem
*/

//Mensagem de Origem
If SM0->M0_ESTENT <> SA1->A1_EST
	IF _cTpCli == "ME"  .Or. _nPMPFO > 0
		_nBaseO  := round(_nPrOri*(_nQuant * nQuantOD),2)	//_nBaseO  := round(_nPrOri*(_nQuant),2)	
	Else
		_nBaseO  := round(_nPrOri*(_nQuant),2)    // Alterado - Airton
	Endif	
	cMens  := cMens + " DIESEL-BC ST ORIG =R$ " + Alltrim(Transform(_nBaseO,"@E 999,999,999.99"))
	_nIcmO := round(_nBaseO * (_nAliqSTO/100),2)
	cMens  := cMens + " ICMS ST ORIG =R$ " + Alltrim(Transform(_nIcmO,"@E 999,999,999.99"))
EndIf

//Alterado por Pinheiro em 22/09/2014 a PEdido do Nadilson e Francisco
//if !(SM0->M0_ESTENT == SA1->A1_EST  .And. SA1->A1_TIPO=="F")
	//Mensagem de Destino / Origem

	//Mensagem de Destino
//Alterado por Pinheiro em 30/09/2014. Solicitado pela Petrobahia, modificar o calculo na condição ElseIf
	If !Empty(_nPrDes)
		If _cTpCli == "MP" .Or. _nPMPFD > 0
			If _nRedDes > 0
				_nBaseD := (_nPrDes * SD2->D2_QUANT )
			Else
				_nBaseD := round(_nPrDes*(_nQuant),2)
			EndIf
		Else
			_nBaseD := round(_nPrDes*(_nQuant * nQuantOD),2)
		Endif
	Endif

	If SM0->M0_ESTENT <> SA1->A1_EST
		cOriDest := "DEST"
	Else
		cOriDest := "ORIG"
	EndIf

	If !Empty(cMens)
		cMens += " / "
	EndIf

	cMens  := cMens + " DIESEL-BC ST " +cOriDest+" =R$ " + Alltrim(Transform(_nBaseD,"@E 999,999,999.99"))
	_nIcmD := round(_nBaseD * (_nAliqSTD/100),2)
	cMens  := cMens + " ICMS ST " +cOriDest+" =R$ " + Alltrim(Transform(_nIcmD,"@E 999,999,999.99"))
//EndIf

DbSelectArea(_cAlias)
DbSetOrder(_nIndex)
DbGoTo(_nRecno)

Return(cMens)
