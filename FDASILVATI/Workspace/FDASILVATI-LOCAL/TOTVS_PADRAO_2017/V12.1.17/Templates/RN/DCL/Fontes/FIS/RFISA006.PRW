#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RFISA006 º Autor ³ Jorge Souza				³  05/07/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Utilizado para calcular a Base e o Valor do ICMS ST do     -±±
±±³          ³ ÁLCOOL ETÍLICO HIDRATADO COMBUSTÍVEL - AEHC  			  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Total Distribuidora                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºArquivos  ³ SM4 - Cadastro de Formulas                                 º±±
±±º          ³ LBV - Classificação fiscal Automatica                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³	         ³ Efetuar a Gravação das Informações da Base e do ICMS ST    ³±±
±±³		     ³ em campos especificos a serem emitidos em relatorio        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Informação³ 									                          ³±±
±±³		     ³ Mensagem a ser apresentada em dados adicionais da Nota	  ³±±
±±³    	     ³ Fiscal das filiais do Estado da Bahia que venderem 		  ³±±
±±³    	     ³ internamente para outra congênere (Distribuidoras) -		  ³±±
±±³	  	 	 ³ Base ICMS Retido R$ / ICMS Retido R$ - utilizando o valor  ³±±
±±³  	 	 ³ da mercadoria como base de calculode destino 			  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function RFISA006()

//Variaveis caracter
Local cMens   	:= ""   // retorno da função com a msg concatenada
Local cClastb  	:= ""
Local cTpop	  	:= ""
Local nAliqSTD	:= 0
Local nBasePMPF := 0
Local nBaseMVA := 0

//variaveis para calculo
Local nPMPFD  	:= 0                                                      

// tratamento para filtrar o alias correto se não houve return cMens
Local cAliasSD2 := Iif (PARAMIXB==NIL,"",PARAMIXB[1])  

SetPrvt("cAlias,nIndex,nRecno,cMens")

cAlias := Alias()
nIndex := IndexOrd()
nRecno := Recno()

lNewTab := .T.

//Variaveis Genericas
cMens    := cClastb  := cTpop    := cClas   := ""                                                        

nBaseDes := nBaseOri := nValor   := nQuant := 0
nCompO   := nCompD := nReducao := 1

//Variaveis de Origem
nProri   := nBaseO  := nIcmO  := nAliqSTO :=  nMVAO  := nPMPFO := 0

//Variaveis de Destino
nPrdes   := nBaseD  := nIcmD  := nAliqSTD :=  nMVAD  := nPMPFD := 0

If Empty(cAliasSD2)
   Return(cMens)
Endif

SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)                                                               
Endif

dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial("SB1")+SD2->D2_COD)
	cClastb := SB1->B1_X_CT //classificacao tributaria do cliente
Else
	MsgAlert(" Produto nao Cadastrado ")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca tipo de operação no Pedido de Vendas para busca das    ³  
//³ aliquotas de ICMS PP e ST                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
dbSetOrder(1)
If dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
	cTpop := SC6->C6_X_TPOP
Endif
//INICIO  

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("LLA_PROD"))
	If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
		lNewTab := .F.
	Else
		Final("Ambiente desatualizado. Entre em contato com o suporte.")
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de destino - Venda Interestadual  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2) //LBX_FILIAL+LBX_TPOP
If dbSeek(xFilial("LBX")+cTpop)
	While !Eof() .and. LBX->LBX_FILIAL == xFilial("LBX") .And. LBX->LBX_TPOP == cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If SD2->D2_EMISSAO >= LBX->LBX_DATADE .And. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .And.;
			cClastb        $ LBX->LBX_PROD .And.;
			SA1->A1_EST    $ LBX->LBX_UF .And.;
			SA1->A1_X_CT   $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto    
			nAliqSTD := LBX->LBX_ICMSST
			nAliqSTO := LBX->LBX_ICMSPP 
			Exit
		Endif
		dbSkip()
	EndDo
Else
	MsgAlert ("Produto / UF / Tipo de Operação não possuem Aliquotas Cadastradas! ")
Endif

If lNewTab
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de destino - Venda Interestadual      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LLB")
	dbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
	If dbSeek(xFilial("LLB")+SA1->A1_EST+cClastb+cTpop)
		While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == cClastb .And.;
			SA1->A1_EST == LLB->LLB_UF .And. LLB->LLB_TPOP == cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LLB->LLB_DATADE .And. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
	            //Valor PMPF
				nPMPFD := LLB->LLB_PMPF
	            //Valor MVA
				If SM0->M0_ESTENT == SA1->A1_EST //Venda Interna
					nMVAD := LLB->LLB_MVAI/100   // MVA Interna
				Else
					nMVAD := LLB->LLB_MVAE/100   // MVA Interestadual
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF não cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interestadual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Findfunction("T_cFA009PBASE")
		nBasedes:=T_CFA009PBASE(xFilial("LLA"),SA1->A1_EST,cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
		If nBaseDes<=0
			If nMVAD > 0 
				MsgAlert("Preço Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Else
		dbSelectArea("LLA")
		dbSetOrder(1)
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
		Endif
	Endif
	//Venda Interestaduai
	if SM0->M0_ESTENT <> SA1->A1_EST
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - venda interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LLB")
		dbSetOrder(1) //LLB_FILIAL+LLB_UF+LLB_PROD+LLB_TPOP
		If dbSeek(xFilial("LLB")+SM0->M0_ESTENT+cClastb+cTpop)
			While !Eof() .And. LLB->LLB_FILIAL == xFilial("LLB") .And. LLB->LLB_PROD == cClastb .And.;
				SM0->M0_ESTENT == LLB->LLB_UF .And. LLB->LLB_TPOP == cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LLB->LLB_DATADE .And. SD2->D2_EMISSAO <= LLB->LLB_DATAAT
					nPMPFO := LLB->LLB_PMPF
					nMVAO  := LLB->LLB_MVAI/100  //MVA Interna
					Exit
				Endif
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF não cadastrados! ")
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de Origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Findfunction("T_cFA009PBASE")
		    nBaseOri:=T_CFA009PBASE(xFilial("LLA"),SM0->M0_ESTENT,cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
			If nBaseori<=0
				If nMVAO > 0
					MsgAlert("Preço Base -> UF Origem / Produto não cadastrados! ")
				Endif
			Endif
		Else
			dbSelectArea("LLA")
			dbSetOrder(1)
			If dbSeek(xFilial("LLA")+SM0->M0_ESTENT+cClastb)
				While !Eof() .And. LLA->LLA_FILIAL == xFilial("LLA") .And. LLA->LLA_PROD == cClastb .And.;
					SM0->M0_ESTENT == LLA->LLA_UF
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SD2->D2_EMISSAO >= LLA->LLA_DATADE .And. SD2->D2_EMISSAO <= LLA->LLA_DATAAT
						nBaseori := LLA->LLA_PRBASE //preco base
						Exit
					Endif
					dbSkip()
				EndDo
			ElseIf 	nMVAO > 0
				MsgAlert("Preco Base -> UF Destino / Produto não cadastrados! ")
			Endif
		Endif
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de destino - Venda Interestadual      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LEZ")
	dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
	If dbSeek(xFilial("LEZ")+SA1->A1_EST+cClastb+cTpop)
		While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == cClastb .And.;
			SA1->A1_EST == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .And. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
	            //Valor PMPF
				nPMPFD   := LEZ->LEZ_PMPF
	            //Valor MVA
				If SM0->M0_ESTENT == SA1->A1_EST //Venda Interna
					nMVAD := LEZ->LEZ_MVAI/100   // MVA Interna
				Else
					nMVAD := LEZ->LEZ_MVAE/100   // MVA Interestadual
				Endif
				Exit
			Endif
			dbSkip()
		EndDo
	Else
		MsgAlert("Produto / UF não cadastrados!")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preco de refinaria no UF de Destino - Venda Interestadual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Findfunction("T_cFA009PBASE")
		nBasedes:=T_CFA009PBASE(xFilial("LEY"),SA1->A1_EST,cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
		If nBaseDes<=0
			If nMVAD > 0 
				MsgAlert("Preço Base -> UF Destino / Produto nao cadastrados! ")
			Endif
		Endif
	Else
		dbSelectArea("LEY")
		dbSetOrder(1)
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
		Endif
	Endif
	//Venda Interestaduai
	if SM0->M0_ESTENT <> SA1->A1_EST
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca da MVA e PMPF de origem - venda interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LEZ")
		dbSetOrder(1) //LEZ_FILIAL+LEZ_UF+LEZ_PROD+LEZ_TPOP
		If dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+cClastb+cTpop)
			While !Eof() .And. LEZ->LEZ_FILIAL == xFilial("LEZ") .And. LEZ->LEZ_PROD == cClastb .And.;
				SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == cTpop
				//verificando os registros validos (data) e qual o tipo de operacao valido.
				If SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .And. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
					nPMPFO := LEZ->LEZ_PMPF
					nMVAO  := LEZ->LEZ_MVAI/100  //MVA Interna
					Exit
				Endif
				dbSkip()
			EndDo
		Else
			MsgAlert("Produto / UF não cadastrados! ")
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preco de refinaria no UF de Origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Findfunction("T_cFA009PBASE")
		    nBaseOri:=T_CFA009PBASE(xFilial("LEY"),SM0->M0_ESTENT,cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
			If nBaseori<=0
				If nMVAO > 0
					MsgAlert("Preço Base -> UF Origem / Produto não cadastrados! ")
				Endif
			Endif
		Else
			dbSelectArea("LEY")
			dbSetOrder(1)
			If dbSeek(xFilial("LEY")+SM0->M0_ESTENT+cClastb)
				While !Eof() .And. LEY->LEY_FILIAL == xFilial("LEY") .And. LEY->LEY_PROD == cClastb .And.;
					SM0->M0_ESTENT == LEY->LEY_UF
					//verificando os registros validos (data) e qual o tipo de operacao valido.
					If SD2->D2_EMISSAO >= LEY->LEY_DATADE .And. SD2->D2_EMISSAO <= LEY->LEY_DATAAT
						nBaseori := LEY->LEY_PRBASE //preco base
						Exit
					Endif
					dbSkip()
				EndDo
			ElseIf 	nMVAO > 0
				MsgAlert("Preco Base -> UF Destino / Produto não cadastrados! ")
			Endif
		Endif
	Endif
Endif

/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ operacoes interestaduais                                              ³±±
±±³ calculo do preco que sera utilizado como base para o icms st destino  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
if SM0->M0_ESTENT <> SA1->A1_EST
	if nPMPFO > nMVAO
		nProri   :=  nPMPFO
	else
		nProri   := (nBaseori/((100-nAliqSTO)/100)) * (1+nMVAO)
	enDif
enDif

//********************************************************************************* //
//acumula as quantidades do memso produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //
//********************************************************************************* //
Sb1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
cClas    := SB1->B1_X_CT


if SB1->B1_X_CT  == cClas   //pertence ao mesmo grupo de produtos
	nQuant += SD2->D2_QUANT
	nValor += SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI
	
   		/*
		±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
		±±³ Calculo do preco que sera utilizado como base para o icms st destino  ³±±
		±±³ Sera considerado para o calculo da pauta o MAIOR entre o PMPF ou MVA  ³±± 
		±±³																		  ³±±
		±±³						Memoria de calculo Operação Interna:			  ³±±
		³±±   					MVA:   Pauta = (Preço Base*MVA)   				  ³±±
		±±³						PMPF:  Pauta = PMPF				   	 		      ³±±  
		±±³																		  ³±±
		±±³	 Detalhe da mensagem impressa no DANFE em informações complementares  ³±±
		±±³																		  ³±±
		±±³					    Base ST = Pauta * Quantidade				      ³±±
		±±³					  	ICMS = Base ST * Aliquta Interna				  ³±±
		±±³																		  ³±±
		±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
		*/
		
	 	nBasePMPF := Round(nPMPFD,2)
		nBaseMVA  := Round( nBaseDes * (1+nMVAD), 2)
		
		If nBasePMPF > nBaseMVA
			nPrdes := nPMPFD
		else
			nPrdes := nBaseDes * (1+nMVAD)
		enDif
		
   		reclock("SD2",.F.)
		if SA1->A1_X_CT $ alltrim(GETMV("MV_X_CTCLI")) //cliente consumidor
			SD2->D2_BRICMSD := Round((SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI)* nCompD,2)
			SD2->D2_ICMRETD := Round(((SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI)* nCompD) * (nAliqSTD/100),2)
		else  //cliente revendedor
			SD2->D2_BRICMSD := Round(nPrdes*(SD2->D2_QUANT * nCompD),2)
			SD2->D2_ICMRETD := Round((nPrdes*(SD2->D2_QUANT * nCompD))* (nAliqSTD/100),2)
		endif
		
		If SM0->M0_ESTENT <> SA1->A1_EST
			SD2->D2_BRICMSO := Round(nProri*(SD2->D2_QUANT * nCompO),2)
			SD2->D2_ICMRETO := Round((nProri*(SD2->D2_QUANT * nCompO))* (nAliqSTO/100),2)
		Endif
		msunLock()
	//endif
enDif
 
     
/*
±±³ -- IMPRESSAO DE MENSAGEM NO DANFE
±±³	Memoria de Calculo para demonstrar a mensagem
±±³	MVA:   Pauta = (Preco Base*MVA)*Quantidade*Aliquota Interna
±±³                 Base ST = Pauta * Quantidade
±±³                 ICMS = Base ST * Aliquota interna
±±³ PMPF:  Pauta = PMPF
±±³	               Base ST = PMPF*Quantidade
±±³                ICMS: Base ST * Aliquota Interna
*/

//Mensagem de Origem
if SM0->M0_ESTENT <> SA1->A1_EST  
	nBaseO  := round(nProri*(nQuant * nCompO),2)
	cMens   := cMens + " AEHC BC=R$ " + Alltrim(Transform(nBaseO,"@E 999,999,999.99"))    
else 
    
	if !Empty(nPrdes)
		nBaseD  := round(nPrdes*(nQuant * nCompD),2)
	endif
	
	If !Empty(cMens)
		cMens += " / "
	EndIf                    
	                                              
	cMens  := cMens + "AEHC BC ST =R$ " + Alltrim(Transform(nBaseD,"@E 999,999,999.99"))       
	nIcmD  := round(nBaseD * (nAliqSTD/100),2)
	cMens  := cMens + " ICMS ST =R$ " + Alltrim(Transform(nIcmD,"@E 999,999,999.99"))     
Endif


DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbGoTo(nRecno)

Return(cMens)
