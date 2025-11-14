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

//variaveis genericas
cMens    := _cClastb  := _cTpop   :=  _cClas  := cClassTrib := _cTpCli := "" 
_nQuant   := _nValor   := _nBasedes:=  _nBaseori := 0
_nReducao := _nRedOri  := _nRedDes  := 1
_nComp := _nCompD := 1

//variaveis de Origem
_nProriM := _nProri   := _nBaseO  := _nIcmO  := _nAliqSTO :=  _nMVAO  := _nPMPFO  := 0

//variaveis de Destino
_nPrdesM := _nPrdes   := _nBaseD  := _nIcmD  := _nAliqSTD :=  _nMVAD  := _nPMPFD   := 0 

cOriDest := ""
                                  
cAliasSD2 := Iif (PARAMIXB==NIL,"",PARAMIXB[1])

If Empty(cAliasSD2)
   Return(cMens)
Endif

If !SD2->(MsSeek(xFilial("SD2")+(cAliasSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM)))
	Return(cMens)                                                               
Endif 

nQuantOD  	:= GetNewPar("MV_QUANTOD",1)	// Quantidade de Óleo Diesel 


dbSelectArea("SB1")
dbSetOrder(1)
if dbSeek(xFilial("SB1")+SD2->D2_COD)
	_cClastb := SB1->B1_X_CT //classificacao tributaria do cliente
	_cTpCli	 := SB1->B1_TIPO
else
	MsgAlert(" Produto nao Cadastrado ")
enDif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca tipo de operação no Pedido de Vendas para busca das    ³  
//³ aliquotas de ICMS PP e ST              					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
dbSetOrder(1)
if dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
	_cTpop := SC6->C6_X_TPOP
enDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca o percentual de Redução da Base de ICMS ST para alguns ³
//³ UF´s.Configuração efetuada no TES, no campo F4_BSICMST       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF4->(dbSetOrder(1))
SF4->(msSeek(xFilial("SF4")+SD2->D2_TES))
if SF4->F4_BSICMST > 0
	_nReducao := ((100-SF4->F4_BSICMST)/100)
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de Destino - Venda Interna   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2)
if dbSeek(xFilial("LBX")+_cTpop)
	do While !eof() .and. LBX->LBX_FILIAL = xFilial("LBX") .and. LBX->LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
			_cClastb        $ LBX->LBX_PROD .and. ;
			SA1->A1_EST     $ LBX->LBX_UF .and.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTD       := LBX->LBX_ICMSST  
			If LBX->LBX_REDDES > 0  
			   	_nRedDes 		:= ((100-LBX->LBX_REDDES)/100)       // Só existe redução se Destino for BA
			Else
//Alterado por Pinheiro em 08/10/2014.Solicitado pela PB.
//				_nRedDes 		:= _nReducao 
                _nRedDes        := LBX->LBX_REDDES
			Endif 		
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas ")
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca da MVA e PMPF de destino - Venda Interna  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LEZ")
dbSetOrder(1)
if dbSeek(xFilial("LEZ")+SA1->A1_EST+_cClastb+_cTpop)
	do While !eof() .and. LEZ->LEZ_FILIAL = xFilial("LEZ") .and. LEZ->LEZ_PROD == _cClastb .AND.;
		SA1->A1_EST == LEZ->LEZ_UF .And. LEZ_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
			if LEZ->LEZ_PMPF > 0
				_nPMPFD  := LEZ->LEZ_PMPF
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
	MsgAlert("Produto / UF nao cadastrados ")
enDif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca preço de refinaria no UF de Destino - Venda Interna   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				_nBasedes  := LEY->LEY_PRBASE //preco base
				exit
			endif
			dbSkip()
		enDdo
	elseif _nMVAD > 0 
		MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados ")
	enDif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca das aliquotas de ICMS PP e ST de origem - Venda Interestadual     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("LBX")
dbSetOrder(2)
if dbSeek(xFilial("LBX")+_cTpop)
	do While !eof() .and. LBX_FILIAL = xFilial("LBX") .and. LBX_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		if  SD2->D2_EMISSAO >= LBX->LBX_DATADE .and. SD2->D2_EMISSAO <= LBX->LBX_DATAAT .and.;
			_cClastb        $ LBX->LBX_PROD .and.;
			SM0->M0_ESTENT  $ LBX->LBX_UF .and.;
			SA1->A1_X_CT    $ LBX->LBX_CTCLI
			//Busca as aliquotas de ICMS proprio e substituto
			_nAliqSTO       := LBX->LBX_ICMSST  
			If LBX->LBX_REDORI > 0  
			   	_nRedOri 		:= ((100-LBX->LBX_REDORI)/100)       // Só existe redução se Origem for BA
			Else
				_nRedOri 		:= _nReducao 
			Endif 
			exit
		endif
		dbSkip()
	enDdo
else
	MsgAlert ("Produto / UF / Tipo de Operacao nao possuem Aliquotas Cadastradas ")
endif

if SM0->M0_ESTENT <> SA1->A1_EST	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca da MVA e PMPF de origem - Venda Interestadual      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("LEZ")
	dbSetOrder(1)
	if dbSeek(xFilial("LEZ")+SM0->M0_ESTENT+_cClastb+_cTpop)
		do While !eof() .and. LEZ->LEZ_FILIAL = xFilial("LEZ") .and. LEZ->LEZ_PROD == _cClastb .AND.;
			SM0->M0_ESTENT == LEZ->LEZ_UF .And. LEZ_TPOP == _cTpop
			//verificando os registros validos (data) e qual o tipo de operacao valido.
			if  SD2->D2_EMISSAO >= LEZ->LEZ_DATADE .and. SD2->D2_EMISSAO <= LEZ->LEZ_DATAAT
				if LEZ->LEZ_PMPF > 0
					_nPMPFO  := LEZ->LEZ_PMPF
				EndIf
				if LEZ->LEZ_MVAI > 0
					_nMVAO  := LEZ->LEZ_MVAI/100   // MVA Interna
				endif
				exit
			endif
			dbSkip()
		enDdo
	else
		MsgAlert("Produto / UF nao cadastrados ")
	enDif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ busca preço de refinaria no UF de destino - venda interestadual    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ]
	If Findfunction("T_cFA009PBASE")
	    _nBaseOri:=T_CFA009PBASE(xFilial("LEY"),SM0->M0_ESTENT,_cClastb,SD2->D2_COD,SD2->D2_EMISSAO)
		IF _nBaseori<=0
		   If _nMVAO > 0 
			  MsgAlert("Preço Base -> UF Origem / Produto não cadastrados! ")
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
					_nBaseori  := LEY->LEY_PRBASE //preco base
					exit
				endif
				dbSkip()
			enDdo
		elseif _nMVAO > 0 
			MsgAlert("Preco Base -> UF Destino / Produto nao cadastrados ")
		enDif
	Endif
	
enDif

/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	  Memoria de calculo Operação Interna / Interestadual - PMPF E MVA  	 	 
±±³																		  	    
±±  Pauta = (Preço Base / 100-Alíquota Interna)*Redução*MVA  	   		  	  	
±±³	PMPF: considera o PMPF cadastrado na tabela LEZ							 	
±±³ Redução: parametrização em F4_BSICMST Ou LBX->LBX_REDORI / LBX->LBX_REDDES
±±³																		      		
±±³	Detalhe da mensagem impressa no DANFE em informações complementares  	 	
±±³																		  	 	
±±³ Base ST = Pauta * Quantidade				           	 				  	
±±³	ICMS = Base ST * Aliquota Origem 				      					  	
±±³  // QUANDO A ORIGEM FOR BA IRÁ EXISTIR REDUCAO						      	
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
                                                             
if _nPMPFD > 0
	If _cTpCli == "MP" 
		_nPrdes :=  (_nPMPFD / nQuantOD)
	Else
		_nPrdes :=  _nPMPFD
	Endif
	//Aplica redução PMPF conforme Artigo 268 do RICMS-BA, inciso XXIII
	If SM0->M0_ESTENT <> SA1->A1_EST 
		IF _nRedDes > 0
			_nPrdes := _nPrdes * _nRedDes
		Endif
	ElseIf _nRedOri > 0
		_nPrdes := _nPrdes * _nRedOri  
	Endif
EndIf
If _nMVAD >0
	if SM0->M0_ESTENT <> SA1->A1_EST
		_nPrdesM := (_nBasedes/((100-_nAliqSTD)/100)) * _nRedDes * (1+_nMVAD)  
	else
		_nPrdesM := (_nBasedes/((100-_nAliqSTD)/100)) * _nRedOri * (1+_nMVAD)  
	endif	
EndIf

//Faz a conta com PMPF e MVA e fica com o preço maior
If _nPrdesM > _nPrdes
	_nPrdes := _nPrdesM
EndIf

if SM0->M0_ESTENT <> SA1->A1_EST
	if _nPMPFO > 0    
		IF _cTpCli == "ME"   // Alterado - Airton Solicitação do Fiscal - Planilha Icms Dados Adcionais (Diesel B)
			_nProri := (_nPMPFO  / nQuantOD)
		Else
			_nProri := _nPMPFO
		Endif
		//Aplica redução PMPF conforme Artigo 268 do RICMS-BA, inciso XXIII
		If _nRedOri > 0
			_nProri := _nProri * _nRedOri 
		EndIf
	EndIf
	If _nMVAO > 0
		_nProriM := ((_nBaseori/((100-_nAliqSTO)/100)) * _nRedOri * (1+_nMVAO)) 
	EndIf
	
	//Faz a conta com PMPF e MVA e fica com o preço maior
	If _nProriM > _nProri
		_nProri := _nProriM
		_nPMPFO := 0
	EndIf

EnDif  


//********************************************************************************* //
//acumula as quantidades do memso produto, caso a nota possua mais de um item com o //
//mesmo codigo de produto (casos de condição de pagto diferenciadas). Os calculos   //
//dos impostos deve, ser efetuados com Base na qunatidade total do mesmo produto    //

//********************************************************************************* //
Sb1->(dbSeek(xFilial("SB1")+SD2->D2_COD))
_cClas    := SB1->B1_X_CT

if SB1->B1_X_CT == _cClas //verifica se pertence ao mesmo grupo de produtos 
	_nQuant += SD2->D2_QUANT
	_nValor += SD2->D2_TOTAL+SD2->D2_ICMSRET+SD2->D2_VALIPI
		Reclock("SD2",.F.)
		If SA1->A1_X_CT $ alltrim(GetMV("MV_X_CTCLI")) //cliente consumidor 
			SD2->D2_BRICMSD := Round((Round(_nPrdes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp,2)
			SD2->D2_ICMRETD := Round(((Round(_nPrdes*(SD2->D2_QUANT),2)+SD2->D2_ICMSRET+SD2->D2_VALIPI)* _nComp) * (_nAliqSTD/100),2)
		else  //cliente revendedor
			SD2->D2_BRICMSD := Round(_nPrdes*(SD2->D2_QUANT * _nComp),2)
			SD2->D2_ICMRETD := Round((_nPrdes*(SD2->D2_QUANT * _nComp))* (_nAliqSTD/100),2)
		endif
		if SM0->M0_ESTENT <> SA1->A1_EST
			SD2->D2_BRICMSO := Round(_nProri*(SD2->D2_QUANT * _nComp),2)
			SD2->D2_ICMRETO := Round((_nProri*(SD2->D2_QUANT * _nComp))* (_nAliqSTO/100),2)
		endif
		MsUnLock()	
enDif
                     
/*
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          -- IMPRESSAO DE MENSAGEM NO DANFE				 ±±
±±³       Memoria de Calculo para demonstrar a mensagem  	 ±±
±±³       													 ±±
±±³ Pauta = (Preço Base / 100-Alíquota Interna)*Redução*MVA	 ±±
±±³ Base ST = Pauta * Quantidade							 ±±
±±³ ICMS = Base ST * Aliquota Origem   						 ±±
±±³       												  	 ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
*/

//Mensagem de Origem
If SM0->M0_ESTENT <> SA1->A1_EST     
	IF _cTpCli == "ME"  .Or. _nPMPFO > 0
	   _nBaseO  := round(_nProri*(_nQuant * nQuantOD),2)	//_nBaseO  := round(_nProri*(_nQuant),2)	
	Else
		_nBaseO  := round(_nProri*(_nQuant),2)    // Alterado - Airton
	Endif	
	cMens  := cMens + " DIESEL-BC ST ORIG =R$ " +	Alltrim(Transform(_nBaseO,"@E 999,999,999.99"))
	_nIcmO   := round(_nBaseO * (_nAliqSTO/100),2)
	cMens  := cMens + " ICMS ST ORIG =R$ " + Alltrim(Transform(_nIcmO,"@E 999,999,999.99"))  
EndIf
       
//Alterado por Pinheiro em 22/09/2014 a PEdido do Nadilson e Francisco
//if !(SM0->M0_ESTENT == SA1->A1_EST  .And. SA1->A1_TIPO=="F")
	//Mensagem de Destino / Origem
	
	//Mensagem de Destino
//Alterado por Pinheiro em 30/09/2014. Solicitado pela Petrobahia, modificar o calculo na condição ElseIf
	if !Empty(_nPrdes)
		If _cTpCli == "MP"  .Or. _nPMPFD > 0 
		  If _nRedDes > 0
		    _nBaseD := (_nPrdes * SD2->D2_QUANT )
		  Else  
			_nBaseD  := round(_nPrdes*(_nQuant),2)
		  EndIf	
		Else                                
			_nBaseD  := round(_nPrdes*(_nQuant * nQuantOD),2)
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
	
	cMens  := cMens + " DIESEL-BC ST " +cOriDest+" =R$ " + Alltrim(Transform(_nBaseD,"@E 999,999,999.99"))
	_nIcmD   := round(_nBaseD * (_nAliqSTD/100),2)
	cMens  := cMens + " ICMS ST " +cOriDest+" =R$ " +   Alltrim(Transform(_nIcmD,"@E 999,999,999.99")) 
//EndIf
	
DbSelectArea(_cAlias)
DbSetOrder(_nIndex)
DbGoTo(_nRecno)

Return(cMens)
