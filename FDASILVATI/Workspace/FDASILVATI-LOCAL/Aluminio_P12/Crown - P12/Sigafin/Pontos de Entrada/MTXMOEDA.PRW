#include 'protheus.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MTXMOEDA ³ Autor ³ Felipe Geraldo          ³ Data ³ 03/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PE que recalcula a conversao de moedas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PROJETO A010/14 - Atualizacao da PTAX na tabela de preco de    ³±±
±±³          ³ exportacao - Chamado 306119 - Recalcula o preco em reais no    ³±±
±±³          ³ pedido de vendas usando a ptax da tabela e nao do dia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista   ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³01/12/14³309835 ³ PEGA TAXA DO DOLAR DO DIA ANTERIOR PARA     ³±±
±±³            ³        ³       ³ ENTRADA DE NOTA, TAMBEM CONVERTE PARA REAL  ³±±
±±³            ³        ³       ³ COM DOLAR DO DIA ANTERIOR O LANC FINANCEIRO ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³11/03/15³ 317072³ RETIRADA A FUNCIONAIDADE DO CHAMADO 309835  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³01/09/15³ 330123³ Atualização da PTAX D-1 ao faturar via Pedido±±
±±³            ³        ³       ³ de venda.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MTXMOEDA()

//VARIAVEIS LOCAIS
Local _aAreaAtu := GetArea()
Local _aAreaSA1 := {}
Local _aAreaSB1 := {}
Local _aAreaSZR := {}
Local _aAreaPBS := {}
Local _aAreaSC5 := {}
Local _aAreaSC6 := {}
Local _nVlrOri  := ParamIxb[1] //Valor de origem
Local _nMoeOri  := ParamIxb[2] //Moeda de origem
Local _nMoeDes  := ParamIxb[3] //Moeda de destino
Local _dDataRef := ParamIxb[4] //Data de referencia
Local _nCasasD  := ParamIxb[5] //Nro de casas decimais
Local _nTaxaOri := ParamIxb[6] //Taxa de origem
Local _nTaxaDes := ParamIxb[7] //Taxa de destino
Local _nValRetP := ParamIxb[8] //Valor retornado pelo padrao
Local _nRetPrcD := _nValRetP
Local _nPtxTab  := 0
Local _nPerPtx  := 0
Local _nUltPtx  := 0
Local _nPrcUGrp := 0
Local _nPrcRGrp := 0
Local _cTes     := ""
Local _cTabPrc  := ""
Local _cCliente := ""
Local _cLojaCli := ""
Local _cCodProd := ""

If ALLTRIM(FUNNAME()) == "MATA410" .AND. ( Alltrim(ReadVar()) == "M->C6_PRODUTO" .OR. Alltrim(ReadVar()) == "M->C6_QTDVEN" ) //PEDIDO DE VENDA

	If !M->C5_TIPO $ "D/B" .AND. M->C5_MOEDA = 2 .AND. !Empty(M->C5_TABELA) //NAO EXECUTA PARA DEVOLUCAO OU BENEFICIAMENTO E SE NAO FOR EM DOLAR
	
		//SALVA AS AREAS
		_aAreaSA1 := SA1->(GetArea())
		_aAreaSZR := SZR->(GetArea())
		_aAreaPBS := PBS->(GetArea())
		
		//ATUALIZA VARIAVEIS
		_cTabPrc  := M->C5_TABELA
		_cCliente := M->C5_CLIENTE
		_cLojaCli := M->C5_LOJACLI
		
		//CODIGO DO PRODUTO
		If Alltrim(ReadVar()) == "M->C6_PRODUTO"
			_cCodProd := M->C6_PRODUTO
		Else
			_cCodProd := aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRODUTO"})]
		EndIf
		
		//POSICIONA SZR e SALVA O CODIGO DA TABELA DE PRECO
		dbSelectArea("SZR")
		dbSetOrder(1)
		dbSeek( xFilial("SZR") + _cTabPrc )
		_nPtxTab := SZR->ZR_PTAX

		//POSICIONA SA1
		dbSelectArea("SA1")
		dbSetOrder(1)
		If dbSeek( xFilial("SA1") + _cCliente + _cLojaCli ) .AND. SA1->A1_A_TABP == "S" //Se usa tabela de precos
			If SA1->A1_A_PTXD1 == "S" .OR. SA1->A1_A_PTXD1 == "M" //Usa PTAX D-1 ou PTAX D-1 Medio

				//POSICIONA PBS e RETORNA O PRECO EM DOLAR
				dbSelectArea("PBS")
				dbSetOrder(1)
				If dbSeek( xFilial("PBS") + _cTabPrc + SB1->B1_GRUPO)
					_nRetPrcD := PBS_A_PVUS //Recalcula o preco em dolar usando a ptax da tabela
				EndIf
			EndIf
		EndIf
		
		//RESTAURA AREAS
		RestArea(_aAreaPBS)
		RestArea(_aAreaSZR)
		RestArea(_aAreaSA1)
	
	EndIf

//ElseIf ( ALLTRIM(FUNNAME()) == "MATA460A" .OR. ALLTRIM(FUNNAME()) == "ALUFAT90" ) .AND. _nRetPrcD > 0 //DOCUMENTO DE SAIDA //Alex Borges - 01/09/15 - Chamado 330123
ElseIf ( ALLTRIM(FUNNAME()) == "MATA460A" .OR. ALLTRIM(FUNNAME()) == "ALUFAT90" .OR. ( Alltrim(FUNNAME()) == "MATA461") ) .AND. _nRetPrcD > 0 //DOCUMENTO DE SAIDA

	//SALVA AS AREAS
	_aAreaSC5 := SC5->(GetArea())
	_aAreaSC6 := SC6->(GetArea())
	_aAreaSZR := SZR->(GetArea())
	_aAreaPBS := PBS->(GetArea())	
	_aAreaSB1 := SB1->(GetArea())

	//POSICIONA SC5
	dbSelectArea("SC5")
	dbSetOrder(1)
	dbSeek( xFilial("SC5") + SC9->C9_PEDIDO )	
	If !SC5->C5_TIPO $ "D/B" .AND. SC5->C5_MOEDA = 2 //NAO EXECUTA PARA DEVOLUCAO OU BENEFICIAMENTO E SE O PEDIDO NAO FOR EM DOLAR

		If SA1->A1_A_PTXD1 == "S" .OR. SA1->A1_A_PTXD1 == "M"  //Usa PTAX D-1 ou D-1 Medio

			//POSICIONA SB1
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek( xFilial("SB1") + SC9->C9_PRODUTO )
			
			//POSICIONA SZR
			dbSelectArea("SZR")
			dbSetOrder(1)
			dbSeek( xFilial("SZR") + SC5->C5_TABELA )
			_nPtxTab := SZR->ZR_PTAX //PTAX DA TABELA
			
			//POSICIONA PBS
			dbSelectArea("PBS")
			dbSetOrder(1)
			dbSeek(xFilial("PBS") + SZR->ZR_CODTAB + SB1->B1_GRUPO )
			_nPrcUGrp := PBS->PBS_A_PVUS //Preco em dolar sem impostos
			_nPrcRGrp := PBS->PBS_A_PVRL //Preco em reais sem impostos

			//ATUALIZA VARIAVEIS
			_nPerPtx := SA1->A1_A_PEPTX    //% PTAX MEDIO
			_nUltPtx := U_GETPTAX2(Date()) //PTAX DO DIA

			//POSICIONA SC6
			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek( xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM )
			_cTes := SC6->C6_TES //TES DO PEDIDO
		
			//RECALCULA O PRECO
			If _nRetPrcD >= 2 .AND. _nRetPrcD <= 3
				If SA1->A1_A_PTXD1 == "M"
					_nRetPrcD := ( (_nPtxTab * (SA1->A1_A_PEPTX/100)) + (_nUltPtx * ((100-SA1->A1_A_PEPTX)/100)) )
				EndIf
			ElseIf _nMoeOri = 2 .AND. _nMoeDes = 1
				_nRetPrcD := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab)
			ElseIf SA1->A1_A_PTXD1 == "M" .AND. _nMoeOri = 1 .AND. _nMoeDes = 2 
				_nRetPrcD := _nVlrOri / ( (_nPtxTab * (SA1->A1_A_PEPTX/100)) + (_nUltPtx * ((100-SA1->A1_A_PEPTX)/100)) )
			EndIf
			
		EndIf

	EndIf
	
	//RESTUARA AREAS
	RestArea(_aAreaSC5)
	RestArea(_aAreaSC6)
	RestArea(_aAreaSZR)
	RestArea(_aAreaPBS)
	RestArea(_aAreaSB1)

EndIf



//RESTAURA AREA ORIGINAL
RestArea(_aAreaAtu)

Return _nRetPrcD
