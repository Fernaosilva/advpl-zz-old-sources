/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RFISA008 º Autor ³ Totvs                      ³  18/02/2008º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Utilizado para calcular a Base e o Valor do ICMS ST da QAV- ±±
±±³          ³ JET - FULL                                                 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Total Distribuidora                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºArquivos  ³ SM4 - Cadastro de Formulas                                 º±±
±±º          ³ LBV - Cadastro de Tes Inteligente                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Update    ³                                                            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

User Function RFISA008()

SetPrvt("_cAlias,_nIndex,_nRecno,cMens")

_cAlias := Alias()
_nIndex := IndexOrd()
_nRecno := Recno()

//variaveis Genericas
cMens     := _cClastb := _cTpop    := _cClas    := _cTpCli := ""
_nQuant   := _nValor  := _nBaseDes := _nBaseOri := 0

_nComp    := _nCompD  := 1

//variaveis de Origem
_nProri   := _nBaseO  := _nIcmO  := _nAliqSTO :=  _nMVAO  := _nPMPFO := 0

//variaveis de Destino
_nPrdes   := _nBaseD  := _nIcmD  := _nAliqSTD :=  _nMVAD  := _nPMPFD := 0

cOriDest := ""

cAliasSD2 := Iif (type("PARAMIXB")=="U","SD2",PARAMIXB[1])

If Empty(cAliasSD2)
   Return(cMens)
Endif

SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)
Endif

nQuantQav := GetNewPar("MV_QUANTQA",1) // Proporção do querosene de aviação


dbSelectArea("SB1")
dbSetOrder(1)
if dbSeek(xFilial("SB1")+SD2->D2_COD)
	_cClastb := SB1->B1_X_CT //classificacao tributaria do cliente
	_cTpCli	 := SB1->B1_TIPO
else
	MsgAlert(" Produto nao Cadastrado! ")
enDif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca tipo de operação no Pedido de Vendas para busca das    ³
//³ aliquotas de ICMS PP e ST                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
dbSetOrder(1)
if dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
	_cTpop := SC6->C6_X_TPOP
enDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de destino - Venda Interestadual  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
if dbSeek(xFilial("LBX")+_cTpop)
	do While !eof() .and. LBX->LBX_FILIAL = xFilial("LBX") .and. LBX->LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
			_cClastb        $ LBX->LBX_PROD .and.;
			SA1->A1_EST     $ LBX->LBX_UF .and.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTD := LBX->LBX_ICMSST
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas! ")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca da MVA e PMPF de destino - Venda Interestadual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LEZ")
dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
if dbSeek(xFilial("LEZ")+SA1->A1_EST+_cClastb+_cTpop)
	do While !eof() .and. LEZ->LEZ_FILIAL = xFilial("LEZ") .and. LEZ->LEZ_PROD == _cClastb .AND.;
		SA1->A1_EST == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
			if LEZ->LEZ_PMPF > 0
				_nPMPFD := LEZ->LEZ_PMPF
			else
				if SM0->M0_ESTENT == SA1->A1_EST  //Venda Interna
					_nMVAD := LEZ->LEZ_MVAI/100   // MVA Interna
				else
					_nMVAD := LEZ->LEZ_MVAE/100   // MVA Interestadual
				endif
			enDif
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert("Produto / UF nao cadastrados! ")
enDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca preco de refinaria no UF de Destino - Venda Interestadual ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Findfunction("T_cFA009PBASE")
	_nBasedes:=T_CFA009PBASE(xFilial("LEY"),SA1->A1_EST,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
	IF _nBaseDes<=0
		If _nMVAD > 0
			MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
		enDif
	Endif
Else
	dbSelectArea("LEY")
	dbSetOrder(1)
	if dbSeek(xFilial("LEY")+SA1->A1_EST+_cClastb)
		do While !eof() .and. LEY->LEY_FILIAL = xFilial("LEY") .and. LEY->LEY_PROD == _cClastb .AND.;
			SA1->A1_EST == LEY->LEY_UF
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LEY->LEY_DATADE .and. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
				_nBaseDes := LEY->LEY_PRBASE //preco base
				exit
			endif
			dbSkip()
		enDdo
	elseif _nMVAD > 0
		MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
	enDif
Endif

//Venda Interestadual
if SM0->M0_ESTENT <> SA1->A1_EST

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca das aliquotas de ICMS PP e ST de origem - venda interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LBX")
	dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
	if dbSeek(xFilial("LBX")+_cTpop)
		do While !eof() .and. LBX_FILIAL = xFilial("LBX") .and. LBX_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
				_cClastb        $ LBX->LBX_PROD .and.;
				SA1->A1_X_CT    $ LBX->LBX_CTCLI  .and.;
				SM0->M0_ESTENT  $ LBX->LBX_UF
				//Busca as aliquotas de ICMS proprio e substituto
				_nAliqSTO := LBX->LBX_ICMSPP
				exit
			endif
			dbSkip()
		enDdo
	else
		MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas! ")
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de origem - venda interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LEZ")
	dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
	if dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+_cClastb+_cTpop)
		do While !eof() .And. LEZ->LEZ_FILIAL = xFilial("LEZ") .And. ;
			SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ->LEZ_PROD == _cClastb .AND. LEZ->LEZ_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
				if LEZ->LEZ_PMPF > 0
					_nPMPFO := LEZ->LEZ_PMPF
				else
					_nMVAO  := LEZ->LEZ_MVAI/100 //MVA Interna
				endif
				exit
			endif
			dbSkip()
		enDdo
	else
		MsgAlert("Produto / UF nao cadastrados! ")
	enDif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Origem - venda interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Findfunction("T_cFA009PBASE")
		_nBaseOri:=T_CFA009PBASE(xFilial("LEY"),SA1->A1_EST,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
		IF _nBaseori<=0
			If _nMVAO > 0
				MsgAlert("Preco Base -> UF Origem / Produto nao cadastrados! ")
			Endif
		EnDif
	Else
		dbSelectArea("LEY")
		dbSetOrder(1)
		if dbSeek(xFilial("LEY")+SM0->M0_ESTENT+_cClastb)
			do While !eof() .and. LEY->LEY_FILIAL = xFilial("LEY") .and. LEY->LEY_PROD == _cClastb .AND.;
				SM0->M0_ESTENT == LEY->LEY_UF
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				if  SD2->D2_EMISSAO >= LEY->LEY_DATADE .and. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
					_nBaseori := LEY->LEY_PRBASE //preco base
					exit
				endif
				dbSkip()
			enDdo
		elseif _nMVAO > 0
			MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados! ")
		Endif
	Endif
Endif

/*
±±³ Memoria de calculo Operação Interna / Interestadual - PMPF E MVA
±±³
±±³ MVA: Pauta = (Preço Base / 100-Alíquota Interna)*MVA
±±³ PMPF: considera o PMPF cadastrado na tabela LEZ
±±³
±±³
±±³ Detalhe da mensagem impressa no DANFE em informações complementares
±±³
±±³ Base ST = Pauta * Quantidade
±±³ ICMS  = Base ST * Alíquota Interna
±±³
*/

if _nPMPFD > 0
	If _cTpCli == "MP"
		_nPrdes := (_nPMPFD / nQuantQav)
	Else
		_nPrdes := _nPMPFD
	Endif
Else
	_nPrdes := (_nBasedes/((100-_nAliqSTD)/100)) * (1+_nMVAD)
Endif

if SM0->M0_ESTENT <> SA1->A1_EST
	if _nPMPFO > 0
		If _cTpCli == "MP"
			_nProri := (_nPMPFO  / nQuantQav)
		Else
			_nProri := _nPMPFO
		Endif
	Else
		_nProri := (_nBaseori/((100-_nAliqSTO)/100)) * (1+_nMVAO)
	Endif
Endif

//********************************************************************************* //
//acumula as quantidades do memso produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //

//********************************************************************************* //
Sb1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
_cClas := SB1->B1_X_CT

if SB1->B1_X_CT == _cClas //pertence ao mesmo grupo de produtos
	_nQuant += SD2->D2_QUANT
	_nValor += SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI

		Reclock("SD2",.F.)
		If SA1->A1_X_CT $ alltrim(GetMV("MV_X_CTCLI")) //cliente consumidor
			SD2->D2_BRICMSD := Round((SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp,2)
			SD2->D2_ICMRETD := Round(((SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp) * (_nAliqSTD/100),2)
		else  //cliente revendedor
			SD2->D2_BRICMSD := Round(_nPrdes*(SD2->D2_QUANT * _nComp),2)
			SD2->D2_ICMRETD := Round((_nPrdes*(SD2->D2_QUANT * _nComp))* (_nAliqSTD/100),2)
		endif
		If SM0->M0_ESTENT <> SA1->A1_EST
			SD2->D2_BRICMSO := Round(_nProri*(SD2->D2_QUANT * _nComp),2)
			SD2->D2_ICMRETO := Round((_nProri*(SD2->D2_QUANT * _nComp))* (_nAliqSTO/100),2)
		Endif
		MsUnLock()

enDif

/*
±±³ -- IMPRESSAO DE MENSAGEM NO DANFE
±±³ Memoria de Calculo para demonstrar a mensagem
±±³ Preco ou Pauta = (Preco Base / 100-Aliquota Interna)*MVA*Quantidade*Aliquota Interna
±±³ Base ST = pauta * Quantidade
±±³ ICMS = Base ST * Aliquota Interna
*/

//Mensagem de Origem
If SM0->M0_ESTENT <> SA1->A1_EST
	If _cTpCli == "MP" .Or. _nPMPFO > 0
		_nBaseO := round(_nProri*(_nQuant),2)
	Else
		_nBaseO := round(_nProri*(_nQuant * nQuantQav),2)
	Endif
	cMens  := cMens + " QAV-BC ST ORIG =R$ " + Alltrim(Transform(_nBaseO,"@E 999,999,999.99"))
	_nIcmO := round(_nBaseO * (_nAliqSTO/100),2)
	cMens  := cMens + " ICMS ST ORIG =R$ " + Alltrim(Transform(_nIcmO,"@E 999,999,999.99"))
Endif

	//Mensagem de Destino
	if !Empty(_nPrdes)
		If _cTpCli == "MP" .Or. _nPMPFD > 0
			_nBaseD := round(_nPrdes*(_nQuant),2)
		Else
			_nBaseD := round(_nPrdes*(_nQuant * nQuantQav),2)
		endif
	endif

	If SM0->M0_ESTENT <> SA1->A1_EST
		cOriDest := "DEST"
	Else
		cOriDest := "ORIG"
	EndIf

	If !Empty(cMens)
		cMens += " / "
	EndIf

	If SM0->M0_ESTENT <> SA1->A1_EST
		cMens  := cMens + " QAV-BC ST " +cOriDest+" =R$ " + Alltrim(Transform(_nBaseD,"@E 999,999,999.99"))
		_nIcmD := round(_nBaseD * (_nAliqSTD/100),2)
		cMens  := cMens + " ICMS ST " +cOriDest+" =R$ " + Alltrim(Transform(_nIcmD,"@E 999,999,999.99"))
	Else
		cMens  := cMens + " QAV-BC ST " +cOriDest+" =R$ " + Alltrim(Transform(SD2->D2_BRICMSD,"@E 999,999,999.99"))
		cMens  := cMens + " ICMS ST " +cOriDest+" =R$ " + Alltrim(Transform(SD2->D2_ICMRETD,"@E 999,999,999.99"))
	Endif

DbSelectArea(_cAlias)
DbSetOrder(_nIndex)
DbGoTo(_nRecno)

Return(cMens)
