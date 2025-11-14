#INCLUDE "PROTHEUS.CH"
#INCLUDE "TPLPCLPAF.CH"
#INCLUDE "FILEIO.CH"

Static cEOL 		:=	Chr(10) + Chr(13)	//Caracter de controle para pular linha							
Static cMsgCupom	:=	""   				//Armazena mensagem padrão quando

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclIBomb ºAutor  ³  Vendas & CRM      º Data ³  09/05/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna Mensagem com identificacao do Abastecimento        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Mensagem: Bomba, Bico, Encerrante(Inicial/Final)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclIBomb()                 
Local cRet	:= ""

If !Empty(AllTrim(SL1->L1_BICO))
	cRet := AllTrim(cMsgCupom)
	
	//Limpa Mensagem 
	T_TpPclLMsg()
EndIf

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpPclLMsgºAutor  ³Vendas CRM          º Data ³  07/06/13    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua limpeza da variavel de mensagem do cupom    	       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPclLMsg()
cMsgCupom := ""
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclEcfToºAutor  ³Vendas CRM          º Data ³  24/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio via ECF(Relatorio Gerencial)    	  º±±
±±º          ³totalizando por data, o volume(litros) dos abastecimentos   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclEcfTo(dDataAbast)
Local aAbaste		:= {}     
Local cTexto 		:= "" 				//Conteudo da mensagem
Local cTanque		:= ""				//Tanque do abastecimento
Local cBomba 		:= "" 				//Identificacao da Bomba
Local cBico	 		:= "" 				//Identificacao do Bico
Local cProduto		:= ""				//Descricao do Produto( Alcool,Gasolina...) campo: LEI_DESCPR
Local cEInicial		:= ""       		//Encerrante Inicial                       
Local cEFinal		:= ""       		//Encerrante Final                        
Local cVolAbaste	:= ""				//Volume/Litros abastecidos 
Local nX			:= 0  
Local lRet			:= .T.       

DEFAULT dDataAbast	:= dDatabase

//Realiza Pesquisa RPC trazendo encerrantes no dia
aAbaste := FR271CMyCall("T_TpPclTotEnc",{"LEG","LEI"},dDataAbast)    

//Trata retorno da pesquisa
If !TpPclRetOk(aAbaste)
	lRet := .F.
EndIf

If lRet
	cTexto	:= STR0021 + cEOL //Titulo do Relatorio -> "CONTROLE DE ENCERRANTES"
    cTexto	+= cEOL
    
	For nX	:= 1 To Len(aAbaste)
		cTanque	:= AllTrim(aAbaste[nX][1])
		cBomba		:= AllTrim(aAbaste[nX][2])
		cBico		:= AllTrim(aAbaste[nX][3])
		cProduto	:= AllTrim(aAbaste[nX][4])
		cEInicial	:= AllTrim(aAbaste[nX][5])
		cEFinal	:= AllTrim(aAbaste[nX][6])
		cVolAbaste	:= AllTrim(aAbaste[nX][7])	
		
		//(Exemplo de Relatório Gerencial – Controle de Encerrantes: Tanque 1 Bomba 1 Bico 2 gasolina, EI = xxxxxxxx Ef= yyyyyyyy Vol.= 9999,999 litros Fonte: ATO COTEPE/ICMS 39, DE 14 DE SETEMBRO DE 2011
		cTexto += STR0001 + " " + cTanque + " " 		 //"Tanque"
		cTexto += STR0002 + " " + cBomba + " " 			 //"Bomba"
		cTexto += STR0003 + " " + cBico + " " + cProduto + ", " //"Bico"	
		cTexto += STR0004 + " = " + cEInicial + ", " 	 //"EI = "	
		cTexto += STR0005 + " = " + cEFinal + " "	 	 //"EF = "	
		cTexto += STR0006 + " = " + cVolAbaste + " " + STR0007 //"Vol." "litros"		
		cTexto += cEOL 		              
	Next nX		  	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("LjxImpItMF")
		LjxImpItMF( "TpPclEcfTo" , cTexto , 1 )
	Else
		IFRelGer( nHdlECF, cTexto, 1 )
	EndIf	
EndIf
	
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclVendaºAutor  ³Vendas CRM          º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizar texto documentando function						  º±±
±±º		     ³Processa abastecimentos pendentes							  º±±
±±º		     ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclVenda()
Local aParcelas	:= {}
Local nLin			:= 0							//controle do looping
Local cForma1		:= ""							//Forma de pagto
Local cForma2		:= ""							//Forma de pagto
Local cForma3		:= ""							//Forma de pagto
Local cCodProd										//codigo do produto	                                              
Local cDescriProd									//descrição do produto
Local cQuant										//quantidade 
Local cVrUnit										//Valor unitario
Local cDesconto										//desconto
Local cVlrItem										//valor do item 
Local cSitTrib										//Situação tributaria 
Local cFormaPgtos									//formas de pagamento
Local cNomeForma									//nome das formas de pagamento
Local cMensagem	:= ""							//mensagem
Local nAliquota										//aliquotas
Local nRet											//retorno 
Local cTpSolCf 	:= SuperGetMV("MV_TPSOLCF")		//validacao do tipo de cliente para o calculo do solidario
Local cUnidMed 	:= " "							//unidade de medida
Local nAliqIss 	:= 0							//Recebe o campo B1_ALIQISS ou o parametro MV_ALIQISS	
Local aAreaSA1 	:= SA1->(GetArea())             //Guarda a area do SA1
Local lImprime	:= .T.                         	// Controle de para verificar se a impressao foi bem sucedida 
Local lStatusECF	:= .T.							// Status da Impressao	
Local aLjExcecao	:= {}							//trata excecao
Local aArea		:= {}							//area utilizada
Local cNumCupom 	:= Space(TamSX3("L1_DOC")[1])						//Numero do Cupom
Local cNumPdv 	:= Space(TamSX3("L1_PDV")[1])						//Numero do PDV
Local nVlDinheiro	:= 0							//Valor pago
Local nTotalPgtos	:= 0							//Guarda o total do valor pago na venda
Local aSL1 		:= {}							//Armazena L1_NUM dos orçamento que serao atualizados( referente a abastecimento )
Local nX			:= 0							//controle do looping
Local lRet			:= .T.							//retorno da function
Local cLegCod		:= ""							//Codigo do abastecimento(LEG_CODIGO)
Local cBico		:= ""							//bico(LEG)
Local cNew			:= ""							//sequencia L1_NUM
Local cReg1		:= ""							//recno SL1
Local cTes    	:= ""							//B1_TS
Local nValIcm    	:= 0                            //B1_PICM
Local nValBseIcm   	:= 0                            //B1_PICM
Local nValIcmRet   	:= 0                            //B1_PICM
Local nValBseRet   	:= 0                            //B1_PICM
Local aIcmRet		:= {0,0,0}
Local nVlrTotal	:= 0							//Total do Cupom Fiscal(Qtde*ValorUnit), realiza calculo para ajuste caso tabela LEG com valores incorretos
Local cContDoc	:= ""              				//Contador de Cupom Fiscal  
Local cMV_CLIPAD	:= PadR(SuperGetMV("MV_CLIPAD",,"000001"),TAMSX3("L1_CLIENTE")[1])					// Cliente padrao
Local cMV_LOJPAD	:= PadR(SuperGetMV("MV_LOJAPAD",,"01"),TAMSX3("L1_LOJA")[1])						// Loja Padrao
Local cVendPad  	:= SuperGetMV( "MV_VENDPAD" ,,"000001")   // Variavel que recebe o conteudo do parametro MV_VANDPAD
Local lFRTECF13  	:= ExistBlock("FRTECF13")		// PE para indicar se o ECF faz o arredondamento (.T.) ou truncamento (.F.) dos valores.
Local lStatusImp13 	:= .F.
Local nMoedaCor	:= 1                            //Moeda da venda
Local aAbReman	:= {}								//Abastes Remanescentes
Local cRetorno	:= ""
Local aAbaste := {}

//Retorna abastecimentos pendentes, gerando L1,L2 similiar ao processo do Bomba20, já sinalizando que o abastecimento foi importado para nao gerar duplicidade de orcamento. Atualiza LEG_NUM na subida da venda
aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.T.,Nil)

//Trata retorno da pesquisa
If !TpPclRetOk(aAbaste)
	lRet := .F.
EndIf

//*************************************************
//ESTA ROTINA ESTÀ SENDO CHAMADA TAMBEM DO TPLPCL10
//*************************************************
If lRet

	aAbReman:= T_TpPcVlSP(aAbaste) //Pesquisa os remanescentes a partir do array
	
	For nX := 1 to Len(aAbReman)
		Aadd(aAbaste,aAbReman[nX])
	Next nX	

	For nX	:= 1 To Len(aAbaste)
		cLegCod		:= AllTrim(aAbaste[nX][08])
		cBico		:= AllTrim(aAbaste[nX][03])
		cCodProd 	:= AllTrim(aAbaste[nX][19])
				
		DbSelectArea("SL1")
		SL1->(DbSetOrder(1))
		RecLock("SL1",.T.)
		cReg1 := SL1->(RECNO())
		replace SL1->L1_FILIAL  with  xFilial("SL1")
        
		cNew  := GetSXENum("SL1","L1_NUM") 		
		SL1->L1_NUM := cNew
		ConfirmSX8()
		cNew  		:= SL1->L1_NUM
		nVlrTotal	:= Val(aAbaste[nX][16])/1000 * Val(aAbaste[nX][18])/1000
		
		lStatusImp13 := lFRTECF13 .AND. ExecBlock("FRTECF13",.F.,.F.,{ cCodProd, nVlrTotal,  Val(aAbaste[nX][16])/1000 }) //Codigo Produto, Valor Total, Qtde
		If lStatusImp13
			nVlrTotal	:= Round(nVlrTotal, 2 )
		Else
			nVlrTotal	:= NoRound(nVlrTotal, 2 )
		EndIf	
		replace SL1->L1_VEND    with cVendPad
		replace SL1->L1_CLIENTE with cMV_CLIPAD
		replace SL1->L1_EMISSAO with dDataBase
		replace SL1->L1_EMISNF	with dDataBase		
		replace SL1->L1_VLRTOT  with nVlrTotal
		replace SL1->L1_VLRLIQ  with nVlrTotal
		replace SL1->L1_VALBRUT with nVlrTotal
		replace SL1->L1_VALMERC with nVlrTotal
		replace SL1->L1_TIPOCLI with "F"
		replace SL1->L1_DTLIM   with dDataBase
		
		If FindFunction("LjHomolPaf") .AND. LjHomolPaf()
			nRet := IFStatus( nHdlECF, '1', @cRetorno )
			If nRet == 0
				replace SL1->L1_HORA with substr(cRetorno,1,5)
			Else
				replace SL1->L1_HORA with Time()
			EndIf
		Else
			replace SL1->L1_HORA with Time()
		EndIf
		
		replace SL1->L1_ENTRADA with nVlrTotal
		replace SL1->L1_PARCELA with 01
		replace SL1->L1_CONDPG  with SuperGetMV("MV_CONDPAD",,"001")
		replace SL1->L1_FORMPG  with "R$"
		replace SL1->L1_LOJA    with cMV_LOJPAD
		replace SL1->L1_CONFVEN with "SSSSSSSSNSSS"
		replace SL1->L1_TIPODES with "0"
		replace SL1->L1_ESTACAO with cEstacao			
		replace SL1->L1_SERPDV 	with LjGetStation("LG_SERPDV")		//Numero de fabricação do ECF		
		replace SL1->L1_IMPRIME with "2N"
		replace SL1->L1_COND    with 000
		replace SL1->L1_OPERACA with "C"
		replace SL1->L1_BICO    with cBico
		SL1->(MsUnlock())
		
		DbSelectArea("SL2")
		SL2->(DbOrderNickName("SL2PCL3"))
		SL2->(RecLock("SL2",.T.))
		cReg := SL2->(RECNO())
		SL2->L2_NUM := cNew
		replace SL2->L2_ITEM    with "01"
		replace SL2->L2_QUANT   with Val(aAbaste[nX][16])/1000
		
		lStatusImp13 := lFRTECF13 .AND. ExecBlock("FRTECF13",.F.,.F.,{ cCodProd, nVlrTotal,  Val(aAbaste[nX][16])/1000 }) //Codigo Produto, Valor Total, Qtde
		If lStatusImp13
			replace SL2->L2_VLRITEM with Round(Val(aAbaste[nX][17])/100,MsDecimais( nMoedaCor ))
			replace SL2->L2_VRUNIT  with Round(Val(aAbaste[nX][18])/1000,MsDecimais( nMoedaCor ))
		Else
			replace SL2->L2_VLRITEM with NoRound(Val(aAbaste[nX][17])/100,MsDecimais( nMoedaCor ))
			replace SL2->L2_VRUNIT  with NoRound(Val(aAbaste[nX][18])/1000,MsDecimais( nMoedaCor ))
		EndIf
		
		replace SL2->L2_LOCAL   with aAbaste[nX][01]
		replace SL2->L2_UM      with "L"
		replace SL2->L2_BASEICM with SL2->L2_VLRITEM
		replace SL2->L2_TABELA  with "1"
		replace SL2->L2_EMISSAO with dDataBase
		replace SL2->L2_PRCTAB  with SL2->L2_VRUNIT
		replace SL2->L2_GRADE   with "N"
		replace SL2->L2_FILIAL  with xFilial("SL2")
		replace SL2->L2_VEND    with cVendPad
		replace SL2->L2_BICO    with cBico
		replace SL2->L2_LEGCOD	with cLegCod
		SL2->(MsUnlock())

		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		If SB1->(MsSeek(xFilial("SB1") + cCodProd))
			cTes   	:= SB1->B1_TS
			nValIcm	:= (SL2->L2_VLRITEM * SB1->B1_PICM) / 100
		EndIf
		
		If !(nValIcm > 0) //insere valor de icms padrão
				nValIcm	:= SuperGetMV("MV_ICMPAD",,18)
		EndIf
				
		If Empty(AllTrim(cTes)) //deve preencher com a TES padrão pois na hora q sobe a venda ocorre erro por falta da TES
			cTes	:= SuperGetMV("MV_TESSAI",,"501")
		Endif
						
		If SB1->B1_PICMRET > 0 
			aIcmRet := LjIcmsSol(SL2->L2_VLRITEM, SL2->L2_QUANT, SL2->L2_VRUNIT)
		EndIf	
		
		DbSelectArea("SL2")
		SL2->(DbOrderNickName("SL2PCL3"))
		SL2->(DbGoTo(cReg))
		RecLock("SL2",.F.)
		replace SL2->L2_PRODUTO	with cCodProd
		replace SL2->L2_DESCRI 	with aAbaste[nX][04]
		replace SL2->L2_TES    	with cTes
		replace SL2->L2_VALICM 	with nValIcm
		replace SL2->L2_BRICMS	with aIcmRet[1]
		replace SL2->L2_ICMSRET	with aIcmRet[2]		
		replace SL2->L2_BICO   	with cBico
		SL2->(MsUnlock())
		
		DbSelectArea("SL1")
		SL1->(DbSetOrder(1))
		SL1->(DbGoTo(cReg1))
		RecLock("SL1",.F.)
		replace SL1->L1_VALICM  with SL2->L2_VALICM
		SL1->(MsUnlock())
		
		DbSelectArea("SF4")
		SF4->(DbSetOrder(1))
		If SF4->(MsSeek(xFilial("SF4") + SL2->L2_TES))
			DbSelectArea("SL2")
			SL2->(DbOrderNickName("SL2PCL3"))
			SL2->(DbGoTo(cReg))
			RecLock("SL2",.F.)
			replace SL2->L2_CF with SF4->F4_CF 
			SL2->(MsUnlock())
		Endif
		
	Next nX		  	

EndIf
  
//Pega Orcamentos em aberto e verifica se eh referente a abastecimento que nao foi finalizado(processamento anterior)
DbSelectArea("SL1")
SL1->(DbSetOrder(14)) //L1_FILIAL+L1_DOC
SL1->(DbSeek(xFilial("SL1") + cNumCupom,.T.))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se orcamento possui abastecimento vinculado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SL1->(!EOF()) .AND. xFilial("SL1") == SL1->L1_FILIAL
	If Empty(SL1->L1_DOC) .AND. !Empty(SL1->L1_BICO) .AND. !(UPPER(SL1->L1_STORC) == "C")
		aAdd(aSL1,SL1->L1_NUM)
	EndIf
	SL1->( DbSkip() )
End

DbSelectArea("SL1")
SL1->(DbSetOrder(1)) //L1_FILIAL+L1_NUM


//Verifica orcamentos onde não houve a emissao do cupom fiscal
For nX := 1 To Len(aSL1)
		
	If SL1->(DbSeek(xFilial("SL1") + aSL1[nX]))
		
		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³Pagamentos³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		aArea := GetArea()
		aParcelas := Condicao(	SL1->L1_VLRTOT	, SL1->L1_CONDPG	, 0			, dDataBase	,;
				 			 	0				, Nil			, Nil		, 0			)
		RestArea(aArea)
		
		DbSelectArea("SE4")
		SE4->(DbSetOrder(1))
		SE4->(DbSeek(xFilial("SE4")+SL1->L1_CONDPG))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega a Forma de Pagamento										        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SE4->E4_FORMA)
			cForma1 := "CH"
		Else
			cForma1 := SE4->E4_FORMA
		EndIf   
		
		If Empty(SE4->E4_FORMA)
			cForma2 := cForma1
		Elseif Empty(SubStr(SE4->E4_FORMA,1,3))
			cForma2 := cForma1
		Else
			cForma2 := SubStr(SE4->E4_FORMA,1,3)
		Endif
	
		BEGIN TRANSACTION		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava informacoes do arquivo de forma de pagamento  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Verifica se ja existe o registro na tabela SL4. Ver se pode fazer o processo com controle de transacao		
			If (Len(aParcelas) > 0)
			
				For nLin := 1 TO Len(aParcelas)
			
					If nLin == 1
						cForma3 := cForma1
					Else
						cForma3 := cForma2
					EndIf    
					
					If Empty(cForma3)
						cForma3 := "CH"
					EndIf
				
					Reclock("SL4",.T.)   
					
					Replace L4_NUM	With SL1->L1_NUM
					Replace L4_FILIAL	With xFilial("SL4")
					Replace L4_DATA	With aParcelas[nLin][1]
					Replace L4_VALOR	With aParcelas[nLin][2]
					Replace L4_FORMA	With cForma3
						
					SL4->(MsUnlock())
					
				    If IsMoney( SL4->L4_FORMA )   
						nVlDinheiro  += aParcelas[nLin][2]
					EndIf
				
				Next nLin
			Endif          
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abre o cupom fiscal                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA1")
			SA1->(DbSetOrder(1))
			SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
			    
			lImprime := .T.
			While lImprime
				nRet :=IFAbreCup( nHdlEcf )
				If nRet == 1
					If Aviso(STR0008, STR0009 + cEOL +; //"Atenção" //"Problemas na abertura do cupom."
								 STR0010, {STR0011,STR0012}) = 2 	 	//"Executa a impressão novamente?" //"Sim" //"Não"
						lImprime 	:= .F.
						lStatusECF	:= .F.
			   		EndIf
				Else
					lImprime := .F.
			    EndIf
			End      
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pega o numero do cupom fiscal                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumCupom 	:= Space(TamSX3("L1_DOC")[1])	//Numero do Cupom
			nRet := IFPegCupom( nHdlECF, @cNumCupom )
			If !Lj7VerCmd( nRet )
				Return aRet
			EndIf
			
			cNumCupom := PadR( StrZero(Val(cNumCupom),Len(cNumCupom)) , TamSx3("L1_DOC")[1] )
					                       
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pega o numero do PDV                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRet := IFPegPDV( nHdlECF, @cNumPdv )
			If !Lj7VerCmd( nRet )
			    Return aRet
			EndIf   
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna o Contador de Cupom Fiscal  ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRet := IFStatus(nHdlECF, "35", @cContDoc)
			If !Lj7VerCmd( nRet )
			    Return aRet
			EndIf   
			                         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime os itens                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nRet == 0
				DbSelectArea("SL2")
				SL2->(DbSetOrder(1))
				SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime os itens                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While (SL2->(!EOF())).AND. ((xFilial("SL2") + SL2->L2_NUM) == (xFilial("SL2")+SL1->L1_NUM))
					    		
				
					SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Posiciona o SF4   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES))
					
					aLjExcecao := LjxExcecao(.T.)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica a situacao tributaria do item                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SF4->F4_ISS == "S"					// Servico
					
					    If SB1->B1_ALIQISS > 0
							nAliqIss:= SB1->B1_ALIQISS
					    Else
							nAliqIss:= SuperGetMv("MV_ALIQISS")
					    EndIf
					
						cSitTrib := "S" + AllTrim(Str(nAliqIss,5,2))
					
					ElseIf ((SB1->B1_PICMRET > 0 .OR. SB1->B1_PICMENT > 0) .OR. (Len(aLjExcecao) > 0 .AND. (aLjExcecao[3] > 0 .OR. aLjExcecao[16] > 0 )) );
							.AND. SA1->A1_TIPO $ cTpSolCf .AND. SF4->F4_BSICMST <> 100
						cSitTrib := "F"						// Substituicao tributaria (Icms Solidario)
						
					ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100
						cSitTrib := "T" + Alltrim(Str( SB0->B0_ALIQRED,5,2 ))		  // com reducao de Icms na Base
						
					ElseIf SF4->F4_LFICM == "I"			// Isento
						cSitTrib := "I"
						
					ElseIf SF4->F4_LFICM == "N"			// N„o sujeito a ICMS
						cSitTrib := "N"
						
					Else									// Com ICMS
						nAliquota := AliqIcms("N","S",SA1->A1_TIPO,"I")
						cSitTrib := "T" + Alltrim(Str(nAliquota,5,2))			
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Trata as variaveis para o registro do item                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cCodProd 		:= SL2->L2_PRODUTO
					cDescriProd		:= SubStr(SL2->L2_DESCRI + Space(30),1,30)
					cQuant 			:= StrZero(SL2->L2_QUANT,TamSx3("L2_QUANT")[1],TamSx3("L2_QUANT")[2])
					cVrUnit			:= Str(SL2->L2_VRUNIT,10,4)
					cDesconto		:= Str(SL2->L2_VALDESC,8,2)
					
					lStatusImp13 := lFRTECF13 .AND. ExecBlock("FRTECF13",.F.,.F.,{ SL2->L2_PRODUTO, SL2->L2_VRUNIT,  SL2->L2_QUANT }) //Codigo Produto, Valor Total, Qtde
					If lStatusImp13
						cVlrItem		:= Str(Round(Val(cVrUnit) * Val(cQuant),2),11,2)
					Else
						cVlrItem		:= Str(NoRound(Val(cVrUnit) * Val(cQuant),2),11,2)
					EndIf	
					cUnidMed			:= SB1->B1_UM
					cLegCod			:= SL2->L2_LEGCOD
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime o item                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        lImprime := .T.
					While lImprime
						nRet := IFRegItem( 	nHdlECF, cCodProd	, cDescriProd	, cQuant	, ;
										cVrUnit, cDesconto 	, cSitTrib		, cVlrItem	, ;
										cUnidMed )
						If nRet == 1
							If Aviso(STR0008,STR0015 + cEOL +; //"Atenção" //"Falha em registrar item."
								 STR0010, {STR0011,STR0012}) = 2 	 	//"Executa a impressão novamente?" //"Sim" //"Não"
								lImprime 	:= .F.
								lStatusECF	:= .F.
			   				EndIf
						Else
							lImprime := .F.
			    		EndIf
					End                  
					                     
					//Ajusta aliquota SitTrib, removendo ponto, espacos
					Lj7AjustSt(@cSitTrib)
			        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza dados ref. a emissao do cupom fiscal   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Reclock("SL2",.F.)
					
					REPLACE L2_DOC	  	WITH cNumCupom
					REPLACE L2_SERIE  	WITH LjGetStation("LG_SERIE")
					REPLACE L2_PDV    	WITH cNumPdv	
					REPLACE L2_VENDIDO	WITH "S"    
					REPLACE L2_SITTRIB	WITH cSitTrib				
								
					SL2->(MsUnlock())
						
					DbSelectArea("SL2")
					SL2->(dbSkip())
				End
			EndIf
				
				If SL1->L1_DESCONT > 0 .AND. lStatusECF
					lImprime := .T.
					While lImprime
						nRet := IfDescTot( nHdlECF, Alltrim(Str(SL1->L1_DESCONT,10,2)))
						If nRet == 1
							If Aviso(STR0008,STR0016 + cEOL +;  //"Atenção"		//"Falha no registro do desconto no total."
								 STR0010, {STR0011,STR0012}) = 2 	 	//"Executa a impressão novamente?" //"Sim" //"Não"
								lImprime 	:= .F.
								lStatusECF 	:= .F.
							EndIf
						Else
							lImprime := .F.
						EndIf
					End
				EndIf
			
				// Posiciona o SL4                       
				SL4->(DbSetOrder(1))
				SL4->(DbSeek(xFilial("SL4")+SL1->L1_NUM))
				nTotalPgtos := 0
				While (nTotalPgtos < SL1->L1_VLRLIQ) .AND. (SL4->L4_NUM == SL1->L1_NUM)
					nTotalPgtos += SL4->L4_VALOR
					SL4->(dbSkip())
				EndDo

				//Ato Cotepe 01.13 - Item XXXV 
				//c) quando do envio de comando para a emissão do documento Redução Z de qualquer ECF do
				//estabelecimento, enviar, imediatamente antes ou imediatamente após a emissão deste
				//documento, conforme o comando tenha sido realizado até ou após às 02:00h do dia seguinte ao
				//movimento, comando para impressão de Cupom Fiscal com meio de pagamento 'dinheiro':
				cNomeForma := "Dinheiro"					
				cFormaPgtos:= Trim(cNomeForma) + "|" + Alltrim(Str(nTotalPgtos)) + "|"				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Envia as formas de pagamento para o ECF                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ~
				lImprime := .T.
				While lImprime .AND. lStatusECF 
					nRet := IFPagto( nHdlECF, cFormaPgtos  )
					If nRet == 1
						If Aviso(STR0008,STR0017 + cEOL +; //"Atencao ## "Falha no registro de pagamento."
								 STR0010, {STR0011,STR0012}) = 2 	 	//"Executa a impressão novamente?" //"Sim" //"Não"
							lImprime 	:= .F.
							lStatusECF 	:= .F.
						EndIf
					Else
						lImprime := .F.
					EndIf
				End   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Fecha o cupom e imprime a mensagem promocional  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		               
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³TPL POSTO(REQUISITO XXXVI):Imprimir identificacao da bomba e do bico ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 	If lStatusECF				 					 	 	
				 	nRet := Ascan(aAbaste,{|x| Alltrim(Upper(x[8])) == cLegCod })
				 	If	nRet > 0
							//Salva mensagem que será emitida no Cupom Fiscal com a Identificacao da bomba 				  
							cMensagem :=	STR0002 + ":" + aAbaste[nRet][2] + " " + STR0003 + ":" + aAbaste[nRet][3] + " " + ; //"Bomba" "Bico" 
									 		STR0004 + ":" + aAbaste[nRet][5] + " " + STR0005 + ":" + aAbaste[nRet][6] + " " + '"' + STR0049 + '"' + cEOL //"EI" "EF" "AUTO"
							
							aAbaste[nRet][8] := "" //Limpa o código da LEG pois pode vir com o mesmo código qdo abastecimento remanescente									 		
					EndIf	
				EndIf
				
				lImprime := .T.
				While lImprime .AND. lStatusECF 
					nRet := IFFechaCup( nHdlECF, cMensagem )
					If nRet == 1
						If Aviso(STR0008,STR0019 + cEOL +; 	//"Atencao" 	//"Falha no fechamento do cupom."
								 STR0010, {STR0011,STR0012}) = 2 	 	//"Executa a impressão novamente?" //"Sim" //"Não"
							lImprime	:= .F.
							lStatusECF	:= .F.
						EndIf
					Else
						lImprime := .F.
					EndIf
				End
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza SL1  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock("SL1",.F.)
				
				REPLACE L1_DOC	  	WITH cNumCupom
				REPLACE L1_SERIE  	WITH LjGetStation("LG_SERIE")
				REPLACE L1_PDV    	WITH cNumPdv
				REPLACE L1_TIPO		WITH "V"
				REPLACE L1_OPERADO	WITH xNumCaixa()
				REPLACE L1_NUMCFIS	WITH cNumCupom
				REPLACE L1_DINHEIR	WITH nTotalPgtos
				REPLACE L1_IMPRIME	WITH "1S"
				REPLACE L1_CONTDOC	WITH cContDoc
				REPLACE L1_SITUA		WITH "00"
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se Existir o Campo L1_NumMov,Grava o Numero do Ultimo Movimento do SLW ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If SL1->(FieldPos("L1_NUMMOV"))>0 .AND. !nModulo == 5
					REPLACE L1_NUMMOV	WITH LJNumMov()
				EndIf
					
				SL1->(MsUnlock())
						
		END TRANSACTION		
	EndIf
			
Next nX
	
RestArea(aAreaSA1) 

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclAPendºAutor  ³Vendas CRM          º Data ³  01/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio via ECF(Relatorio Gerencial)    	  º±±
±±º          ³apresentando os abastecimentos pendentes(CF nao emitido)    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclAPend()
Local cTexto 	:= "" 				//Conteudo da mensagem
Local cTanque		:= ""				//Tanque do abastecimento
Local cBomba 		:= "" 				//Identificacao da Bomba
Local cBico	 		:= "" 				//Identificacao do Bico
Local cProduto		:= ""				//Descricao do Produto( Alcool,Gasolina...) campo: LEI_DESCPR
Local cEInicial	:= ""       		//Encerrante Inicial                       
Local cEFinal	:= ""       		//Encerrante Final                        
Local cVolAbaste	:= ""				//Volume/Litros abastecidos 
Local aAbaste 		:= {}				//Array com dados de abastecimentos Pendentes: Tanque,Bomba,Bico,Produto,EInicial,EFinal
Local nX			:= 0  				//Controle do looping
Local lRet			:= .T.       		//Retorno da function
Local cHoraAbast	:= ""				//Horário do abastecimento

cTexto 	:= STR0022 + cEOL //Titulo do Relatorio

//Realiza Pesquisa RPC trazendo abastecimentos pendentes(LEG) 
aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.T.)    

//Trata retorno da pesquisa
If !TpPclRetOk(aAbaste)
	lRet := .F.
EndIf

If lRet
	For nX	:= 1 To Len(aAbaste)
		cTanque	:= aAbaste[nX][1]
		cBomba		:= aAbaste[nX][2]
		cBico		:= aAbaste[nX][3]
		cProduto	:= aAbaste[nX][4]
		cEInicial	:= aAbaste[nX][5]
		cEFinal	:= aAbaste[nX][6]	
		cHoraAbast	:= aAbaste[nX][7]	
		cVolAbaste	:= aAbaste[nX][16]	
		
		//(Exemplo de Relatório Gerencial – Abastecimentos Pendentes: Tanque 1 Bomba 1 Bico 2 EI = 1000,000, EF = 1035,200 VP = 35,2 litros Gasolina Comum 12:35:54 Fonte: ATO COTEPE/ICMS 39, DE 14 DE SETEMBRO DE 2011
		cTexto += STR0001 + " " + cTanque + " " 		//"Tanque"
		cTexto += STR0002 + " " + cBomba + " " 			//"Bomba"
		cTexto += STR0003 + " " + cBico + " " 			//"Bico"	
		cTexto += STR0004 + " = " + cEInicial + ", " 	//"EI = "	
		cTexto += STR0005 + " = " + cEFinal + " "	 	//"EF = "	
		cTexto += STR0023 + " = "	+ AllTrim(Str(Val(SubStr(cVolAbaste,1,Len(cVolAbaste)-3)+"."+SubStr(cVolAbaste,Len(cVolAbaste)-2,3)))) + " " + STR0007 //"VP" "litros"
		cTexto += " " + AllTrim(cProduto)
		cTexto += " " + cHoraAbast + ":00"
			
		cTexto += cEOL  		              
	Next nX		  	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If	FindFunction("LjxImpItMF")
		LjxImpItMF( "TpPclAPend" , cTexto , 1 )
	Else
		IFRelGer( nHdlECF, cTexto, 1 )
	EndIf
EndIf
	
Return Nil                         


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclRpcLEGºAutor  ³Vendas CRM         º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Array com abastecimentos     						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                     
Template Function TpPclRpcLEG(lAbastPend,aInCodigo,dDataIni,dDataFim)
Local aRet			:= {}			//Array com dados de abastecimentos Pendentes: Tanque,Bomba,Bico,Produto,EInicial,EFinal,HoraAbast,Codigo,DataAbast,Status,SerieCF,DataCF,HoraCF,CooCF,NumNF,Volume
Local cQuery		:= ""			//Query para selecao de dados no banco de dados                  
Local lQuery		:= .F.			//Verifica a possibilidade  da utilizacao da query
Local cAlias		:= "LEG"		//Alias utilizado para consulta dos dados na LEG
Local cLitAba		:= ""			//Litros/Volume Abastecido 
Local cTanque		:= ""			//Nº do Tanque onde estava armazenado o combustível abastecido
Local cBomba		:= ""           //Nº da Bomba abastecida pelo Tanque informado
Local cBico			:= ""			//Nº do Bico de Abastecimento da Bomba informada
Local cProduto		:= ""			//Tipo do Combustível abastecido pela Bomba/Bico informados
Local cEInicial		:= ""			//Valor do Encerrante capturado da bomba/bico informados ao iniciar o abastecimento.
Local cEFinal		:= ""			//Valor do Encerrante capturado da bomba/bico informados ao finalizar o abastecimento.
Local cCodigo		:= ""			//Identificador do abastecimento(PK)
Local cDataAbast	:= ""   		//Data em que foi concluído ou capturado o abastecimento, obtida do equipamento concentrador, se possível, ou do relógio do PC, no formato aaaammdd
Local cHoraAbast	:= ""			//Hora em que foi concluído ou capturado o abastecimento, obtida do equipamento concentrador, se possível, ou do relógio do PC, no formato hhmmss
Local cDataCF		:= ""			//Data do movimento impressa no cabeçalho do Cupom Fiscal relativo ao respectivo abastecimento, no formato aaaammdd
Local cHoraCF		:= ""           //Hora do movimento impressa no cabeçalho do Cupom Fiscal relativo ao respectivo abastecimento, no formato hhmmss
Local cStatus		:= "" 			//Status atribuído ao registro do abastecimento capturado da bomba conforme descrito na alínea “a” do item 1 do Requisito XXXV (AFERICAO, EMITIDO CF, EMITIDA NF, PENDENTE)
Local cSerieCF		:= ""			//Número de fabricação do ECF que emitiu o Cupom Fiscal relativo ao respectivo abastecimento
Local cCooCF		:= ""			//COO (Contador de Ordem de Operação) do Cupom Fiscal relativo ao respectivo abastecimento
Local cNumNF		:= ""			//Número da Nota Fiscal emitida manualmente ou por PED no caso previsto nas alíneas “b” e “c” do item 1 do Requisito XVII, relativa ao respectivo abastecimento
Local cVolume		:= ""			//Volume de combustível registrado no Cupom Fiscal ou Nota Fiscal relativos ao respectivo abastecimento, armazenado em Banco de Dados conforme descrito no item 2 do Requisito XXXII. (valor com 3 casas decimais sem separação das casas decimais) 
Local cTotPa		:= ""			//Total a pagar pelo abastecimento, a origem do valor é do concentrador/Leg_TOTPA
Local cPrepli		:= ""			//Preco por litro, a origem do valor é do concentrador/LEG_PREPLI
Local cCodProd		:= ""			//Codigo do produto
Local cLegNum		:= ""			//LegNum pode constar "P" Abastecimento Pendente, "PP" Pendente porém sendo registrado ou o numero do L1_NUM quando a venda concretizada
Local cPafMd5		:= ""			//Md5 do campo
Local nX			:= 0 			//Controle do Looping
Local cInCodigos	:= ""			//Armazena conteudo da Array de Abastecimentos selecionados(aInCodigo)
Local lPafMd5		:= .F.
 
DEFAULT lAbastPend	:= .F.			//Sinaliza se deve trazer somente abastecimentos pendentes
DEFAULT dDataIni	:= CTOD("")     //Data inicio quando filtro por data
DEFAULT dDataFim	:= CTOD("")     //Data final quando filtro por data     
DEFAULT aInCodigo	:= {}			//Retorna informacoes de uma relação de abastecimento(LEG_CODIGO)
                                                 
#IFDEF TOP  
	If TcSrvType() <> "AS/400"				
		lQuery := .T.	
	EndIf	
#ENDIF
                       
If lQuery            
	cAlias := "LEGTMP"

	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf

	cQuery	:= "SELECT "
	cQuery	+= "LEI_TANQUE,LEI_BOMBA,LEI_BICO,LEI_DESCPR,LEI_PROD,LEG_CODBIA,"
	cQuery	+= "LEG_ENCLEF,LEG_LITABA,LEG_FILIAL,LEG_HORACO,LEG_CODIGO,"
	cQuery += "LEG_DATACO,LEG_NUM,LEG_TOTAPA,LEG_PREPLI,LEG_ENCERR" 
	
	//Verifica os campos LEG_TANQUE e LEG_BOMBA pois eles são usados no MD-5
	If LEG->(FieldPos("LEG_TANQUE")) > 0
		cQuery += ",LEG_TANQUE"
	EndIf
	 		
	If LEG->(FieldPos("LEG_BOMBA")) > 0			
		cQuery += ",LEG_BOMBA"
	EndIf
   
	If LEG->(FieldPos("LEG_PAFMD5")) > 0
   		lPafMd5 := .T.
		cQuery += ",LEG_PAFMD5"
	EndIf
         
    //Quando solicitado apenas abastecimentos pendentes, nao eh necessario trazer dados da SL1          
	If !lAbastPend
		cQuery	+= ",L1_SERPDV,L1_EMISSAO,L1_HORA,L1_NUMCFIS,L1_DOC "
	EndIf

	cQuery	+= "FROM " + RetSqlName("LEG") + " LEG "
	cQuery	+= "INNER JOIN " + RetSqlName("LEI") + " LEI ON LEG_CODBIA = LEI_BICO AND LEG_FILIAL = LEI_FILIAL "
	
    //Quando solicitado apenas abastecimentos pendentes, nao eh necessario trazer dados da SL1, quando for necessario, realiza Left Join para tambem trazer abastecimentos pendentes e "aferidos"
	If !lAbastPend
		cQuery	+= "LEFT JOIN  " + RetSqlName("SL1") + " SL1 ON LEG_NUM = L1_NUM AND LEG_FILIAL = L1_FILIAL "
	EndIf
	
	cQuery	+= "WHERE LEG.D_E_L_E_T_ = '' AND LEI.D_E_L_E_T_ = '' AND LEG_FILIAL = '" + cFilAnt + "' "	                 	
	
	//Realiza Filtro por data, tem como base a data do Abastecimento
	If !(Empty(dDataIni) .OR. Empty(dDataFim))
		//Otimiza a pesquisa para data igual, procedimento realizado na efetivacao do abastecimento pendente na Reducao Z
		If dDataIni == dDataFim
			cQuery	+= "AND LEG_DATACO <= '"+Dtos(dDataIni)+"' "  	
		Else
			cQuery	+= "AND LEG_DATACO BETWEEN '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' "  	
		EndIf
	EndIf        
	  
	//Traz apenas o abastecimento informado
	If Len(aInCodigo) > 0                                
		For nX := 1 To Len(aInCodigo)     
			If aInCodigo[nX][01] //[nX][01] Sinaliza que abastecimento foi selecionado
				cInCodigos += "'" + aInCodigo[nX][02] + "',"  //[nX][02] Codigo(chave LEG)
			EndIf
		Next nX
		
		//Remove ultima virgula para pesquisa SQL
		cInCodigos := SubStr(cInCodigos,1,Len(cInCodigos)-1)
		
		cQuery	+= " AND LEG_CODIGO in ("+cInCodigos+") "		
	EndIf
	
 	//Ordem dos registros para atender os relatorios do PAF-ECF
 	If lAbastPend
		cQuery	+= " AND ( (LEG_NUM = 'P') OR (LEG_NUM = 'PP') ) "
		cQuery	+= " ORDER BY LEG_DATACO,LEG_HORACO "	
	Else
		cQuery	+=	"ORDER BY LEI_BOMBA,LEI_BICO,LEG_ENCLEF" 		
	EndIf
			
	cQuery := ChangeQuery( cQuery )
	
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	DbGoTop()
	
	//Alimenta Array com dados dos abastecimentos
	While !(cAlias)->(Eof())
		cTanque	:= (cAlias)->LEI_TANQUE //Tanque/Local, extremamente importante no processamento do LMC
		cBomba		:= (cAlias)->LEI_BOMBA
		cBico		:= (cAlias)->LEI_BICO
		cProduto	:= (cAlias)->LEI_DESCPR //Tipo Combustivel
		cDataAbast	:= (cAlias)->LEG_DATACO          
		cHoraAbast	:= (cAlias)->LEG_HORACO
		cTotPa		:= (cAlias)->LEG_TOTAPA
		cPrepli	:= (cAlias)->LEG_PREPLI
		cCodigo	:= (cAlias)->LEG_CODIGO              
		cCodProd	:= (cAlias)->LEI_PROD			
 		cEFinal	:= Str( (cAlias)->LEG_ENCLEF )  
 		cLegNum	:= (cAlias)->LEG_NUM
 		                                                                         		
 		//Converte litros com 3 casas decimais                                    			
		cLitAba		:= AllTrim(Str(Val((cAlias)->LEG_LITABA )/1000)) //Qtde(Litros) com 3 casas decimais         
		cLitAba		:= TRANSFORM(Val(cLitAba),'@E 99999999.999' ) 
		cLitAba		:= StrTran(cLitAba,",",".")

		//Calcula Enncerrante Inicial
		cEInicial	:= Str(val(cEFinal) - val(cLitAba))
		
		//Formata Encerrante Inicial                             
		cEInicial	:= TRANSFORM(Val(cEInicial),'@E 99999999.999' )
		cEInicial	:= StrTran(cEInicial,".")
		cEInicial	:= StrTran(cEInicial,",")
		cEInicial	:= StrZero(Val(cEInicial),15)
		    
		//Formata Encerrante Final
		cEFinal		:= TRANSFORM(Val(cEFinal),'@E 99999999.999' )
		cEFinal		:= StrTran(cEFinal,".")
		cEFinal		:= StrTran(cEFinal,",")
		cEFinal		:= StrZero(Val(StrTran(cEFinal,".")),15)        
		
		cVolume		:= StrZero(Val(StrTran(cLitAba,".")),6)

	    //Campos não necessarios quando não realiza pesquisa na SL1(somente abastecimentos pendentes)
	    If !lAbastPend
						
			//Limpa variaveis ref. a item com cupom fiscal emitido
			cSerieCF	:= ""
			cDataCF		:= ""
			cHoraCF		:= ""
			cCooCF		:= ""
			
			//Atualiza cStatus: AFERICAO, EMITIDO CF, EMITIDA NF, PENDENTE
			If AllTrim((cAlias)->LEG_NUM) == "0"
				cStatus := "AFERICAO"
				cVolume	:= ""
			ElseIf SubStr(AllTrim((cAlias)->LEG_NUM),1,1) == "P"
				cStatus := "PENDENTE"
				cVolume	:= ""				
			ElseIf !Empty(AllTrim((cAlias)->L1_NUMCFIS))
				cStatus 	:= "EMITIDO CF"        
				cSerieCF	:= (cAlias)->L1_SERPDV
				cDataCF		:= (cAlias)->L1_EMISSAO
				cHoraCF		:= (cAlias)->L1_HORA
				cCooCF		:= (cAlias)->L1_NUMCFIS			
			ElseIf !Empty(AllTrim((cAlias)->L1_DOC))
				cStatus := "EMITIDO NF"        		
				cNumNF		:= (cAlias)->L1_DOC			
			Else
				cStatus := ""        				
			EndIf	    
		EndIf
		
		If lPafMd5
			cPafMd5 := (cAlias)->LEG_PAFMD5
			If Empty(AllTrim(cPafMD5))			
				cPafMd5 := T_TpAtuMD5( lPafMd5, cAlias , lAbastPend)
			EndIf
		EndIf
		                                      
	    //Definir posição de cada item do Array
	    AAdd(aRet, {cTanque,;   //[01] Tanque
	    			cBomba,;		//[02] Bomba
	    			cBico,;		//[03] Bico
	    			cProduto,;		//[04] Tipo de Combustivel
	    			cEInicial,;	//[05] Encerrante inicial
	    			cEFinal,;		//[06] Encerrante final
	    			cHoraAbast,;	//[07] Hora do abastecimento
	    			cCodigo,;		//[08] Codigo(chave LEG)
	    			cDataAbast,;	//[09] Data do abastecimento
	    			cStatus,;		//[10] Status(AFERICAO, EMITIDO CF, EMITIDA NF, PENDENTE)
	    			cSerieCF,;		//[11] Serie do ECF quando emitido CF
	    			cDataCF,;		//[12] Data do ECF quando emitido CF
	    			cHoraCF,;		//[13] Hora do ECF quando emitido CF
	    			cCooCF,;		//[14] COO do ECF quando emitido CF
	    			cNumNF,;		//[15] Numero da Nota Fiscal Manual(Contigencia)
	    			cVolume,;		//[16] Volume em litros do abastecimento, com 3 casas decimais em separacao das casas
	    			cTotPa,;		//[17] Valor total do abastecimento
	    			cPrepli,;		//[18] Preco por litro
		    		cCodProd,;		//[19] Codigo do Produto vinculado ao Bico
		    		cLegNum,;		//[20] "P" Abastecimento Pendente, "PP" Pendente porém sendo registrado ou L1_NUM quando a venda concretizada
		    		cPafMd5 } )   //[21] Md5 do campo
		
		(cAlias)->(DbSkip())		
	EndDo
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
EndIf

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclAtuLegºAutor  ³Vendas CRM         º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza Status da Tabela LEG						    	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                     
Template Function TpPclAtuLeg(cCodigo,cLegNum)         
Local cPafMd5	:= ""
Local lRet		:= .F.
Local nRecno	:= 0	

DEFAULT cCodigo := ""
DEFAULT cLegNum := ""

LEG->(DbSetOrder(1))
                            
//Atualiza LEG_NUM, quando = 0(Zero) sinaliza que foi utilizado para Afericao
If LEG->(DbSeek( cFilAnt + cCodigo ))
	RecLock("LEG",.F.)
	nRecno := LEG->(Recno())
	Replace LEG->LEG_NUM With cLegNum
	LEG->(MsUnlock())
	
	If LEG->(FieldPos("LEG_PAFMD5")) > 0
		LEG->(DbGoto(nRecno))
		cPafMd5 := T_TpMD5LEG(.T.,"LEG",.F.)
		
		RecLock("LEG",.F.)
		Replace LEG->LEG_PAFMD5 With  cPafMd5
		LEG->(MsUnlock())
	EndIf
		
	lRet	:= .T.
EndIf
	
Return lRet 


/*                          
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclEncerºAutor  ³Vendas CRM          º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera Arquivo(Menu Fiscal/PAF-ECF) controle de Encerrante	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclEncer(dDataIni,dDataFim,cFile)
Local nX			:= 0         		//Controle do looping
Local cPath		:= ""				//Path padrao para o PAF-ECF
Local aAbaste 	:= {}				//Array com dados de abastecimentos
Local aRet			:= ""				//Retorno de função da retaguarda
Local nTotAbast	:= 0				//Qtde de Registros Tipo C2
Local cConteudo	:= ""				//Conteudo da linha que sera armazenada no arquivo
Local nHandle		:= 0				//Handle do arquivo
Local cCombustivel:= ""
Local cPafMd5		:= ""
Local cRazaoSoc	:= ""
Local lRet			:= .T.				//Retorno da function
Local lHomolPaf	:= FindFunction("LjHomolPaf") .AND. LjHomolPaf()

DEFAULT dDataIni	:= CTOD("")
DEFAULT dDataFim	:= CTOD("")    
DEFAULT cFile		:= "" 

//Realiza Pesquisa RPC trazendo abastecimentos realizados no periodo
aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.F.,Nil,dDataIni,dDataFim)    

//Trata retorno da pesquisa
If !TpPclRetOk(aAbaste)
	lRet := .F.
EndIf

cRazaoSoc := PADR( SM0->M0_NOMECOM, 50 ) // Razao Social

If	lHomolPaf
	//pesquisa na retaguarda e verifica se foi incluido/deletado registro direto no banco - TESTE HOMOLOGACAO BLOCO VII
	aRet := FR271CMyCall("T_TpSumAb",{"LEG","LEF"},xFilial("LEG"))
	
	If (ValType( aRet ) == "A") .AND. (Len(aRet) > 0) .AND. (aRet[1] == "OK")
		If aRet[2]
			cRazaoSoc := StrTran( PADR( SM0->M0_NOMECOM, 50 ) , " " , "?" ) // Razao Social
		EndIf
	EndIf
EndIf
	
//Gera arquivo no padrão PAF-ECF
If lRet .AND. LjxGerPath(@cPath)
	
	cFile := LjxGerFile( "C" )

	nHandle := FCREATE( cPath + cFile, FC_NORMAL )
	
	If nHandle < 0
		MsgStop(STR0024 + cPath + cFile) //"Erro ao criar arquivo: "
		Return .F.
	EndIf
                   
	//REGISTRO TIPO C1 - IDENTIFICAÇÃO DO ESTABELECIMENTO USUÁRIO DO PAF-ECF
	cConteudo := "C1"
	cConteudo += PADL( SM0->M0_CGC, 14 ) // CNPJ
	cConteudo += PADR( SM0->M0_INSC, 14 ) // Incricao Estadual
	cConteudo += PADR( SM0->M0_INSCM, 14 ) // Incricao Municipal
	cConteudo += cRazaoSoc // Razao Social	
	cConteudo += CHR(13)+CHR(10)
	
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
    
	//REGISTRO TIPO C2 - CONTROLE DE ABASTECIMENTOS E ENCERRANTES
	For nX := 1 to Len(aAbaste)	       
		nTotAbast++
		
		cConteudo := "C2"											//Tipo de registro
		cConteudo += PADL( SM0->M0_CGC, 14 )						//CNPJ do estabelecimento usuário do PAF-ECF
		cConteudo += PADR( aAbaste[nX][08], 20 )					//ID do abastecimento
		cConteudo += PADR( aAbaste[nX][01], 03 )					//Tanque
		cConteudo += PADR( aAbaste[nX][02], 03 )					//Bomba
		cConteudo += PADR( aAbaste[nX][03], 03 )					//Bico
		
		cPafMD5 := T_TpMD5LEG(.F.,"",.F.,aAbaste[nX])
		
		If !lHomolPaf .OR. (AllTrim(Upper(aAbaste[nX][21])) == AllTrim(Upper(cPafMd5)))
			cCombustivel := PADR( aAbaste[nX][04], 20 )
		Else
			cCombustivel := StrTran( PADR( aAbaste[nX][04], 20 ) , " " , "?" )
		EndIf
		
		cConteudo += 	cCombustivel									//Tipo do Combustível
		cConteudo += PADR( aAbaste[nX][09], 08 )					//Data do abastecimento						
		cConteudo += PADR( StrTran(aAbaste[nX][07],":"),06, "0" )//Hora do abastecimento		
		cConteudo += PADL( aAbaste[nX][05],15, "0" )				//Encerrante Inicial
		cConteudo += PADL( aAbaste[nX][06],15, "0" )				//Encerrante Final
		cConteudo += PADR( aAbaste[nX][10], 10 )					//Status do Abastecimento
		cConteudo += PADR( aAbaste[nX][11], 20 )					//Serie do ECF
		cConteudo += PADR( aAbaste[nX][12], 08 )					//Data do movimento impressa no cabeçalho do Cupom Fiscal 
		cConteudo += IIf(Empty(aAbaste[nX][13]),PADR( aAbaste[nX][13],06, ""),PADR( StrTran(aAbaste[nX][13],":"), 06, "0" ))	//Hora do movimento impressa no cabeçalho do Cupom Fiscal, quando não for venda com Cupom, deverá estar com espacos em branco
		cConteudo += PADL( aAbaste[nX][14],06, "0" )				//COO
		cConteudo += PADL( aAbaste[nX][15],06, "0" )				//Nota Fiscal
		cConteudo += PADL( aAbaste[nX][16],10, "0" )				//Volume Abastecido			 
		cConteudo += CHR(13)+CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	Next nX

	cConteudo := "C9"
	cConteudo += PADL( SM0->M0_CGC, 14 )  		// CNPJ
	cConteudo += PADR( SM0->M0_INSC, 14 ) 		// Incricao Estadual
	cConteudo += PADL( StrZero(nTotAbast,6,0), 6) // Total de Registros
	cConteudo += CHR(13)+CHR(10)
	
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	FCLOSE( nHandle )
EndIf
	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclTotEncºAutor  ³Vendas CRM         º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio via ECF(Relatorio Gerencial)    	  º±±
±±º          ³totalizando por data, o volume(litros) dos abastecimentos   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclTotEnc(dDataAbast)
Local cQuery		:= ""			//Query para selecao de dados no banco de dados                  
Local lQuery		:= .F.			//Verifica a possibilidade  da utilizacao da query
Local lData			:= .F.         //verifica se a data está sendo utilizada na pesquisa
Local cAlias		:= "LEG"		//Alias utilizado para consulta dos dados na LEG
Local aRet			:= {}			//Array de Retorno Tanque,Bomba,Bico,
Local cTanque		:= ""			//Nº do Tanque onde estava armazenado o combustível abastecido
Local cBomba		:= ""           //Nº da Bomba abastecida pelo Tanque informado
Local cBico			:= ""			//Nº do Bico de Abastecimento da Bomba informada
Local cProduto		:= ""			//Tipo do Combustível abastecido pela Bomba/Bico informados
Local cEInicial		:= ""			//Valor do Encerrante capturado da bomba/bico informados ao iniciar o abastecimento.
Local cEFinal		:= ""			//Valor do Encerrante capturado da bomba/bico informados ao finalizar o abastecimento.
Local cVolume		:= ""			//Volume de combustível
Local nEnceIni	:= 0
Local nEnceFim	:= 0

DEFAULT dDataAbast	:= CTOD("") 	//Data dos  abastecimento

#IFDEF TOP  
	If TcSrvType() <> "AS/400"				
		lQuery := .T.	
	EndIf	
#ENDIF

If !Empty(dDataAbast)
	lData := .T.
EndIf

If lQuery            
	cAlias := "LEGTMP"

	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf

	cQuery	:= "SELECT LEG_CODBIA, Min(LEG_ENCLEF) LEG_ENCINI,Max(LEG_ENCLEF) LEG_ENCFIM, "
	cQuery	+= "LEI_TANQUE,LEI_BOMBA,LEI_BICO,LEI_DESCPR "		
	cQuery	+= "FROM " + RetSqlName("LEG") + " LEG "                                                           
	cQuery	+= "INNER JOIN " + RetSqlName("LEI") + " LEI ON LEG_CODBIA = LEI_BICO AND LEG_FILIAL = LEI_FILIAL "	
	cQuery	+= "WHERE LEG.D_E_L_E_T_ = '' AND LEI.D_E_L_E_T_ = '' AND LEG_FILIAL = '" + cFilAnt + "' "	                 	
	
	//Realiza Filtro por data, tem como base a data do Abastecimento
	If lData
		cQuery	+= "AND LEG_DATACO ='"+Dtos(dDataAbast)+"' "
	EndIf         
			                          	
	cQuery	+= "GROUP BY "
	cQuery	+= "LEG_CODBIA , "
	cQuery	+= "LEI_TANQUE,LEI_BOMBA,LEI_BICO,LEI_DESCPR "
				
	cQuery := ChangeQuery( cQuery )
	
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	DbGoTop()	                                 
	
	//Alimenta Array
	While !(cAlias)->(Eof()) 
		cTanque		:= (cAlias)->LEI_TANQUE
		cBomba		:= (cAlias)->LEI_BOMBA
		cBico		:= (cAlias)->LEI_BICO
		cProduto	:= (cAlias)->LEI_DESCPR		
		
		DbSelectArea("LEF")
		LEF->(DbSetOrder(2))
		If LEF->(MsSeek(cFilAnt+(cAlias)->LEI_BICO))
			nEnceFim	:= LEF->LEF_ENCER
		Else
	 		nEnceFim	:=	(cAlias)->LEG_ENCFIM
	 	EndIf

 		nEnceIni	:= 	(cAlias)->LEG_ENCINI
	 	
	 	cEInicial	:= Str( nEnceIni , , 3 )
	 	cEFinal	:= Str( nEnceFim , , 3 )
	 		
 		cVolume	:= Str( nEnceFim-nEnceIni , , 3)
 				                                                                         
	    //Definir posição de cada item do Array
	    AAdd(aRet, {cTanque,;   //[01] Tanque
	    			cBomba,;		//[02] Bomba
	    			cBico,;		//[03] Bico
	    			cProduto,;		//[04] Tipo de Combustivel
	    			cEInicial,;	//[05] Encerrante inicial
	    			cEFinal,;		//[06] Encerrante final
	    			cVolume})		//[07] Volume em litros dos abastecimentos
		(cAlias)->(DbSkip())  
	End	
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
EndIf

Return aRet
                                         

/*       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclRetOk ºAutor  ³Vendas CRM         º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Analisa Array de Retorno dos Abastecimentos           	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TpPclRetOk(aPesq)
Local lRet := .T.   
   
DEFAULT aPesq := Nil             //Default Nil para retornar erro se não for informado

If (ValType(aPesq) == "A") .AND. Len(aPesq) == 0 
	MsgStop(STR0025) //"Não foi localizado abastecimento Pendente"
	lRet := .F.     
ElseIf (aPesq == Nil) .OR. ((ValType(aPesq[1]) == "C") .AND. (aPesq[1] == "ERRO"))
	MsgStop(STR0026) //"Não foi possível realizar consulta RPC. Verifique as configurações/disponibilidade de conexão RPC com a Retaguarda"
	lRet := .F.	
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclPLeg		  ºAutor  ³Vendas Clientes º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de Pesquisa(RPC) de Abastecimentos Pendentes			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPclPLeg(oAbaste,aArray,oCodigo)
Local aTmpArray	:= {} //armazena conteudo default caso retorne vazio
Local aAbaste	:= {} //resultado padrão da pesquisa
Local lRet		:= .T.	
Local nX		:= 0 

Local cCodigo   := ""
Local cHora 	:= ""
Local cDesc		:= ""
Local cBomba	:= ""
Local cBico		:= ""
Local cLitros	:= ""
Local cTotal	:= ""
Local xRet
Local lPendEmUso	:= .F.

DEFAULT oAbaste 	:= Nil
DEFAULT aArray		:= {}
DEFAULT oCodigo		:= Nil
DEFAULT cCodigo		:= ""

aTmpArray	:= aClone(aArray) //armazena conteudo default caso retorne vazio
         
//Realiza Pesquisa RPC trazendo abastecimentos pendentes(LEG) para a Filial 
aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.T.)    

//Trata retorno da pesquisa
If !TpPclRetOk(aAbaste)
	lRet := .F.
EndIf
        
//Ponto de entrada para filtrar resultado
If lRet .AND. ExistBlock("LJTPLPCL01")
    xRet := ExecBlock("LJTPLPCL01", .F., .F., {aAbaste})
    If ValType(xRet) == "A" .AND. Len(xRet) > 0
		aAbaste := xRet         	  
	Else
		lRet := .F.
	EndIf
EndIf

//Formata Array para utilizar na pesquisa [01] = .F.,[02] = Codigo, [03] = Hora, [04] = Descricao/Produto, [05] = Bomba, [06] = Bico, [07] = Litros, [08] = Total
If lRet            
	aArray := {}
	For nX	:= 1 To Len(aAbaste)	

		cCodigo := AllTrim(aAbaste[nX][08])
		cHora 	:= AllTrim(aAbaste[nX][07])
		cDesc	:= AllTrim(aAbaste[nX][04])
		cBomba	:= AllTrim(aAbaste[nX][02])
		cBico	:= AllTrim(aAbaste[nX][03])
		cLitros	:= AllTrim(aAbaste[nX][16])
		cTotal	:= AllTrim(aAbaste[nX][17])
		
       	cTotal  := TRANSFORM(Val(cTotal)/100,'@E 999,999,999.99')   //Valor com 2 casas decimais         
      	cLitros	:= TRANSFORM(Val(cLitros)/1000,'@E 99,999,999.999')  //Qtde com 3 casas decimais
      	
      	lPendEmUso := If(AllTrim(aAbaste[nX][20]) == "PP",.T.,.F.)
      	      	       		
		AAdd(aArray, {	.F.		,cCodigo ,	cHora	,	cDesc	,	cBomba,;
						cBico	,cLitros ,	cTotal	,	lPendEmUso})	    	
	Next nX		  	
Else
	aArray	:= aClone(aTmpArray)
EndIf  

//Atualiza Array
oAbaste:aArray := aArray
oAbaste:Refresh()
oAbaste:Enable()           
oAbaste:SetFocus()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclClick	  ºAutor  ³Vendas Clientes º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de apoio a Tela de Pesquisa(TpPclImpLeg)				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclClick(oAbaste, aArray, oCodigo, cCodigo,oBtnOK)
                            
Local nPL2LegCod	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_LEGCOD"})	// Posicao do Codigo do Abastecimento
Local lRet			:= .T.
Local lHomolPaf		:= FindFunction("LjHomolPaf") .AND. LjHomolPaf()
Local nX			:= 0
Local nCont			:= 0

DEFAULT oAbaste := Nil
DEFAULT aArray	:= {}
DEFAULT oCodigo := Nil
DEFAULT oAbaste := Nil
DEFAULT cCodigo := ""
DEFAULT oBtnOK := Nil


If aArray[oAbaste:nAt,1]
	cCodigo := Space(TamSX3("LEG_CODIGO")[1])  
	aArray[oAbaste:nAt,1] := .F.
Else                    
	//Quando abastecimento em Uso, verifica se foi utilizado na venda atual e não permite selecionar caso sendo utilizado em outra venda, emite aviso mas permite continuar
	If aArray[oAbaste:nAt,9] .AND. Ascan(aCols,{|x| x[nPL2LegCod] == aArray[oAbaste:nAt,2]}) > 0
		MsgStop(STR0044) //"Abastecimento já registrado na venda Atual"
		lRet := .F.
	ElseIf aArray[oAbaste:nAt,9] .AND. !MsgYesNo(STR0045) //"Abastecimento registrado em outra venda não finalizada. Deseja continuar?"
		lRet := .F.		
	EndIf
	
	//Ajusta seleção de abastes por estado por motivo de layout do Cupom Fiscal
	If lRet
		If lHomolPaf 
			//Somente habilita um abastecimento
			For nX := 1 to Len(aArray)
				IF aArray[nX,1]
					aArray[nX,1] := .F.
					Exit
				EndIf			
				
				If Ascan(aCols,{|x| x[nPL2LegCod] == aArray[n,2]}) > 0
					MsgStop("Já existe um abastecimento registrado nesta venda. Importação nao será permitida")
					lRet	:= .F.
					Exit
				EndIf
			Next nX
		Else
			For nX := 1 to Len(aArray)			
				IF aArray[nX,1]
					nCont++
				EndIf
				
				If nCont == 2
					aArray[nX,1] := .F.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf
	                    
	If lRet
		aArray[oAbaste:nAt,1] := .T.
		cCodigo := aArray[oAbaste:nAt,2]
		oAbaste:Refresh()  	
	EndIf
	
	oBtnOK:SetFocus()
EndIf
oCodigo:Refresh()

Return Nil
    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclVaLeg	  ºAutor  ³Vendas Clientes º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida e insere registro de Abastecimento na venda			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TpPclVaLeg( oDlg, aArray )
Local aAbaste	:= {}		//Array com o item LEG
Local aItem		:= {}		//Array com o item de abastecimento, foi mantido o mesmo padrão utilizado nos Kit
Local lRet		:= .T. 
Local nX		:= 0 		//Controle de looping
Local nPosAbast := 0

DEFAULT oDlg    := Nil	
DEFAULT aArray	:= {}		//Array com todos abastecimentos pesquisados, primeira posicao sinalizar se foi selecionado
                                               
                                               
//Verifica se informou algum abastecimento
If aScan(aArray, {|x| x[1] == .T. } ) == 0
	MsgStop(STR0027) //"Necessário informar o abastecimento!"
	lRet := .F.
Else
	//Realiza consulta na retaguarda para certificar que o abastecimento selecionado continua disponivel
	aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.T., aArray)
	
	//Trata retorno da pesquisa
	If TpPclRetOk(aAbaste)
		//Verifica se todos os abastecimentos selecionados continuam disponíveis
		For nX := 1 To Len(aArray)
			If aArray[nX][1] 
				nPosAbast := aScan(aAbaste, {|x| x[8] == aArray[nX][2]})//Verifica se abastecimento selecionado esta na lista				
				If nPosAbast == 0 //Sinaliza que o abastecimento não esta mais disponível e cancela todo o processo
					MsgStop(STR0041 + AllTrim(aArray[nX][2]) + STR0042) //"Abastecimento Código:" ## " indisponível! Verifique se o abastecimento foi registrado em outro terminal."
					lRet := .F.
				ElseIf !aArray[nX][9] .AND. AllTrim(aAbaste[nPosAbast][20]) == "PP" //Sinaliza que o abastecimento esta sendo utilizado em outra venda, permite continuar
					lRet := MsgYesNo(STR0041 + AllTrim(aArray[nX][2]) + STR0043) //"Abastecimento Código:" ## " foi registrado em outra venda não finalizada. Deseja continuar?"
				EndIf			
			EndIf
		Next nX
	Else           
		lRet := .F.	
	EndIf   	
EndIf 

If lRet           
    //Adiciona o itens de abastecimento    	    
	For nX := 1 To Len(aAbaste)     
                   
		aItem := {} //Zera Array, LjAtuCols espera um item por vez
		
		Aadd(aItem,{ aAbaste[nX][19],; 				//01 Código do Produto
	    		     Val(aAbaste[nX][16])/1000,;	//02 Qtde/Litros com 3 casas
				     Val(aAbaste[nX][18])/1000,;	//03 Preço por Litro
				     Val(aAbaste[nX][17])/100,;		//04 Total a Pagar do abastecimento
					 aAbaste[nX][03],;				//05 Bico
					 aAbaste[nX][08],;				//06 Codigo(FK) Tabela Leg
					 aAbaste[nX][01];				//07 Local				 
	    		      })      
	    		      
	 	//Salva mensagem que será emitida no Cupom Fiscal	 	 	
		cMsgCupom += STR0002 + ":" + aAbaste[nX][2] + " " + STR0003 + ":" + aAbaste[nX][3] + " " + ; //"Bomba" "Bico" 
					 STR0004 + ":" + aAbaste[nX][5] + " " + STR0005 + ":" + aAbaste[nX][6] + cEOL //"EI" "EF"
					 	          					 
		//Rotina para atualização aCols
		LjAtuAcols(aItem)
		
	    //Atualiza total
		Lj7T_Total( 2, MaFisRet(nil, "NF_TOTAL") )
		
		//Sinaliza que abastecimento esta sendo registrado "PP" para gerar alerta se outro usuario tentar registrar
		FR271CMyCall("T_TpPclAtuLeg",{"LEG"},aAbaste[nX][08],"PP")
				
	Next nX          
	
	//Fecha janela de importacao de abastecimento
	If oDlg <> Nil	
	  	oDlg:End()
	EndIf 	     
EndIf

Return lRet

   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclAferir	  ºAutor  ³Vendas Clientes º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza Aferição de Abastecimento em Modo PAF-ECF			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclAferir( oDlg, aArray )
Local aAbaste	:= {}		//Array com o item LEG
Local lRet		:= .T.
Local aRet		:= {}
Local nX		:= 0 		//Controle de looping

DEFAULT oDlg    := Nil	
DEFAULT aArray	:= {}

//Verifica se informou algum abastecimento para realizar Aferição
If aScan(aArray, {|x| x[1] == .T. } ) == 0
	MsgStop(STR0028)  //"Necessário informar o abastecimento utilizado para Aferição!"
	lRet := .F.
EndIf

//Verifica acesso para aferição
If lRet .AND. !LJProFile(32)
	lRet := .F.
EndIf
                
If lRet              
	//Realiza consulta na retaguarda para certificar que o abastecimento selecionado continua disponivel
	aAbaste := FR271CMyCall("T_TpPclRpcLEG",{"LEG","LEI"},.T., aArray)
	
	//Trata retorno da pesquisa
	If !TpPclRetOk(aAbaste)
		lRet := .F.
	EndIf
	    
	//Pede confirmação e realiza processo de Aferição
	If lRet .AND. MsgYesNo(STR0029, STR0008) // "Deseja realizar Aferição do Abastecimento Código: " "Atenção"
	
		For nX := 1 To Len(aAbaste)     

		    aRet := FR271CMyCall("T_TpPclAtuLeg",{"LEG"},aAbaste[nX][08],"0")
		    
		    lRet := IIF((ValType(aRet[1]) == "L") .AND. aRet[1] == .T.,.T.,.F.)
		Next nX
		    
	  	oDlg:End()
	EndIf
EndIf
	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclImpLeg	  ºAutor  ³Vendas Clientes º Data ³  09/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de Pesquisa/Importar(RPC) Abastecimentos Pendentes		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TpPclImpLeg()
Local lRet		:= .T.  
Local lPesqPlaca:= .F.	//Retorno da função T_TpPclPLeg que a partir verifica se pesquisa placa do cliente
Local aArray 	:= {{.F.,"","","","","","","",.F.}}  
Local oSim		:= LoadBitmap(GetResources(), "BR_VERDE")
Local oNao		:= LoadBitmap(GetResources(), "BR_VERMELHO")
Local oEmUso	:= LoadBitmap(GetResources(), "BR_AMARELO")
Local oDlg      := Nil
Local oAbaste	:= Nil

Local oCodigo
Local nTamCod	:= TamSX3("LEG_CODIGO")[1]
Local cCodigo  	:= Space(TamSX3("LEG_CODIGO")[1])

Local oBtnPesq
Local oBtnOK   
Local oBtnAferir
Local oBtnLegen
Local cNumCaixa := xNumCaixa()									// Codigo do usuario ativo

Local nPL2Bico	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_BICO"})	// Posicao do Codigo do Abastecimento
Local nPAcol	:= 0
Local nPosProd	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})

       
//Valida existencia das functions de template
If nPL2Bico == 0
	MsgStop(STR0030) //"Não foi localizado o Campo: L2_BICO/LR_BICO. É necessário aplicar os procedimentos do Boletim do Template de Posto Off-Line"
	lRet := .F.	
EndIf

//Valida se inseriu linha em branco na tela da venda, evitando error.log
If Len(aCols) > 1 .AND. Empty( aCols[Len(aCols)][nPosProd] )       
	MsgAlert(STR0048) //"Tela de abastecimento não pode ser carregada. Existe um item sendo registrado, finalize ou remova a linha em branco.")
	lRet := .F.	
EndIf

If lRet                                                                                                                        	
	DEFINE MSDIALOG oDlg TITLE STR0032 FROM 0,0 TO 255,500 PIXEL //"Carregamento de Abastecimentos"
	          
	@00,02 To 21,44 Label "Código" Pixel of oDlg 
	                    
	@08,04 GET oCodigo VAR cCodigo SIZE 36,7 PIXEL PICTURE PesqPict("LEG","LEG_CODIGO") ;
	ON CHANGE If( !Empty(cCodigo),;
				( cCodigo := StrZero(Val(cCodigo),nTamCod),oCodigo:Refresh(),;
				  T_TpPclPLeg(@oAbaste, @aArray, @oDlg) ),.F.)
	
	DEFINE SBUTTON oBtnPesq FROM 06,50 PIXEL TYPE 14 ENABLE ONSTOP STR0033 ;  //"Atualizar"
		ACTION T_TpPclPLeg(@oAbaste, @aArray, @oDlg)
		
	DEFINE SBUTTON oBtnAferir FROM 06,200 PIXEL TYPE 11 ENABLE ONSTOP STR0034 ;  //"Aferição"
		ACTION 	T_TpPclAferir( @oDlg, aArray )
		
	@ 20,02 TO 128,246 LABEL STR0040 PIXEL	// "Relação de Abastecimento Pendente"    
	@ 27,04 LISTBOX oAbaste FIELDS HEADER "", STR0035, STR0036, STR0037, STR0002, STR0003, STR0007, STR0038, ""  FIELDSIZES 10,10,10,75,20,15,30,10 SIZE 240,87.5 PIXEL	//"Código", "Hora", "Descrição", "Bomba", "Bico", "Litros", "Vl.Total"

	oAbaste:SetArray(aArray)
	oAbaste:bLine := {|| { If(!aArray[oAbaste:nAt,1] .AND. aArray[oAbaste:nAt,9],oEmUso,If(aArray[oAbaste:nAt,1],oSim,oNao)),aArray[oAbaste:nAt,2],aArray[oAbaste:nAt,3],aArray[oAbaste:nAt,4],aArray[oAbaste:nAt,5],aArray[oAbaste:nAt,6],aArray[oAbaste:nAt,7],aArray[oAbaste:nAt,8]} }
	oAbaste:bLDblClick := {|| T_TpPclClick(@oAbaste,@aArray,@oCodigo,@cCodigo,@oBtnOK)}
	oAbaste:Disable()
	
	oCodigo:bLostFocus := {|| If(!Empty(cCodigo),oBtnOK:SetFocus(),Nil) }
	            
	DEFINE SBUTTON oBtnOK FROM 115,190 PIXEL TYPE 1 ENABLE ;
		ACTION IIf(TpPclVaLeg( @oDlg, aArray ),.T.,(LjMsgRun(STR0039,,{||T_TpPclPLeg(@oAbaste, @aArray)})))
	
	DEFINE SBUTTON FROM 115,220 PIXEL TYPE 2 ENABLE  ; 
		ACTION oDlg:End()
	
	oBtnLegen := TButton():New(116,5,'Legenda',oDlg,{||TpPclLegen()},30,10,,,,.T.) 

	oDlg:Activate(,,,.T.,,, LjMsgRun(STR0039,,{|| lPesqPlaca := T_TpPclPLeg(@oAbaste, @aArray)}))  //"Verificando Abastecimento Pendente..."
	
	//Efetua a busca da placa do cliente, caso a tabela LEH para este cliente esteja preenchida, no fonte TPLPCLFuncs
	If lPesqPlaca .AND. FindFunction("T_TpPclIncLEH")
		T_TpPclIncLEH(M->LQ_CLIENTE,M->LQ_LOJA)
	EndIf
EndIf
	
Return lRet                                  


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclLegen ºAutor  ³Vendas CRM         º Data ³  09/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda dos Status dos Abastecimentos			           	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TpPclLegen()
   
Local aLegenda := { {"BR_VERMELHO",	"Disponível para venda"},; 	//"Disponível para venda"
					{"BR_AMARELO",	"Registrado em venda não finalizada"},; 	//"Em Uso em outra venda"
					{"BR_VERDE",	"Selecionado para venda"}} 	//"Selecionado para venda"
					
BrwLegenda(STR0046,STR0047,aLegenda) 			//"Abastecimento"###"Legenda"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpPcCVRm ºAutor  ³Vendas CRM         º Data ³  21/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula volume de encerrante da bombas		           	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±º		     ³Requisito XXXV-1-c2										  º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPcCVRm(cBomba,cBico,dData)  
//Calculo : EF - EI - (VTACF - VTANF) - AFER - VESPEB
Local nEF   	:= 0 //representa o valor do encerrante final do período, correspondente ao do último abastecimento capturado da bomba antes da emissão da Redução Z a que se refere a alínea “c” (RZ atual em emissão)
Local nEI		:= 0 //representa o valor do encerrante inicial do período correspondente ao primeiro abastecimento capturado da bomba após a emissão da última Redução Z emitida (RZ anterior)
Local nVTACFNF	:= 0 //representa o Volume Total dos Abastecimentos efetuados pelo respectivo bico, no intervalo entre a última Redução Z emitida (RZ anterior) e a Redução Z a que se refere a alínea “c” (RZ atual em emissão), para os quais houve emissão de Cupom Fiscal e Nota Fiscal
Local nAFER		:= 0 //representa o volume usado, no intervalo entre a última Redução Z emitida (RZ anterior) e a Redução Z a que se refere a alínea “c” (RZ atual em emissão), para testes de aferição do bico/bomba
Local nVolFinal := 0 //Retorno da função contendo o volume final da bomba/bico
Local nVolLEGAnt:= 0 //valor do encerrante do dia anterior
Local nVolLEGIni:= 0 //valor do encerrante do dia anterior
Local nAferAnt	:= 0 //valor usado em aferição antes da RedZ
Local nAferIni  := 0 //valor usado em aferição depois da RedZ
Local nLtsPend		:= 0 //valor dos abastecimentos pendentes que serão cancelados
Local cFilLEG		:= "" //filial da tabela LEG
Local lLEG_ENCLEF := .F. //Verifica a existencia do campo LEG_ENCLEF
Local cIndice			:= ""
Local cDtRZAnte	:= ""
Local cDtRZAtu	:= ""

DEFAULT cBomba:= ""
DEFAULT cBico := ""


//Caso a tabela seja compartilhada, qdo PAF a LEG vem com a filial preenchida ou seja deve ser exclusiva
If LjNfPafEcf(SM0->M0_CGC)
	DbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	If SX2->(MsSeek("LEG")) 
		If SX2->X2_MODO == "E"
			cFilLEG := xFilial("LEG")
		Else
			cFilLEG := xFilial("LEF")
		EndIf
	EndIf
Else
	cFilLEG := xFilial("LEG")
EndIf

cDtRZAtu	:= dtos(dData)
cDtRZAnte	:= dtos(dData-1)

DbSelectArea("LEG")
LEG->(DbSetOrder(1))
cIndice := cFilLEG
If LEG->(DbSeek(cIndice))
	While !LEG->(Eof()) 
		//-Captura abastecimentos que ainda estão pendentes
		//-Verifica caso exista um abastecimento com data de maior que a data de pesquisa que vem do PDV
		If (AllTrim(LEG->LEG_NUM) == "P" .OR. AllTrim(LEG->LEG_NUM) == "PP") .OR. (LEG->LEG_DATACO > dData) 
			nLtsPend += Val(LEG->LEG_LITABA) / 1000
		EndIf
		
		LEG->(DbSkip())
	End
EndIf

//***********************************************************************
//O encerrante inicial será capturado da tabela LEF que é 
//atualizada toda vez que há um abaste
//Requisito XXXIV - Item 2-c1 e c2 - efetua a deleção de um registro da LEG
//***********************************************************************
DbSelectArea("LEF")
LEF->(DbSetOrder(2))
If LEF->(DbSeek(xFilial("LEF")+cBico))
	nEF		:=	LEF->LEF_ENCER - nLtsPend //Subtrai os abastecimentos pendentes pois pode haver algum e este não deve ser considerado remanescente
EndIf

//***********************************************************
//CALCULA VOLUME DO ENCERRANTE DA REDZ ANTERIOR E ENCERRANTE INICIAL
//***********************************************************
nEI := 0
nVolLEGAnt := 0
//Deve pegar as informações do dia/turno anterior para poder calcular corretamente os encerrantes atuais
lLEG_ENCLEF	:= (LEG->(FieldPos("LEG_ENCLEF")) > 0)
LEG->(DbSetOrder(3)) //Filial + Data + Cod Bico Ab
cIndice := cFilLEG + cDtRZAnte + cBico
If LEG->(DbSeek(cIndice))
	If lLEG_ENCLEF
		nEI 	  := LEG->LEG_ENCLEF
	Else
		nEI 	  := LEG->LEG_ENCERR
	EndIf	
	
	While !LEG->(Eof()) .AND. (LEG->(LEG_FILIAL+AllTrim(Dtos(LEG_DATACO))+AllTrim(LEG_CODBIA)) == cIndice)
		nVolLEGAnt += Val(LEG->LEG_LITABA) / 1000 
		LEG->(DbSkip())
	EndDo	 
EndIf

//***********************************************************
//CALCULA VOLUME DO ENCERRANTE DA REDZ ATUAL
//***********************************************************
nVolLEGIni := 0
LEG->(DbSetOrder(3)) //Filial + Data + Cod Bico
cIndice := cFilLEG +cDtRZAtu + cBico
If LEG->(DbSeek(cIndice))
	While !LEG->(Eof()) .AND. (LEG->(LEG_FILIAL+AllTrim(Dtos(LEG_DATACO))+AllTrim(LEG_CODBIA)) == cIndice)
		nVolLEGIni += Val(LEG->LEG_LITABA) / 1000 
		LEG->(DbSkip())
	EndDo
EndIf

nVTACFNF := nVolLEGIni - nVolLEGAnt //Refere-se ao volume de combustível e nao ao valor do encerrante

//***********************************************************
//CALCULA VOLUME DA AFERICAO DA REDZ ANTERIOR
//***********************************************************
nAferAnt	:=	0
nAferIni	:=	0
LEG->(DbSetOrder(3)) //Filial + Data + Cod Bico
cIndice := cFilLEG + cDtRZAnte + cBico
If LEG->(DbSeek(cIndice))
	While !LEG->(Eof()) .AND. (LEG->LEG_FILIAL+AllTrim(Dtos(LEG->LEG_DATACO))+AllTrim(LEG->LEG_CODBIA) == cIndice)
		If AllTrim(LEG->LEG_NUM) == "0"
			nAferAnt += Val(LEG->LEG_LITABA )/1000
		EndIf
		LEG->(DbSkip())
	EndDo
EndIf

//Buscar na Tabela LF1
DbSelectArea("LF1")
LF1->(DbSetOrder(4)) //LF1_FILIAL+LF1_BICO+DTOS(LF1_DATA)
cIndice := xFilial("LF1") + cBico + cDtRZAnte
If LF1->(DbSeek(cIndice))
	While !LF1->(Eof()) .AND. LF1->(LF1_FILIAL+LF1_BICO+DTOS(LF1_DATA)) == cIndice 
		nAferAnt	+= LF1->LF1_AFERIC
		LF1->(DbSkip())
	EndDo	
EndIf

//***********************************************************
//CALCULA VOLUME DA AFERICAO DA REDZ ATUAL
//***********************************************************
LEG->(DbSetOrder(3)) //Filial + Data + Cod Bico
cIndice := cFilLEG + cDtRZAtu + cBico
If LEG->(DbSeek(cIndice))
	While !LEG->(Eof()) .AND. (LEG->LEG_FILIAL+AllTrim(Dtos(LEG->LEG_DATACO))+AllTrim(LEG->LEG_CODBIA) == cIndice)
		If AllTrim(LEG->LEG_NUM) == "0"
			nAferIni += Val(LEG->LEG_LITABA )/1000
		EndIf
		LEG->(DbSkip())
	EndDo
EndIf

DbSelectArea("LF1")
LF1->(DbSetOrder(4)) //LF1_FILIAL+LF1_BICO+DTOS(LF1_DATA)
cIndice := xFilial("LF1") + cBico + cDtRZAtu
If LF1->(DbSeek(cIndice))
	While !LF1->(Eof()) .AND. LF1->(LF1_FILIAL+LF1_BICO+DTOS(LF1_DATA)) == cIndice 
		nAferAnt	+= LF1->LF1_AFERIC
		LF1->(DbSkip())
	EndDo	
EndIf

nAFER := nAferIni - nAferAnt

//VESPEB : Pesquisa da tabela LEJ - Manutenção de Bomba é feita no PDV

nVolFinal := nEF - nEI - nVTACFNF - nAFER

Return {"OK", nVolFinal}


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpPcVlSP ºAutor  ³Vendas CRM         º Data ³  21/02/13   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula valor de substituição da placa eletronica      	  	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±º		     ³Requisito XXXV-1-c2										  		º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPcVlSP( aAbaste )
Local nVESPEB	:= 0 //representa o valor da Variação do Encerrante em decorrência de Substituição da Placa Eletrônica da Bomba, previsto no item 3 do Requisito XXXVI-B
Local nX		:= 0
Local cIndAux	:= ""
Local cBomba	:= "" 
Local cBico 	:= ""
Local cTanque		:= ""
Local aRet			:= {}
Local aDadosImp	:= {}
Local cVolume		:= ""
Local cTotPa		:= ""
Local nRetCVRM		:= 0
Local nPosTanque	:=0
Local nPosBomba	:= 0
Local nPosBico		:= 0
Local cDtRedZAtu	:= ""
Local cDtAux		:= ""
Local dDtAbastes	:= CTOD("")

DbSelectArea("SFI")
SFI->(DbSetOrder(1))
SFI->(dbgobottom())
cDtRedZAtu	:= Dtos(SFI->FI_DTMOVTO)
dDtAbastes	:= SFI->FI_DTMOVTO

//Deve imprimir os remanescentes como cupom também para cada bomba e bico
For nX := 1 to Len(aAbaste)
	
	If Empty(cTanque) .AND. Empty(cBomba) .AND. Empty(cBico)
		cTanque:= AllTrim(aAbaste[nX][1])
		cBomba	:= AllTrim(aAbaste[nX][2])
		cBico	:= AllTrim(aAbaste[nX][3])
		
		Aadd( aDadosImp , {cTanque , cBomba, cBico , aAbaste[nX][4], aAbaste[nX][8], aAbaste[nX][18], aAbaste[nX][19] } )
	EndIf
	
	nPosTanque	:= ascan( aDadosImp , {|x| x[1] == AllTrim(aAbaste[nX][1]) } )
	nPosBomba	:= ascan( aDadosImp , {|x| x[2] == AllTrim(aAbaste[nX][2]) } )
	nPosBico	:= ascan( aDadosImp , {|x| x[3] == AllTrim(aAbaste[nX][3]) } )
	
	If  !((nPosTanque > 0) .AND. ( nPosBomba > 0 ) .AND. (nPosBico > 0))
		cTanque:= AllTrim(aAbaste[nX][1])
		cBomba	:= AllTrim(aAbaste[nX][2])
		cBico	:= AllTrim(aAbaste[nX][3])
		Aadd( aDadosImp , {cTanque , cBomba, cBico , aAbaste[nX][4], aAbaste[nX][8], aAbaste[nX][18], aAbaste[nX][19] } )
	EndIf	
Next nX

For nX := 1 to Len(aDadosImp)
 	   	
 	//Deve-se calcular o volume remanescente para cada bico/bomba
	nRetCVRM := FR271CMyCall("T_TpPcCVRm",{"LEI","LEF","LEG","LF1"},aDadosImp[nX][2],aDadosImp[nX][3], dDtAbastes )[2]
		
	DbSelectArea("LEJ")
	LEJ->(DbSetOrder(1)) //Filial + Bomba + Bico
	cIndAux := xFilial("LEJ") + cBomba + cBico
	
	If LEJ->(DbSeek( cIndAux ))		
		//Faz um while pois deve pegar o ultimo registro para a condicao
		While ( LEJ->(LEJ_FILIAL + LEJ_BOMBA + LEJ_BICO) == cIndAux) 
			If LEJ->LEJ_DTSUB == dDtAbastes
				nVESPEB := LEJ->LEJ_ENCFIM - LEJ->LEJ_ENCINI
			EndIf
			LEJ->(DbSkip())
		End
	Else
		nVESPEB	:= 0
	EndIf
	
	If !(ValType(nRetCVRM) == "N")
		nRetCVRM := 0
	EndIf
	
	nRetCVRM := nRetCVRM - nVESPEB
	
	If nRetCVRM > 0
		cVolume	:= StrZero(nRetCVRM*1000,6) //Qtde(Litros) com 3 casas decimais
		cTotPa		:= StrZero( ((Val(aDadosImp[nX][6])/1000) * nRetCVRM) * 100 , 6 )							
		
		//Definir posição de cada item do Array
	   	AAdd(aRet, {aDadosImp[nX][1],;   	//[01] Tanque
	    			aDadosImp[nX][2],;		//[02] Bomba
	    			aDadosImp[nX][3],;		//[03] Bico
	    			aDadosImp[nX][4],;		//[04] Tipo de Combustivel
	    			StrZero(0,15),;					//[05] Encerrante inicial
	    			StrZero(0,15),;		//[06] Encerrante final
	    			StrTran(Time(),":",""),;	//[07] Hora do abastecimento
	    			aDadosImp[nX][5],;		//[08] Codigo(chave LEG)
	    			Dtos(dDataBase),;	//[09] Data do abastecimento
	    			"",;		//[10] Status(AFERICAO, EMITIDO CF, EMITIDA NF, PENDENTE)
	    			"",;		//[11] Serie do ECF quando emitido CF
	    			"",;		//[12] Data do ECF quando emitido CF
	    			"",;		//[13] Hora do ECF quando emitido CF
	    			"",;		//[14] COO do ECF quando emitido CF
	    			"",;		//[15] Numero da Nota Fiscal Manual(Contigencia)
	    			cVolume,;				//[16] Volume em litros do abastecimento, com 3 casas decimais em separacao das casas
	    			cTotPa,;				//[17] Valor total do abastecimento
	    			aDadosImp[nX][6],;		//[18] Preco por litro
		    		aDadosImp[nX][7],;		//[19] Codigo do Produto vinculado ao Bico
		    		"REM"})		//[20] "REM" Abastecimento Remanescente , "P" Abastecimento Pendente, "PP" Pendente porém sendo registrado ou L1_NUM quando a venda concretizada
		cVolume:= ""
		cTotPa	:= ""				    		
	EndIf
Next nX	

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpAtuMD5 ºAutor  ³Vendas CRM         º Data ³  07/06/13   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza MD5 do campo LEG_PAFMD5 utilizado em processo de  	º±±
±±º				homologação														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpAtuMD5( lPafMd5 , cAlias , lAbastPend)
Local aArea	:=	(cAlias)->(GetArea())
Local cPafMd5	:=	""

If lPafMd5 //Valida a existencia do campo LEG_PAFMD5
	If Empty(AllTrim((cAlias)->LEG_PAFMD5))
		If !(Select("LEG") > 0)
			DbSelectArea("LEG")
		EndIf
			
		LEG->(DbSetOrder(1))
		If LEG->(MsSeek(xFilial("LEG")+(cAlias)->LEG_CODIGO))
				
			cPafMd5 :=	T_TpMD5LEG(.F.,cAlias, lAbastPend)				
			
			RecLock("LEG", .F.)
			
			If LEG->(FieldPos("LEG_TANQUE")) > 0
				REPLACE LEG->LEG_TANQUE WITH (cAlias)->LEI_TANQUE
			EndIf
	 		
	 		If LEG->(FieldPos("LEG_BOMBA")) > 0			
				REPLACE LEG->LEG_BOMBA  WITH (cAlias)->LEI_BOMBA
			EndIf
			
			REPLACE LEG_PAFMD5 WITH cPafMD5
			LEG->(MsUnlock())
		EndIf		
	EndIf
	
	RestArea(aArea)
EndIf

Return cPafMd5

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpMD5LEG ºAutor  ³Vendas CRM         º Data ³  07/06/13   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera MD5 do campo LEG_PAFMD5 									º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpMD5LEG(lPesqSL1,cAlias,lAbastPend,aCampos)
Local cPafMd5 := ""
Local cEncIni := ""
Local cEncFin := ""
Local cLitAba := ""
Local lRpcLeg := IsInCallStack("T_TpPclRpcLEG")
Local lLEGTANQUE	:= .F.
Local lLEGBOMBA	:= .F.
Local aArea	:= {}

DEFAULT lPesqSL1	:= .T.
DEFAULT cAlias		:= "LEG"
DEFAULT lAbastPend:= .F.
DEFAULT aCampos	:= {}

lLEGTANQUE	:= IIf( LEG->(FieldPos("LEG_TANQUE")) > 0 ,.T.,.F.)
lLEGBOMBA	:= IIf( LEG->(FieldPos("LEG_BOMBA")) > 0 ,.T.,.F.)

If Len(aCampos) > 0
	cPafMd5 := AllTrim(aCampos[01])			//Tanque
	cPafMd5 += AllTrim(aCampos[02])			//Bomba
	cPafMd5 += AllTrim(aCampos[03])			//Bico
	cPafMd5 += AllTrim(aCampos[05])			//Encerrante Inicial
	cPafMd5 += AllTrim(aCampos[06])			//Encerrante Final
	cPafMd5 += AllTrim(aCampos[20])			//Status do Abastecimento - LEG_NUM
	cPafMd5 += AllTrim(aCampos[11])			//Serie do ECF
	cPafMd5 += AllTrim(aCampos[14])			//COO
	
	If Empty(AllTrim(aCampos[16]))
		cEncFin := aCampos[06]
		cEncIni := aCampos[05]
		cLitAba := AllTrim(Str((Val(cEncFin)-Val(cEncIni))/1000)) //Qtde(Litros) com 3 casas decimais         
		cLitAba := TRANSFORM(Val(cLitAba),'@E 99999999.999' ) 
		cLitAba := StrTran(cLitAba,",",".")
		cPafMd5 += StrZero(Val(StrTran(cLitAba,".")),6)
	Else
		cPafMd5 += AllTrim(aCampos[16])			//Volume Abastecido
	EndIf
	
Else

	cEncFin := AllTrim(Str( (cAlias)->LEG_ENCLEF ))
	cLitAba := AllTrim(Str(Val((cAlias)->LEG_LITABA )/1000)) //Qtde(Litros) com 3 casas decimais         
	cLitAba := TRANSFORM(Val(cLitAba),'@E 99999999.999' ) 
	cLitAba := StrTran(cLitAba,",",".")

	//Calcula Enncerrante Inicial
	cEncIni := AllTrim(Str(Val(cEncFin) - Val(cLitAba)))
	
	//Formata Encerrante Inicial                             
	cEncIni	:= TRANSFORM(Val(cEncIni),'@E 99999999.999' )
	cEncIni	:= StrTran(cEncIni,".")
	cEncIni	:= StrTran(cEncIni,",")
	cEncIni	:= StrZero(Val(cEncIni),15)	

	//Formata Encerrante Final
	cEncFin		:= TRANSFORM(Val(cEncFin),'@E 99999999.999' )
	cEncFin		:= StrTran(cEncFin,".")
	cEncFin		:= StrTran(cEncFin,",")
	cEncFin		:= StrZero(Val(StrTran(cEncFin,".")),15)

	If lRpcLeg
		cPafMd5 := AllTrim((cAlias)->LEI_TANQUE)
		cPafMd5 += AllTrim((cAlias)->LEI_BOMBA)
	Else
		If lLEGTANQUE
			cPafMd5 := AllTrim((cAlias)->LEG_TANQUE)
		EndIf
		
		If lLEGBOMBA	
			cPafMd5 += AllTrim((cAlias)->LEG_BOMBA)
		EndIf
	EndIf
	cPafMd5 += AllTrim((cAlias)->LEG_CODBIA)
	cPafMd5 += cEncIni
	cPafMd5 += cEncFin
	cPafMd5 += AllTrim((cAlias)->LEG_NUM)
	
	If lPesqSL1
		aArea := SL1->(GetArea())
		DbSelectArea("SL1")
		SL1->(DbSetOrder(1)) //L1_FILIAL + L1_NUM
		If SL1->(DbSeek(xFilial("LEG")+(cAlias)->LEG_NUM))
			cPafMd5 += AllTrim(SL1->L1_SERPDV)
			cPafMd5 += AllTrim(SL1->L1_NUMCFIS)
		EndIf
		RestArea(aArea)
	ElseIf !lAbastPend .AND. lRpcLeg
		
		cPafMd5 += AllTrim((cAlias)->L1_SERPDV)
		cPafMd5 += AllTrim((cAlias)->L1_NUMCFIS)
		
	ElseIf !lPesqSL1 .AND. !lAbastPend //Neste caso a SL1 jah foi posicionada pela função que chamou
		
		cPafMd5 += AllTrim(SL1->L1_SERPDV)
		cPafMd5 += AllTrim(SL1->L1_NUMCFIS)
	EndIf
	
	cPafMd5 += StrZero(Val(StrTran(cLitAba,".")),6)
EndIf
cPafMd5 := MD5(cPafMd5,2)

Return cPafMd5

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpSumAb ºAutor  ³Vendas CRM         º Data ³  07/06/13   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma os abastecimentos para verificar se houve inclusão ou 	º±±
±±º 			deleção via banco de dados - TESTE BLOCO VII					º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpSumAb(cFilPDV)
Local aRet			:= {}
Local aItens		:= {}
Local cAliasLEG	:= "LEG"
Local cAliasLEF	:= "LEF"
Local cQuery		:= ""
Local nPos			:= 0
Local nTotalLEG	:= 0
Local nTotalLEF	:= 0
Local lQuery		:= .F.
Local lErro		:= .F. //Valida alteração no banco - TESTE HOMOLOGACAO PAF Bloco VII
Local lPafMd5		:= .F.
Local bExec		:= {||}

#IFDEF TOP  
	If TcSrvType() <> "AS/400"
		lQuery := .T.	
	EndIf	
#ENDIF

DbSelectArea("LEG")
lPafMd5 := IIF( LEG->(FieldPos("LEG_PAFMD5")) > 0 , .T. , .F.)

If lQuery
	
	cAliasLEG := "LEGTMP"
	
	If Select(cAliasLEG) > 0
		(cAliasLEG)->(DbCloseArea())
	EndIf
	 
	cQuery := " select "
	cQuery += " LEG_LITABA, LEG_FILIAL, LEG_CODBIA "
	If lPafMd5 
		cQuery += " ,LEG_PAFMD5 "
	EndIf	 
	cQuery += " from " + RetSQLName("LEG") + " as LEG , " + RetSQLName("LEF")
	cQuery += " where LEG_FILIAL = '" + cFilPDV + "' and LEG_CODBIA = LEF_BICO "
	cQuery += " and LEG.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery( cQuery )
	
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasLEG, .F., .T.)
	DbGoTop()
Else
	DbSelectArea("LEG")
	LEG->(DbSetOrder(1))
	LEG->(DbSeek(cFilPDV))
EndIf

aItens := {}
Aadd(aItens , { AllTrim((cAliasLEG)->LEG_CODBIA), 0 } )
While !(cAliasLEG)->(Eof()) .AND. (cAliasLEG)->LEG_FILIAL == cFilPDV
	
	//Se o campo estiver em branco foi incluido manualmente via banco de dados - TESTE HOMOLOGACAO BLOCO VII 
	If lPafMd5
		If Empty(AllTrim((cAliasLEG)->LEG_PAFMD5))
			lErro := .T.
			Exit
		EndIf
	EndIf
	
	nPos := Ascan(aItens,{|x| Alltrim(x[1]) == (cAliasLEG)->LEG_CODBIA }) 
	
	If nPos == 0 
		Aadd( aItens , {AllTrim((cAliasLEG)->LEG_CODBIA),(Val((cAliasLEG)->LEG_LITABA)/1000)} )
	Else
		aItens[nPos][2] += (Val((cAliasLEG)->LEG_LITABA)/1000)
	EndIf
	(cAliasLEG)->(DbSkip())
EndDo

//Valida se houve a deleção manual via banco de dados - TESTE HOMOLOGAÇÃO BLOCO VII
If !lErro .AND. (Len(aItens) > 0)
	If lQuery
		cAliasLEF := "LEFTMP"
		
		If Select(cAliasLEF) > 0
			(cAliasLEF)->(DbCloseArea())
		EndIf
		
		cQuery := " SELECT MAX(LEF_ENCER) as LEF_ENCER , LEF_BICO, LEF_FILIAL "
		cQuery += " FROM " + RetSQLName("LEF") 
		cQuery += " WHERE D_E_L_E_T_ = '' AND LEF_FILIAL = '" + cFilPDV + "'"
		cQuery += " AND LEF_BICO IN ( "
			
		For nPos:=1 to Len(aItens)
			cQuery += " '" + aItens[nPos][1] + "',"
		Next nPos++
		
		cQuery := Substr(cQuery,1,Len(cQuery)-1)
		cQuery += " ) "
		cQuery += " GROUP BY LEF_FILIAL,LEF_BICO "
		
		cQuery := ChangeQuery( cQuery )
		DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasLEF, .F., .T.)
		DbGoTop()
		bExec := {|| Iif((cAliasLEF)->LEF_FILIAL+(cAliasLEF)->LEF_BICO == cFilPdv+aItens[nPos][1] , .T.,.F.) }
	Else
		DbSelectArea("LEF")
		LEF->(DbSetOrder(2))
		LEF->(DbSeek(cFilPDV+aItens[1][1]))
		bExec := { || IIf( LEF->(DbSeek(cFilPDV+aItens[nPos][1])), .T., .F. )}
	EndIf
	
	For nPos:=1 to Len(aItens)
		While !(cAliasLEF)->(Eof()) .AND. Eval(bExec)
			If !(cAliasLEF)->LEF_ENCER == aItens[nPos][2]
				lErro := .T.
				Exit
			EndIf
			(cAliasLEF)->(DbSkip())
		EndDo
	Next nPos++
EndIf

If lQuery
	(cAliasLEG)->(DbCloseArea())
	
	If Select(cAliasLEF) > 0
		(cAliasLEF)->(dbclosearea())
	EndIf
EndIf

AAdd( aRet , "OK" )
AAdd( aRet , lErro )

Return aRet