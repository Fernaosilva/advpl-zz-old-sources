/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RFISA003 º Autor ³ Irina Sanches Piresº Data ³  13/08/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Utilizado para calcular a Base e o Valor do ICMS ST da Gaso-±±
±±³          ³ lina   a ser destacado na mensagem de Nota Fiscal          ³±±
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
±±³          ³ Controle do percentual do Alcool Anidro nos Calculos        ±±
±±³          ³ 1) qdo o calculo utilizar PMPF nao precisa multiplicar pelo ±±
±±³          ³ percentual do Alcool Anidro porque o PMPF já é digitado ape-±±
±±³          ³ mas com o Valor da Gasolina A                               ±±
±±³          ³ 2) qdo o calculo utilizar MVA precisa multiplicar pelo per- ±±
±±³          ³ centual do Alcool Anidro pq. o MVA comtem  o valor do A.Anidro
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

User Function RFISA003()

SetPrvt("_cAlias,_nIndex,_nRecno,cMens")

_cAlias := Alias()
_nIndex := IndexOrd()
_nRecno := Recno()    

//Variaveis Genericas
cMens    := _cClastb  := _cTpop    := _cClas   :=  _cTpCli := ""                                                        

_nBaseDes := _nBaseOri :=  _nValor   := _nQuant := 0
_nComp := _nCompD := 1

//Variaveis de Origem
_nProriM := _nProri   := _nBaseO  := _nIcmO  := _nAliqSTO :=  _nMVAO  := _nPMPFO := 0

//Variaveis de Destino
_nPrdesM := _nPrdes   := _nBaseD  := _nIcmD  := _nAliqSTD :=  _nMVAD  := _nPMPFD := 0    

cOriDest := ""        
                                                                          
cAliasSD2 := Iif (PARAMIXB==NIL,"",PARAMIXB[1])

If Empty(cAliasSD2)
   Return(cMens)
Endif
            
If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)                                                               
Endif 

nQuantGas   := GetNewPar("MV_QUANTGA",1) 			 // Proporção a gasolina


dbSelectArea("SB1")
dbSetOrder(1)
if dbSeek(xFilial("SB1")+SD2->D2_COD)
	_cClastb := SB1->B1_X_CT //classificacao tributaria do cliente 
	_cTpCli	 := SB1->B1_TIPO
else
	MsgAlert(" Produto não Cadastrado! ")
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
dbSetOrder(2)
if dbSeek(xFilial("LBX")+_cTpop)
	do While !eof() .and. LBX->LBX_FILIAL = xFilial("LBX") .and. LBX->LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
			_cClastb        $ LBX->LBX_PROD .and.;
			SA1->A1_EST     $ LBX->LBX_UF .and.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTD       := LBX->LBX_ICMSST
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert ("Produto / UF / Tipo de Operação não possuem Alíquotas Cadastradas! ")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca da MVA e PMPF de destino - Venda Interestadual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LEZ")
dbSetOrder(1)
if dbSeek(xFilial("LEZ")+SA1->A1_EST+_cClastb+_cTpop)
	do While !eof() .and. LEZ->LEZ_FILIAL = xFilial("LEZ") .and. LEZ->LEZ_PROD == _cClastb .AND.;
		SA1->A1_EST == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
			if LEZ->LEZ_PMPF > 0
				_nPMPFD   := LEZ->LEZ_PMPF
			EndIf
			if SM0->M0_ESTENT == SA1->A1_EST  //Venda Interna
				_nMVAD  := LEZ->LEZ_MVAI/100   // MVA Interna
			else
				_nMVAD  := LEZ->LEZ_MVAE/100   // MVA Interestadual
			endif
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert("Produto / UF não cadastrados! ")
enDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca preço de refinaria no UF de Destino - Venda Interestadual     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Findfunction("T_cFA009PBASE")
	_nBasedes:=T_CFA009PBASE(xFilial("LEY"),SA1->A1_EST,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
	IF _nBaseDes<=0
	   If _nMVAD > 0 
	      MsgAlert("Preço Base -> UF Destino / Produto não cadastrados! ")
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
					_nBaseDes  := LEY->LEY_PRBASE //preco base
				exit
			endif
			dbSkip()
		enDdo
	elseif _nMVAD > 0 
		MsgAlert("Preço Base -> UF Destino / Produto não cadastrados! ")
	enDif
Endif	

//Venda Interestaduai	
if SM0->M0_ESTENT <> SA1->A1_EST
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca das aliquotas de ICMS PP e ST de origem - venda interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LBX")
	dbSetOrder(2)
	if dbSeek(xFilial("LBX")+_cTpop)
		do While !eof() .and. LBX_FILIAL = xFilial("LBX") .and. LBX->LBX_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
				_cClastb        $ LBX->LBX_PROD .and.;
				SM0->M0_ESTENT  $ LBX->LBX_UF .and.;
				SA1->A1_X_CT    $ LBX->LBX_CTCLI
				//Busca as aliquotas de ICMS proprio e substituto
				_nAliqSTO       := LBX->LBX_ICMSST
				exit
			endif
			dbSkip()
		enDdo
	else
		MsgAlert ("Produto / UF / Tipo de Operação não possuem Alíquotas Cadastradas! ")
	endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de origem - venda interestadual     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LEZ")
	dbSetOrder(1)
	if dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+_cClastb+_cTpop)
		do While !eof() .and. LEZ->LEZ_FILIAL = xFilial("LEZ") .and. LEZ->LEZ_PROD == _cClastb .AND.;
			SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
				if LEZ->LEZ_PMPF > 0
					_nPMPFO  := LEZ->LEZ_PMPF
				EndIf
				If LEZ->LEZ_MVAI > 0
					_nMVAO  := LEZ->LEZ_MVAI/100  //MVA Interna
				enDif
				exit
			endif
			dbSkip()
		enDdo
	else
		MsgAlert("Produto / UF não cadastrados! ")
	enDif

	If Findfunction("T_cFA009PBASE")
	    _nBaseOri:=T_CFA009PBASE(xFilial("LEY"),SM0->M0_ESTENT,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
		IF _nBaseori<=0
		   If _nMVAO > 0 
			  MsgAlert("Preço Base -> UF Origem / Produto não cadastrados! ")
		   Endif
		EnDif
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ busca preço de refinaria no UF de Origem - Venda Interestadual     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		elseif 	_nMVAO > 0 
			MsgAlert("Preço Base -> UF Destino / Produto não cadastrados! ")
		enDif
	enDif
enDif


/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	  Memoria de calculo Operação Interna / Interestadual - PMPF E MVA  	  	 ³±± 
±±³																	  			 ³±±
±±  MVA: Pauta = (Preço Base / 100-Alíquota Interna)*MVA		   		  	  	 ³±±
±±³	PMPF: considera o PMPF cadastrado na tabela LEZ							 	 ³±±
±±³																	 			 ³±±
±±³	Detalhe da mensagem impressa no DANFE em informações complementares  	  	 ³±±
±±³																				 ³±±
±±	BC ST = pauta * Quantidade										 	  		  ±±
±±	ICMS  = BC ST * Alíquota Interna									   		  ±±
±±³																				 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
   

if _nPMPFD > 0
	If _cTpCli == "MP"
		_nPrdes :=  (_nPMPFD / nQuantGas)
	else
		_nPrdes :=  _nPMPFD	
	Endif
EndIf

If _nMVAD > 0
	_nPrdesM := (_nBasedes/((100-_nAliqSTD)/100)) * (1+_nMVAD)
enDif

If _nPrdesM > _nPrdes
	_nPrdes := _nPrdesM
EndIf

if SM0->M0_ESTENT <> SA1->A1_EST
	if _nPMPFO > 0   
	//	If _cTpCli == "MP"
	    If _cTpCli == "ME" // Airton - 01 ICMS Dados Adicionais (GAS C) BA (2) - A pedido do Fiscal Org. Silveira
			_nProri := (_nPMPFO  / nQuantGas)
		else 
			_nProri := _nPMPFO
		Endif
	EndIf

	If _nMVAO > 0
		_nProriM   := ((_nBaseori/((100-_nAliqSTO)/100)) * (1+_nMVAO))
	enDif
	If _nProriM > _nProri
		_nProri := _nProriM
		_nPMPFO := 0
	EndIf
	
enDif


             
//********************************************************************************* //
//acumula as quantidades do memso produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //

//********************************************************************************* //

Sb1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
_cClas    := SB1->B1_X_CT


if SB1->B1_X_CT  == _cClas   //pertence ao mesmo grupo de produtos
	_nQuant += SD2->D2_QUANT
	_nValor += SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI
	
   //if SD2->D2_BRICMSD == 0 .and. SD2->D2_ICMRETD == 0
		reclock("SD2",.F.)
		if SA1->A1_X_CT $ alltrim(GETMV("MV_X_CTCLI")) //cliente consumidor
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
		msunLock()
	//endif
enDif
     

/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±³        					  -- IMPRESSAO DE MENSAGEM NO DANFE		 				   		     
±±³						 Memoria de Calculo para demonstrar a mensagem                     	    
±±	Preço ou Pauta = (Preço Base / 100-Alíquota Interna)*MVA*Quantidade*Alíquota Interna		    
±±	BC ST = pauta * Quantidade										 					 	  	    
±±	ICMS  = BC ST * Alíquota Interna									 					 	  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

//Mensagem de Origem
if SM0->M0_ESTENT <> SA1->A1_EST  
	// If _cTpCli == "MP" .Or. _nPMPFO > 0
	If _cTpCli == "ME" .Or. _nPMPFO > 0 // Airton - 01 ICMS Dados Adicionais (GAS C) BA (2) - A pedido pelo Fiscal Org. Silveira
		//_nBaseO  := round(_nProri*(_nQuant),2)
		_nBaseO  := round(_nProri*(_nQuant * nQuantGas),2)  	
 	Else 
		//_nBaseO  := round(_nProri*(_nQuant * nQuantGas),2)
		_nBaseO  := round(_nProri*(_nQuant),2) // Airton - 01 ICMS Dados Adicionais (GAS C) BA (2) - A pedido pelo Fiscal Org. Silveira
	Endif
	cMens   := cMens + " GAS-BC ST ORIG =R$ " +  Alltrim(Transform(_nBaseO,"@E 999,999,999.99")) 
	_nIcmO   := round(_nBaseO* (_nAliqSTO/100),2) 
	cMens   := cMens + " ICMS ST ORIG =R$ " + Alltrim(Transform(_nIcmO,"@E 999,999,999.99"))
enDif                  

//Alterado por Pinheiro em 22/09/2014 a PEdido do Nadilson e Francisco
//if !(SM0->M0_ESTENT == SA1->A1_EST  .And. SA1->A1_TIPO=="F")                           
                          
	//Mensagem de Destino
	if !Empty(_nPrdes)
		If _cTpCli == "MP"  .Or. _nPMPFD > 0
			_nBaseD  := round(_nPrdes*(_nQuant),2)
		Else
			_nBaseD  := round(_nPrdes*(_nQuant * nQuantGas),2)     					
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
	
	cMens  := cMens + " GAS-BC ST " +cOriDest+" =R$ " + Alltrim(Transform(_nBaseD,"@E 999,999,999.99")) 
	_nIcmD  := round(_nBaseD * (_nAliqSTD/100),2)                                                                                    
	cMens  := cMens + " ICMS ST " +cOriDest+" =R$ "+ Alltrim(Transform(_nIcmD,"@E 999,999,999.99"))
//EndIf

DbSelectArea(_cAlias)
DbSetOrder(_nIndex)
DbGoTo(_nRecno)

Return(cMens)
