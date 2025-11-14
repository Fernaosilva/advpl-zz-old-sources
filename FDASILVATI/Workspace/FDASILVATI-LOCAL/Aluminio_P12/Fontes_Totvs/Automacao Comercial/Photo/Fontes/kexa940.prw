#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA940.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA940   ºAutor  ³Ronaldo 			     º Data ³  24/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza dados da Fidelidade.										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXA940(_lShowTela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _cCtrlFid  		:= Upper(Alltrim(GetNewPar("MV_FIDLJMT","L")))		//Controle da Fidelidade pela Loja ou Matriz
Local _cTipoFid  		:= Upper(Alltrim(GetNewPar("MV_TIPOFID","I")))		//Tipo da Fidelidade
Local _nX,_nY
Local cCliPadrao 		:= AllTrim(GetMv("MV_ORCLIPD"))		//Cliente padrao
Local aArea          := GetArea()
Private _aColsClone 
Private _aCloneItens
Private _nTotPtos    := 0		//variavel que contem os pontos atuais + os pontos da venda do cliente
Private aPremFid		:= {}	//variavel que contem o premio da fidelidade				
/*  Estrutura da matriz da Fidelidade
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³[1][pos1] -> utilizou premiacao (S/N) 	 										³
³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
³[1][pos4] -> quantidade do brinde 													³
³[1][pos5] -> pontos desta premiacao 												³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//Zera a variavel publica dos pontos da Fidelidade
_nSomaPto := 0
//Zera a variavel publica dos pontos utilizados na Fidelidade
_nPtoUtil := 0
//Zera variavel do codigo da Fidelidade utilizada na venda
_cCodFid    := Space(6)

//Se for o cliente padrao ou o cliente nao participe da Fidelidade sai da rotina
If SA1->A1_COD == SUBSTR(cCliPadrao,1,6) .Or. !(SA1->A1_PARTIFI == "1")
	Return(aPremFid)
EndIf

//Se os pontos estiverem vencidos os mesmo serao zerados
If SA1->A1_DTVALFI < dDataBase
	RecLock("SA1",.F.)
	SA1->A1_PTATUFI := 0
	SA1->A1_DTVALFI := dDataBase
	MsUnlock()
EndIf

If Upper(Alltrim(FunName())) == "LOJA220"		//Venda Rapida
	If _cTipoFid == "I"				//Se for Fidelidade por Item
		_aCloneItens := aClone(aItensVenda)
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Estrutura aItensVenda	³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³	nPosItem 	--> 1 	³
			³	nPosQuant	--> 2 	³
			³	nPosProd 	--> 3 	³
			³	nPosVlrTot	--> 4 	³
			³	nPosDescr	--> 5 	³
			³	nPosDesc 	--> 6 	³
			³	nPosPerDes	--> 7 	³
			³	nPosVlrUni	--> 8 	³
			³	nPosLocal	--> 9 	³
			³	nPosTes		--> 10	³
			³	nPosUM		--> 11	³
			³	nPosTipo 	--> 12	³
			³	nPosIcms 	--> 13	³
			³	nPosIpi		--> 14	³
			³	nPosIss		--> 15	³
			³	nPosCF		--> 16	³
			³	nPosTabela	--> 17	³
			³	nPosBsIcms	--> 18	³
			³	nPosPrcTab	--> 19	³
			³	nPosBsIpi	--> 20	³
			³	nPosBsIss	--> 21	³
			³	Situcao Tributo-> 22 ³
			³	nPosVend 	----> 23 ³
			³	cLoteCtl 	----> 24 ³
			³	cNlote   	----> 25 ³
			³	cLocaliz 	----> 26 ³
			³	cNserie  	----> 27 ³
			³	cBConta 	----> 28    ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/		
		_nSomaPto	:= PtoItens(_aCloneItens,3,2,4)
	Else				//Se for Fidelidade por Total
		_nSomaPto	:= PtoTotal(nValorBase)
	Endif
ElseIf Upper(Alltrim(FunName())) == "LOJA010" .Or. Upper(Alltrim(FunName())) == "LOJA140" .Or. ;
		 Upper(Alltrim(FunName())) $ "LOJA020|LOJA021"		//Venda Balcao, Exclusao NF/Orc., Troca
	If _cTipoFid == "I"				//Se for Fidelidade por Item	
		_aColsClone 	:= aClone(aCols)		
		_nSomaPto	:= PtoItens(_aColsClone,1,3,5)		
	Else				//Se for Fidelidade por Total
		_nSomaPto	:= PtoTotal(nVlrLiq)		
	Endif	
ElseIf Upper(Alltrim(FunName())) == "MATA460A" .Or.  Upper(Alltrim(FunName())) == "MATA520"		//Faturamento
	If _cTipoFid == "I"				//Se for Fidelidade por Item	
		_aColsClone 	:= aClone(_aProdSD2)		
		_nSomaPto	:= PtoItens(_aColsClone,1,2,3)		
	Else				//Se for Fidelidade por Total
		_nSomaPto	:= PtoTotal(_nVlrSD2)		
	Endif		
EndIf

//Soma pontos da venda + saldo do cliente
_nTotPtos := _nSomaPto + SA1->A1_PTATUFI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o controle for da Loja pode exibir a tela de escolha da		 ³
//³premiacao, caso contrario, nao e possivel escolher a premiacao, ³
//³que sera controla pela Matriz com a carta de credito				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _cCtrlFid == "L"	
	//Verifica se atingiu contagem dos pontos para receber premio da Fidelidade
	If _lShowTela .And. !(Upper(Alltrim(FunName())) $ "LOJA020|LOJA021")		//Nao verifica os premios se for Troca
		aPremFid := VerFide()
	EndIf	
EndIf

RestArea(aArea)

Return(aPremFid)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PtoItens  ºAutor  ³Ronaldo 			     º Data ³  24/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica pontos por Itens.											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aMtz	- matriz com dados da venda rapida ou balcao			  º±±
±±º          ³ nPos1 - posicao do produto na matriz aMtz						  º±±
±±º          ³ nPos2 - posicao da qtde do produto na matriz aMtz			  º±±
±±º          ³ nPos3 - posicao do valor do item na matriz aMtz				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorna   ³ nRet  - Soma dos pontos da Fidelidade.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function PtoItens(aMtz,nPos1,nPos2,nPos3)

Local nRet := 0
Local _nY
Local aAreaSB1   		:= SB1->(GetArea())

For _nY := 1 to Len(aMtz)
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+aMtz[_nY][nPos1])
	If SB1->B1_PONTOFI > 0				//Se for Fidelidade por Ponto
		nRet := nRet + (aMtz[_nY][nPos2] * SB1->B1_PONTOFI)
	ElseIf SB1->B1_PERCEFI > 0			//Se for Fidelidade por Percentual
		nRet := nRet + (aMtz[_nY][nPos3] * SB1->B1_PERCEFI/100)
	EndIf
Next _nY

RestArea(aAreaSB1)

Return(nRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PtoTotal  ºAutor  ³Ronaldo 			     º Data ³  24/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica pontos por Total da venda.  							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nVal  - total da venda rapida ou balcao			 			  º±±
±±º			 ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorna   ³ nRet  - Soma dos pontos da Fidelidade.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function PtoTotal(nVal)

Local nRet := 0

DbSelectArea("PE2")
DbSetOrder(1)
If DbSeek(xFilial("PE2")) .And. nVal >= PE2->PE2_VALOR
	//Se tiver registro no PE2 e o valor da venda for maior que PE2_VALOR sera
	//somado os pontos da Fidelidade
	nRet := Round((nVal/PE2->PE2_VALOR),2) * PE2->PE2_PONTOS
EndIf

Return(nRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerFide   ºAutor  ³Ronaldo 			     º Data ³  24/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o cliente ja atingiu a qtde de pontos para 	  º±±
±±º			 ³receber os bindes ou descontos da Fidelidade.					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function VerFide()

Local   aAreaSB1    := SB1->(GetArea())
Local   aRetFide    := {}
Local nMoeda  := IIf(Type("nMoedaCor")#"U",nMoedaCor,1)
Local nDecs   := MsDecimais(nMoeda)

Private aCampos     := {}
Private aArqTmp     := {}
Private cNomeArq
Private aTam        := {}
Private oFiddlg
Private nOpc 		  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Extrutura do Arquivo Temporairo           ³
//³com base no PE1.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PE1")
aTam:=TamSX3("PA1_OK")
AADD(aArqTmp,{"TRB_OK"		,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_CODIGO")
AADD(aArqTmp,{"TRB_CODIGO","C",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_PONTOS")
AADD(aArqTmp,{"TRB_PONTOS","N",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_DESCR")
AADD(aArqTmp,{"TRB_DESCR"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_DESCP")
AADD(aArqTmp,{"TRB_DESCP"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_DESCV")
AADD(aArqTmp,{"TRB_DESCV"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_BRINDE")
AADD(aArqTmp,{"TRB_BRINDE"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_DESCBR")
AADD(aArqTmp,{"TRB_DESCBR"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PE1_QTBRIN")
AADD(aArqTmp,{"TRB_QTBRIN"	,"N",aTam[1],aTam[2]})

// Cria Arquivo Temporario com  os Campos
cNomeArq := CriaTrab(aArqTmp)
dbUseArea( .T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

dbSelectArea("PE1")
DbSetorder(1)
DbSeek(xFilial("PE1"))
While  !EOF() .And. PE1->PE1_FILIAL == xFilial("PE1")
	If _nTotPtos >= PE1->PE1_PONTOS
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo em um arquivo temporario todos as promocoes ³
		//³que Contemplam o produto.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+PE1->PE1_BRINDE)
		
		dbselectarea("TRB")
		RecLock("TRB",.T.)
		TRB->TRB_OK     	:=  SPACE(1)
		TRB->TRB_CODIGO	:=  PE1->PE1_CODIGO   // Codigo
		TRB->TRB_PONTOS	:=  PE1->PE1_PONTOS   // Pontos
		TRB->TRB_DESCR 	:=  PE1->PE1_DESCR	  // Descricao
		TRB->TRB_DESCP 	:=  PE1->PE1_DESCP	  // Desconto em %
		TRB->TRB_DESCV 	:=  PE1->PE1_DESCV	  // Desconto em Valor
		TRB->TRB_BRINDE	:=  PE1->PE1_BRINDE	  // Prod. Brinde
		TRB->TRB_DESCBR 	:=  SB1->B1_DESC		  // Descricao do Brinde
		TRB->TRB_QTBRIN 	:=  PE1->PE1_QTBRIN	  // Quantidade do Brinde
		MsUnlock()
	EndIf
	
	DbSelectArea("PE1")
	DbSkip()
End

//Montagem da Tela de escolha do premio da Fidelidade
DbSelectArea("TRB")
dbGoTop()

If  TRB->(Reccount()) >= 1
	
	// Matriz utilizada para Visualizar na Tela o Browse
	
	AADD(aCampos,{"TRB_OK"    		, STR0001})		//"Ok"    
	AADD(aCampos,{"TRB_CODIGO" 	, STR0012})		//"Codigo"	
	AADD(aCampos,{"TRB_PONTOS" 	, STR0002})		//"Pontos"
	AADD(aCampos,{"TRB_DESCR"		, STR0003})		//"Descricao"
	AADD(aCampos,{"TRB_DESCP"		, STR0004})		//"Desconto em %"
	AADD(aCampos,{"TRB_DESCV"		, STR0005})		//"Desconto em Valor"
	AADD(aCampos,{"TRB_BRINDE"		, STR0006})		//"Prod. Brinde"
	AADD(aCampos,{"TRB_DESCBR"		, STR0007})		//"Descr. do Brinde"
	AADD(aCampos,{"TRB_QTBRIN"		, STR0008})		//"Qtde do Brinde"
	
	lJaneCont:=.F.
	@ 229,121 To 412,672 Dialog oFiddlg Title OemToAnsi(STR0009)+ STR(_nTotPtos,14,2)+OemToAnsi(STR0010)
															//"O cliente possui : "  ###   " escolha a Fidelidade que sera aplicada nesta venda :"
	@ 1,3 To 71,267
	
	@ 6,8 TO 66,262 BROWSE "TRB" FIELDS aCampos MARK "TRB_OK" Object oBrwEnv
	@ 74,201 BmpButton Type 1 Action If(Finaliza(),(lJaneCont:=.T.,Close(oFiddlg)),Dlgrefresh(oFiddlg))
	@ 74,231 BmpButton Type 2 Action (nOpc:= 2,lJaneCont:=.T.,Close(oFiddlg))
	
	
	dbSelectArea("TRB")
	dbGoTop()
	
	While !TRB->(EOF())
		RecLock("TRB",.f.)
		TRB->TRB_OK  := ThisMark()
		MsUnlock()
		TRB->(dbSkip())
	EndDo
	
	dbGoTop()
	Dlgrefresh(oFiddlg)
	
	Activate Dialog oFiddlg CENTERED VALID lJaneCont

	//Se cancelou a aplicacao do premio da Fidelidade fecha o arquivo temporario e sai da rotina	
	If nOpc == 2
		TRB->(DBCLOSEAREA())
		Ferase(cNomeArq+".DBF")
		Return(aRetFide)
	EndIf
	
	// Pontera o arquivo trb
	DbselectArea("TRB")
	Dbgotop()
	while !eof()
		IF TRB->TRB_OK == SPACE(2)
			Exit
		Endif
		TRB->(DBSKIP())
	Enddo
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O trb ja esta posicionado no item escolhido.	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case !Empty(TRB->TRB_DESCP)
		Aadd(aRetFide,{"S","P",TRB->TRB_DESCP,0,TRB->TRB_PONTOS,0})	
		_lApliFid := .T.		//Aplicou a Fidelidade		
		_nPtoUtil := TRB->TRB_PONTOS		//Pontos Utilizados
		_cCodFid  := TRB->TRB_CODIGO		//Codigo da Fidelidade Utilizada
	Case !Empty(TRB->TRB_DESCV)
		Aadd(aRetFide,{"S","V",TRB->TRB_DESCV,0,TRB->TRB_PONTOS,0})	
		_lApliFid := .T.		//Aplicou a Fidelidade		
		_nPtoUtil := TRB->TRB_PONTOS		//Pontos Utilizados
		_cCodFid  := TRB->TRB_CODIGO		//Codigo da Fidelidade Utilizada		
	Case !Empty(TRB->TRB_BRINDE)
        If nDecs == 0  //Nao usa casas decimais	
			Aadd(aRetFide,{"S","B",TRB->TRB_BRINDE,TRB->TRB_QTBRIN,TRB->TRB_PONTOS,IIF(cPaisLoc $ ("SAL|GUA") .And. FunName()$"LOJA220|KEXA160|KEXA161",0,1)})
		Else
			Aadd(aRetFide,{"S","B",TRB->TRB_BRINDE,TRB->TRB_QTBRIN,TRB->TRB_PONTOS,IIF(cPaisLoc $ ("SAL|GUA") .And. FunName()$"LOJA220|KEXA160|KEXA161",0,0.01)})		
		EndIf	
		_lApliFid := .T.		//Aplicou a Fidelidade
		_nPtoUtil := TRB->TRB_PONTOS		//Pontos Utilizados
		_cCodFid  := TRB->TRB_CODIGO		//Codigo da Fidelidade Utilizada		
EndCase

TRB->(DBCLOSEAREA())
Ferase(cNomeArq+".DBF")

Return(aRetFide)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Finaliza  º Autor ³ Ronaldo            º Data ³  24/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se foi escolhido corretamente o premio da Fideli- º±±
±±º			 ³ dade.																		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Finaliza()

Local nTotEnc:= 0 
Local lRet   := .t.

DbselectArea("TRB")   
DbGotop()
while !TRB->(eof())
      IF TRB->TRB_OK == SPACE(2) 
         nTotEnc:=nTotEnc+1		//Verifica quantos itens foram escolhidos
      Endif
      TRB->(DBSKIP())
Enddo

Do Case 
   Case nTotEnc = 1		//So pode escolher um item 
        lRet := .T.
   Case nTotEnc > 1 		//nao permite escolher mais de um item
        MsgInfo(STR0011)		//"Favor apontar apenas um premio para o Cliente"
        lRet := .F.
Endcase        

Return(lRet)