#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RFISA007  ºJorge Souza	             º Data ³ 16/07/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Utilizado para calcular a Base e o Valor do ICMS ST da 	   ±±
±±³          ³ Diesel B-100 a ser destacado na mensagem de Nota Fiscal    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³	         ³ Efetuar a Gravação das Informações da Base ST e do ICMS ST ³±±
±±³		     ³ em campos especificos a serem emitidos em relatorio        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³ LBV - Tes Inteligente									  º±±
±±º			   SM4 - Cadastro de Formulas 
±±º            SG1 - Cadastro de Estrutura                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Return   ³ cMens - ao Fonte NFESEFAZ    							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Template Function RFISA007()

//variaveis genericas
Local cMens		:= ""
Local cMensO   	:= ""

Local cMensD 	:= ""
Local cClastb  	:= ""
Local cTpop    	:= ""
Local cClas   	:= ""
Local cTitulo	:= ""
Local cMensagem := ""
Local cHelp		:= ""
Local cClassTrib :=""

Local nBaseDes 	:= 0
Local nBaseOri 	:= 0
Local nCompO 	:= 0
Local nCompD  	:= 0
Local nValor    := 0
Local nQuant	:= 0
Local nRedDes   := 1
Local nRedOri	:= 1
Local nReducao 	:= 1

//variaveis de Origem
Local nProri   	:= 0
Local nAliqSTO 	:= 0
Local nMVAO 	:= 0
Local nPMPFO 	:= 0

//variaveis de Destino
Local nPrdes    := 0
Local nAliqSTD 	:= 0
Local nMVAD  	:= 0
Local nPMPFD   	:= 0 

Local lNewTab   := .T.

// tratamento para validar se existe o AliasSD2 correto se não return cMens
Local cAliasSD2 := Iif (PARAMIXB==NIL,"",PARAMIXB[1])

If Empty(cAliasSD2)
   Return(cMens)
Endif

SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)
Endif

//Parâmetro que guarda o código da Classificação Tributária do Diesel B100
cClassTrib := GetNewPar("MV_DIEB100","") 

//Mostra a mensagem de Criação do parâmetro caso ele não esteja criado/preenchido.
If Empty(cClassTrib)
	cTitulo		:= "ATENÇÃO"
	cMensagem	:= "O parâmetro MV_DIEB100 não está definido no dicionário de dados ou o seu conteúdo é inválido. "
	cMensagem	+= "Com isto irá impactar diretamente na mensagem de Diesel B100, apresentado em informações complementares do Danfe "
	cMensagem	+= "uma vez que haver estrutura para este produto. "
	cMensagem   += "Para que a rotina continue corretamente, "
	cMensagem	+= "será necessário respeitar a solução proposta abaixo."
	cHelp		:= "Execute o compatibilizador UPDTEMPDCL para criação do parâmetro MV_DIEB100 na tabela SX6 "
	cHelp		+= "Parâmetro que indica a Classificação Tributária da 'Diesel B100'."
	cHelp		+= "Para maiores referências, consultar a documentação que acompanha a rotina."
	xMagHelpFis(cTitulo,cMensagem,cHelp)
Endif   

DbSelectArea("SB1")
DbSetOrder(1)
If dbSeek(xFilial("SB1")+SD2->D2_COD)
	cClastb := SB1->B1_X_CT //classificacao tributaria do cliente
Else
	MsgAlert(" Produto não Cadastrado! ")
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca tipo de operação no Pedido de Vendas para busca das    ³
//³ aliquotas de ICMS PP e ST                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
dbSetOrder(1)
If dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
	cTpop := SC6->C6_X_TPOP
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca o percentual de Redução da Base de ICMS ST para alguns ³
//³ UF´s.Configuração efetuada no TES, no campo F4_BSICMST       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF4->(dbSetOrder(1))
SF4->(msSeek(xFilial("SF4")+SD2->D2_TES))
If SF4->F4_BSICMST > 0
	nReducao := ((100-SF4->F4_BSICMST)/100)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca a porcentagem da Diesel B100 na composicao do          ³
//³ Diesel / Biodiesel                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SG1")
DbOrderNickName("DCLSG1_01")
If dbSeek(xFilial()+SD2->D2_COD,.T.)
	While AllTrim(SD2->D2_COD) == AllTrim(SG1->G1_COD) .AND. ! Eof()
		SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))
		If SB1->B1_X_CT $ AllTrim(cClassTrib) .And.; 	
			SD2->D2_EMISSAO >= SG1->G1_INI .AND. SD2->D2_EMISSAO <= SG1->G1_FIM
			nCompO := SG1->G1_QUANT
			nCompD := SG1->G1_QUANT
		Endif
		dbSkip()
		Loop
	Enddo
Endif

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
DbSelectArea("LBX")
DbSetOrder(2) //LBX_FILIAL+LBX_TPOP
If dbSeek(xFilial("LBX")+cTpop)
	While !Eof() .and. LBX->LBX_FILIAL == xFilial("LBX") .And. LBX->LBX_TPOP == cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If SD2->D2_EMISSAO >= LBX->LBX_DATADE .And. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .And.;
			cClastb        $ LBX->LBX_PROD .And.;
			SA1->A1_EST    $ LBX->LBX_UF .And.;
			SA1->A1_X_CT   $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			nAliqSTD       := LBX->LBX_ICMSST
			If LBX->LBX_REDDES > 0
				nRedDes := ((100-LBX->LBX_REDDES)/100)
			Else
				nRedDes := nReducao
			Endif
			Exit
		Endif
		dbSkip()
	Enddo
Else
	MsgAlert ("Produto / UF / Tipo de Operação não possuem Alíquotas Cadastradas! ")
Endif

If lNewTab
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca da MVA e PMPF de destino - Venda Interna  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LLB")
	DbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
	If dbSeek(xFilial("LLB")+SA1->A1_EST+cClastb+cTpop)
		While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == cClastb .And.;
			SA1->A1_EST == LLB->LLB_UF .And. LLB->LLB_TPOP == cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LLB->LLB_DATADE .and. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
				If LLB->LLB_PMPF > 0
					nPMPFD := LLB->LLB_PMPF
				Else
					If SM0->M0_ESTENT == SA1->A1_EST //Venda Interna
						nMVAD := LLB->LLB_MVAI/100 // MVA Interna
					Else
						nMVAD := LLB->LLB_MVAE/100 // MVA Interestadual
					Endif
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF não cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interna    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LLA")
	DbSetOrder(1)
	If dbSeek(xFilial("LLA")+SA1->A1_EST+cClastb)
		While !Eof() .And. LLA->LLA_FILIAL == xFilial("LLA") .And. LLA->LLA_PROD == cClastb .And.;
			SA1->A1_EST == LLA->LLA_UF
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LLA->LLA_DATADE .And. SD2->D2_EMISSAO <= LLA->LLA_DATAAT
				nBaseDes := LLA->LLA_PRBASE //preco base
				Exit
			Endif
			dbSkip()
		EndDo
	ElseIf nMVAD > 0
		MsgAlert("Preco Base -> UF Destino / Produto não cadastrados! ")
	EnDif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca da MVA e PMPF de destino - Venda Interna  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LEZ")
	DbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
	If dbSeek(xFilial("LEZ")+SA1->A1_EST+cClastb+cTpop)
		While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == cClastb .And.;
			SA1->A1_EST == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
				If LEZ->LEZ_PMPF > 0
					nPMPFD := LEZ->LEZ_PMPF
				Else
					If SM0->M0_ESTENT == SA1->A1_EST //Venda Interna
						nMVAD := LEZ->LEZ_MVAI/100 // MVA Interna
					Else
						nMVAD := LEZ->LEZ_MVAE/100 // MVA Interestadual
					Endif
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF não cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interna    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("LEY")
	DbSetOrder(1)
	If dbSeek(xFilial("LEY")+SA1->A1_EST+cClastb)
		While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == cClastb .And.;
			SA1->A1_EST == LEY->LEY_UF
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LEY->LEY_DATADE .And. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
				nBaseDes := LEY->LEY_PRBASE //preco base
				Exit
			Endif
			dbSkip()
		EndDo
	ElseIf nMVAD > 0
		MsgAlert("Preco Base -> UF Destino / Produto não cadastrados! ")
	EnDif
Endif

//Venda Interestadual 
If SM0->M0_ESTENT <> SA1->A1_EST
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca das aliquotas de ICMS PP e ST de origem - Venda Interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LBX")
	dbSetOrder(2)
	If dbSeek(xFilial("LBX")+cTpop)
		While !Eof() .And. LBX->LBX_FILIAL == xFilial("LBX") .And. LBX->LBX_TPOP == cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LBX->LBX_DATADE .And. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .And.;
				cClastb        $ LBX->LBX_PROD .And.;
				SM0->M0_ESTENT $ LBX->LBX_UF .And.;
				SA1->A1_X_CT   $ LBX->LBX_CTCLI
				//Busca as aliquotas de ICMS proprio e substituto
				nAliqSTO := LBX->LBX_ICMSST
				If LBX->LBX_REDORI > 0
					nRedOri := ((100-LBX->LBX_REDORI)/100)
				Else
					nRedOri := nReducao
				Endif
				Exit
			Endif
		dbSkip()
		Enddo
	Else
		MsgAlert ("Produto / UF / Tipo de Operação não possuem Alíquotas Cadastradas! ")
	Endif
Endif
If SM0->M0_ESTENT <> SA1->A1_EST
	If lNewTab
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - Venda Interestadual      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LLB")
		dbSetOrder(1)
		If dbSeek(xFilial("LLB")+SM0->M0_ESTENT+cClastb+cTpop)
			While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == cClastb .And.;
				SM0->M0_ESTENT == LLB->LLB_UF .And. LLB->LLB_TPOP == cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LLB->LLB_DATADE .And. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
					If LLB->LLB_PMPF > 0
						nPMPFO  := LLB->LLB_PMPF
					Else
						nMVAO  := LLB->LLB_MVAI/100   // MVA Interna
					Endif
					Exit
				EndIf
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF não cadastrados! ")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de Origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LLA")
		dbSetOrder(1)
		If dbSeek(xFilial("LLA")+SM0->M0_ESTENT+cClastb)
			While !Eof() .And. LLA->LLA_FILIAL == xFilial("LLA") .And. LLA->LLA_PROD == cClastb .And.;
				SM0->M0_ESTENT == LLA->LLA_UF
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LLA->LLA_DATADE .And. SD2->D2_EMISSAO <= LLA->LLA_DATAAT
					nBaseOri := LLA->LLA_PRBASE //preco base
					Exit
				Endif
				dbSkip()
			EndDo
		ElseIf nMVAO > 0
			MsgAlert("Preço Base -> UF Destino / Produto não cadastrados! ")
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - Venda Interestadual      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LEZ")
		dbSetOrder(1)
		If dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+cClastb+cTpop)
			While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == cClastb .And.;
				SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .And. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
					If LEZ->LEZ_PMPF > 0
						nPMPFO  := LEZ->LEZ_PMPF
					Else
						nMVAO  := LEZ->LEZ_MVAI/100   // MVA Interna
					Endif
					Exit
				EndIf
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF não cadastrados! ")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de Origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LEY")
		dbSetOrder(1)
		If dbSeek(xFilial("LEY")+SM0->M0_ESTENT+cClastb)
			While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == cClastb .And.;
				SM0->M0_ESTENT == LEY->LEY_UF
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LEY->LEY_DATADE .And. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
					nBaseOri := LEY->LEY_PRBASE //preco base
					Exit
				Endif
				dbSkip()
			EndDo
		ElseIf nMVAO > 0
			MsgAlert("Preço Base -> UF Destino / Produto não cadastrados! ")
		Endif
	Endif
Endif

/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Calculo do preco que sera utilizado como base para o icms st destino  ³±±
±±³ no caso de alguns UF´s sera necessario reduzir a Base de calculo cfe  ³±±
±±³ definido no cadastro de TES F4_BSICMST                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
If nPMPFD > 0
	nPrdes :=  (nPMPFD * nRedDes)
	nCompD   := 1
Else
	If SM0->M0_ESTENT == SA1->A1_EST //operação interna
		nPrdes := (nBaseDes/((100-nAliqSTD)/100)) * ((1+nMVAD) * nRedDes )
	Else
		nPrdes := nBaseDes * ((1+nMVAD) * nRedDes )
	Endif
Endif

/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Operacoes interestaduais                                              ³±±
±±³ calculo do preco que sera utilizado como base para o icms st destino  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
If SM0->M0_ESTENT <> SA1->A1_EST
	If nPMPFO > 0
		nProri := ( nPMPFO * nRedOri )
		nCompO   := 1
	Else
		nProri := (nBaseOri/((100-nAliqSTO)/100)) * ((1+nMVAO) * nRedOri)
	Endif
Endif

//********************************************************************************* //
//Acumula as quantidades do mesmo produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //
//********************************************************************************* //
SB1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
cClas    := SB1->B1_X_CT

If SB1->B1_X_CT == cClas //verifica se pertence ao mesmo grupo de produtos 
	nQuant := SD2->D2_QUANT
	nValor := SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI
	//If (SD2->D2_BRICMSD == 0 .and. SD2->D2_ICMRETD == 0) .Or. (SD2->D2_BRICMSO == 0 .And. SD2->D2_ICMRETO == 0) 
		Reclock("SD2",.F.)
		If SA1->A1_X_CT $ alltrim(GetMV("MV_X_CTCLI")) //cliente consumidor 
			SD2->D2_BRICMSD := Round((Round(nPrdes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* nCompD,2)
			SD2->D2_ICMRETD := Round(((Round(nPrdes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* nCompD) * (nAliqSTD/100),2)
		else  //cliente revendedor
			SD2->D2_BRICMSD := Round(nPrdes*(SD2->D2_QUANT * nCompD),2)
			SD2->D2_ICMRETD := Round((nPrdes*(SD2->D2_QUANT * nCompD))* (nAliqSTD/100),2)
		endif
		if SM0->M0_ESTENT <> SA1->A1_EST
			SD2->D2_BRICMSO := Round(nProri*(SD2->D2_QUANT * nCompO),2)
			SD2->D2_ICMRETO := Round((nProri*(SD2->D2_QUANT * nCompO))* (nAliqSTO/100),2)
		endif
		MsUnLock()
	//Endif
EnDif

//Mensagem de Origem
If SM0->M0_ESTENT <> SA1->A1_EST
	cMensO  := " DIESEL BC ST ORIG=R$ " + Alltrim(str(SD2->D2_BRICMSO))
	cMensO  += " ICMS ST ORIG=R$ " +  Alltrim(str(SD2->D2_ICMRETO))
Endif
If SA1->A1_X_CT $ alltrim(GetMV("MV_X_CTCLI")) //Cliente Consumidor  //Mensagem de Destino
	cMensD  := " DIESEL BC ST DEST=R$ " + Alltrim(str(SD2->D2_BRICMSD))
	cMensD  += " ICMS ST DEST=R$ " + Alltrim(str(SD2->D2_ICMRETD))
Else //cliente revendedor
	cMensD  := " DIESEL BC ST DEST=R$ " + Alltrim(str(SD2->D2_BRICMSD))
	cMensD  += " ICMS ST DEST=R$ " + Alltrim(str(SD2->D2_ICMRETD))
Endif

cMens := cMensO + " " + cMensD
	
Return(cMens)
