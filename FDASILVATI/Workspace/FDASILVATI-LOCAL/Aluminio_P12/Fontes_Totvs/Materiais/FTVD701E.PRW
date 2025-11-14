#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJXFUNE.CH"

Static lCalcCab	:= .T.
Static lCenVenda := SuperGetMv("MV_LJCNVDA",,.F.)

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDRgrDescบAutor ณVendas CRM          บ Data ณ  27/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAvaliacao das regras de desconto para utilizacao na venda   บฑฑ
ฑฑบ          ณassistida e venda balcao                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Produto                                              บฑฑ
ฑฑบ          ณExpC2: Cliente                                              บฑฑ
ฑฑบ          ณExpC3: Loja                                                 บฑฑ
ฑฑบ          ณExpC4: Tabela                                               บฑฑ
ฑฑบ          ณExpN5: Faixa de desconto                                    บฑฑ
ฑฑบ          ณExpN6: Tipo de Desconto                                     บฑฑ
ฑฑบ          ณ       1 - Desconto por Item                                บฑฑ
ฑฑบ          ณ       2 - Desconto por Total                               บฑฑ
ฑฑบ          ณExpA7: Array contendo a seguinte estrutura :                บฑฑ
ฑฑบ          ณ       [n][1] : Codigo do produto                           บฑฑ
ฑฑบ          ณ       [n][2] : Grupo  do produto                           บฑฑ
ฑฑบ          ณ       [n][3] : Quantidade                                  บฑฑ
ฑฑบ          ณ       Devem ser passados tods os produtos e as suas Qtdes. บฑฑ
ฑฑบ          ณ       para ocalculo de descontos escalaveis.               บฑฑ
ฑฑบ          ณExpA8: Array contendo as regras que NAO devem ser considera-บฑฑ
ฑฑบ          ณ       das.                                                 บฑฑ
ฑฑณ          ณExpC9: Codigo da Regra de Desconto usada.	    			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpN1: Percentual de Desconto da Regra                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDRgrDesc(cProduto,cCliente,cLoja,cTabPreco,nFaixa,nTipo,aProds,aExc,cCodRegDe)

Local aArea	:= GetArea()
Local nDesc	:= 0   
Local nUnitario		:=0		//Valor unitario do item 
Local nPosUnit		:= aScan(aHeader,{|x| AllTrim(x[2]) == "LR_VRUNIT"   })  //posicao do campo UNITARIO

DEFAULT cCodRegDe := ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuando o desconto for por item, precisa do valor unitario ณ 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (nTipo == 1)
	nUnitario 	:= aCols[n][nPosUnit]
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNao serao consideradas as condicoes e formas de pagamento.ณ
//ณPor serem definidas somente no final do processo da venda ณ
//ณconcomitante, nos modulos SIGALOJA e SIGAFRT, estes       ณ
//ณcampos nao serao considerados nos criterios para aplicacaoณ
//ณdas Regras de Desconto.                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

nDesc := MaRgrDesc(cProduto,cCliente,cLoja,cTabPreco,nFaixa,/*cCondPg*/,/*cFormPg*/,nTipo,aProds,aExc, @cCodRegDe, nUnitario)

RestArea(aArea)

Return nDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLOJXFUNE  บAutor  ณMicrosiga           บ Data ณ  10/28/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FATA701                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVdescItem( cProduto , cCliente	, cLoja, nQuant,; 
					 cCodRegDe, nVlDesReg)
Local cBkReadV		:= ""								   			    	// Backup da variavel __ReadVar
Local nRegDesc		:= 0								  			     	// Valor do desconto calculado pela regra
Local nPosDesc		:= Ascan(aHeader,{|x| AllTrim((x[2]))=="LR_DESC"})  	// Posicao do percentual de desconto
Local lVAssConc	 	:= SuperGetMV("MV_LJVACC", ,.F.)				    	// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lRet			:= .F.												    // Indica se houve desconto atraves da regra 
Local cTabPreco		:= SuperGetMv("MV_TABPAD")	 						    // Parametro da tabela de preco padrao

DEFAULT nQuant      := 0    
DEFAULT cCodRegDe   := ""                                                   // Codigo da Regra de desconto usada        			
DEFAULT nVlDesReg   := 0                                             		// Valor de desconto consedido pela regra de desconto      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcula o desconto a partir da regra de descontos - ITENSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nRegDesc := FTVDRgrDesc(cProduto,cCliente,cLoja,cTabPreco,nQuant,1,/*aProds*/,/*aExc*/, @cCodRegDe) 
nVlDesReg:= nRegDesc

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe houver desconto, aciona a rotina FTVDVlItem() novamente,ณ
//ณpara executar o calculo do desconto, a partir do campo    ณ
//ณM->LR_DESC.                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nRegDesc > 0
	
	cBkReadV			:= __ReadVar
	__ReadVar			:= "M->LR_DESC"
	M->LR_DESC			:= nRegDesc
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNa venda concomitante, o valor de desconto deve ser ณ
	//ณregistrado apos a funcao FTVDVlItem().               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !lVAssConc
		aCols[n][nPosDesc]	:= nRegDesc
	Else
		aCols[n][nPosDesc]	:= 0
	EndIf
	
	FTVDVlItem(3,.T.)
	
	If lVAssConc
		aCols[n][nPosDesc]	:= nRegDesc
	EndIf
	
	__ReadVar	:= cBkReadV
	lRet		:= .T.  
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVdescCab บAutor  ณVendas CRM          บ Data ณ  10/28/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o desconto a partir da regra de descontos - TOTAL   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVdescCab(	cProduto, cCliente	, cLoja	, aCols	,;
					aHeader	, nFaixa	)

Local aProds		:= {}
Local nRegDesc		:= 0 
Local lRegDesc      := .F. 
Local nX			:= 0
Local nPosProd		:= aScan(aHeader,{|x| AllTrim(x[2]) == "LR_PRODUTO"})	// Posicao do codigo do produto
Local nPosQuant		:= aScan(aHeader,{|x| AllTrim(x[2]) == "LR_QUANT"})	// Posicao da Quantidade
Local nPosVlItem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "LR_VLRITEM"})	// Posicao do Valor do item
Local nVlrDesc		:= 0													// Valor de desconto no total da venda
Local nDescAcum		:= 0
Local nItem			:= 0
Local nPosArr		:= 0
Local cTabPreco		:= SuperGetMv("MV_TABPAD")	 							//parametro da tabela de preco padrao

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe o desconto no total foi ajustado manualmente, nao havera    ณ
//ณmais controle de desconto por regra nos totais para esta venda.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lCalcCab
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria lista de produtos da venda para a rotina de regra de ณ
//ณdescontos na estrutura:                                   ณ
//ณ{{cProduto,cGrupo,nQuantidade};                           ณ
//ณ{cProduto,cGrupo,nQuantidade}}                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aCols)
	If !aTail(aCols[nX])
		AAdd(aProds,{aCols[nX][nPosProd],;
					GetAdvFVal("SB1","B1_GRUPO",xFilial("SB1")+aCols[nX][nPosProd],1,""),;
					aCols[nX][nPosQuant]})
	EndIf
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se ha desconto para toda a venda e aplica-oณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aProds) > 0
	
	nRegDesc := FTVDRgrDesc(cProduto,cCliente,cLoja,cTabPreco,nFaixa,2,aProds,/*aExc*/)
	
	If nRegDesc > 0 .OR. (FTVDT_DscV(2) > 0 )

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAplica o descontoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FTVDVldDesc( Nil, nRegDesc)//nDescAcum )
                                                 
		lRegDesc := .T. 
	EndIf

EndIf

Return lRegDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVdescRstบAutor  ณVendas CRM          บ Data ณ  28/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReinicia as variaveis estaticas de controle das funcoes paraบฑฑ
ฑฑบ          ณmanipulacao de regras de desconto.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVdescRst()

lCalcCab	:= .T.

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVdescOff บAutor ณVendas CRM          บ Data ณ  28/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesabilita o calculo de descontos para o total da venda     บฑฑ
ฑฑบ          ณatraves das regras de desconto para a venda atual           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVdescOff()
lCalcCab	:= .F.
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDxeTPrecoบAutor|Vendas CRM			 บ Data ณ  30/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o preco de venda da tabela de precos padrao		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Produto                                              บฑฑ
ฑฑบ          ณExpC2: Codigo do Cliente                                    บฑฑ
ฑฑบ          ณExpC3: Codigo da Loja                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpN1: Valor de venda do produto encontrado na tabela       บฑฑ
ฑฑบUso       ณFATA701 e FRTA271                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FTVDxeTPreco(cProduto, cCliente, cLoja)

Local nRet 			:= 0							//variavel de retorno do preco
Local cTabPadrao    := SuperGetMv("MV_TABPAD")		//parametro da tabela de preco padrao

If lCenVenda	
	//considerada sempre a quantidade 1
	//retorna o valor convertido pela moeda da tabela de preco DA1
	//se nao encontrar tabela de preco, retorna valor do B0_PRN
	nRet := MaTabPrVen(	cTabPadrao,		cProduto,		1,				cCliente,; 
						cLoja,  		/*nMoeda*/, 	/*dDataVld*/,	/*nTipo*/,;
						/*lExec*/)
Else                                                      
	nRet := Posicione("SB0",1,xFilial("SB0")+cProduto,"SB0->B0_PRV"+FTVDDefTab())
EndIf
		
	
Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDxeValPreบAutor|Vendas CRM			 บ Data ณ  30/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se a tabela de preco existe e se o valor e maior	  บฑฑ
ฑฑบ          ณdo que zero.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Codigo da tabela de preco padrao                     บฑฑ
ฑฑบ          ณExpC2: Codigo do Produto                                    บฑฑ
ฑฑบ          ณExpC3: Codigo do Cliente                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1: Retorno logico para a validacao do preco             บฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDxeValPre(nPrecoTab, cProduto, cCliente, cLoja)

Local lRet 			:= .T.                  	// Variavel de retorno
Local aArea			:= GetArea()				// Armazena area atual (alias, order e recno)
Local aAreaDA0		:= {}						// Armazena area do DA0 (alias, order e recno)
Local cTabPadrao    := SuperGetMv("MV_TABPAD")	// Parametro da tabela de preco padrao

DEFAULT nPrecoTab 	:= 0						// Valor default
DEFAULT cProduto    := ""
DEFAULT cCliente	:= SuperGetMV("MV_CLIPAD")		
DEFAULT cLoja		:= SuperGetMV("MV_LOJAPAD")		            	

If lCenVenda

	aAreaDA0 := DA0->(GetArea())
	
	DbSelectArea("DA0")
	DbSetOrder(1)//DA0_FILIAL+DA0_CODTAB

	If DbSeek(xFilial("DA0")+cTabPadrao)          	

		nPrecoTab := FTVDxeTPreco (cProduto, cCliente, cLoja)	
	
		If nPrecoTab == 0  .And. !Empty(cProduto) 
			//"Pre็o do produto zerado ou nใo cadastrado na tabela de pre็os: "
			MsgAlert(STR0007 + cTabPadrao)
			lRet := .F.
		EndIf
	
		If nPrecoTab == 0 .AND. nModulo == 23
			DbSelectArea("SBI")
			DbSetOrder(1)
			If DbSeek(xFilial("SBI")+cProduto)
				nPrecoTab := SBI->BI_PRV
			EndIf
		EndIf  
		
	Else
		MsgAlert(STR0001) //"Tabela de preco invalida no parametro MV_TABPAD"
		lRet := .F.
    EndIf  
    
	RestArea(aAreaDA0)	

Else            
	If nModulo <> 23 .AND. !IsInCallStack("Crd240Criterio")
		DbSelectArea( "SB0" )
		DbSetOrder( 1 )
		
		If SB0->(FieldPos("B0_PRV" + FTVDDefTab())) > 0		
			nPrecoTab := FTVDxeTPreco(cProduto, cCliente, cLoja) 
		Else         
			MsgAlert(STR0001) //"Tabela de preco invalida no parametro MV_TABPAD"
			lRet := .F.
		EndIf
			
		If lRet				
			If !(DbSeek( xFilial("SB0") + cProduto) )
				Help( " ", 1, "NOPRECO" )
				lRet := .F.
		        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		        //ณValida para alguns estados se aceita produto sem precoณ
		        //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Else
				If LjAnalisaLeg(2)[1] .AND. lRet .AND. &("SB0->B0_PRV"+ FTVDDefTab()) == 0 
				    LjMsgLeg(LjAnalisaLeg(2))	   
				    lRet := .F.
				EndIf
			EndIf
		EndIf
	Else
		DbSelectArea("SBI")
		DbSetOrder(1)
		If DbSeek(xFilial("SBI")+cProduto)
			nPrecoTab := SBI->BI_PRV
		EndIf
	EndIf
EndIf

RestArea(aArea)
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVDxeRBonusบAutor ณVendas CRM          บ Data ณ  05/11/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEncapsulamento da funcao de regra de descontos do cenario deบฑฑ
ฑฑบ          ณvendas                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1: aCols da GetDados                                    บฑฑ
ฑฑบ          ณExpA2: [1] Posicao do codigo do produto                     บฑฑ
ฑฑบ          ณ       [2] Posicao da Quantidade                            บฑฑ
ฑฑบ          ณ       [3] Posicao da TES                                   บฑฑ
ฑฑบ          ณExpC3: Cliente                                              บฑฑ
ฑฑบ          ณExpC4: Loja                                                 บฑฑ
ฑฑบ          ณExpC5: Tabela                                               บฑฑ
ฑฑบ          ณExpC6: Condicao de Pagamento                                บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบRetorno   ณExpA1: Array com a seguinte estrutura:                      บฑฑ 
ฑฑบ          ณ       [1] Codigo do Produto                                บฑฑ 
ฑฑบ          ณ       [2] Quantidade                                       บฑฑ 
ฑฑบ          ณ       [3] TES                                              บฑฑ 
ฑฑบ          ณ       [4] Regra aplicada                                   บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบUso       ณSIGALOJA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDxeRBonus(aPar1,aPar2,cCliente,cLoja,cTabPreco,cCondPg)

Local aArea	:= GetArea()
Local aRet	:= {}

aRet := FtRgrBonus(aPar1,aPar2,cCliente,cLoja,cTabPreco,cCondPg,/*cFormPg*/,/*aRecACQ*/)

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVDTelaBonบAutor  ณVendas CRM          บ Data ณ  18/11/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApresenta a tela com os produtos bonificados para conferen- บฑฑ
ฑฑบ          ณcia do caixa.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1: Lista dos produtos bonificados                       บฑฑ
ฑฑบ          ณ       1 - Codigo do produto                                บฑฑ
ฑฑบ          ณ       2 - Descricao do produto                             บฑฑ
ฑฑบ          ณ       3 - Quantidade bonificada                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDTelaBon(aBonus)

Local aArea		:= GetArea()				// Armazena o posicionamento atual do alias corrente
Local aAreaPRD	:= {}						// Armazena o posicionamento atual do alias de produtos
Local aLbx 		:= {}						// Array associado ao ListBox
Local nX		:= 0						// Auxiliar de Loop
Local cFilPRD	:= ""						// Codigo da filial corrente
Local cCpoDesc	:= ""						// Nome do campo que contem a descricao
Local cAliasPRD	:= ""						// Alias da tabela de produtos
Local oDlg		:= Nil						// Objeto da tela
Local oLbx		:= Nil						// Objeto do ListBox
Local oOk 		:= Nil						// Objeto do botao OK
Local oFont1	:= Nil						// Objeto da fonte do dialog

If Len(aBonus) == 0
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine qual tabela contem dados do produto de acordo comณ
//ณo modulo utilizado                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nModulo == 23
	cAliasPRD	:= "SBI"
	cCpoDesc	:= "BI_DESC"
Else
	cAliasPRD	:= "SB1"
	cCpoDesc	:= "B1_DESC"
EndIf

aAreaPRD	:= (cAliasPRD)->(GetArea())
cFilPRD		:= xFilial(cAliasPRD)

(cAliasPRD)->(DbSetOrder(1))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a lista de produtos exibidosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aBonus)
	(cAliasPRD)->(DbSeek(cFilPRD+aBonus[nX][1]))
	Aadd(aLbx,{	AllTrim(aBonus[nX][1]),;
				AllTrim(Capital((cAliasPRD)->&(cCpoDesc))),;
				Transform(aBonus[nX][2],X3Picture('L2_QUANT'))})
Next nX	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao da interfaceณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE FONT oFont1 NAME "Arial" SIZE 10,17 BOLD

DEFINE MSDIALOG oDlg TITLE STR0002 FROM 0,0 TO 328,386 PIXEL //"Bonifica็ใo"

	@ 004,004 Say STR0003 Size 179,012 COLOR CLR_BLUE PIXEL OF oDlg FONT oFont1	//"Produtos bonificados para esta venda:"

	@ 017,004 TO 147,191 LABEL "" PIXEL OF oDlg

	@ 025,009 ListBox oLbx Fields HEADER STR0004,STR0005,STR0006 COLSIZES 25,25,15 Size 177,115 Of oDlg Pixel //"Produto"###"Descri็ใo"###"Quantidade"

	oLbx:SetArray(aLbx)
	oLbx:bLine	:= {||{	aLbx[oLbx:nAT,01],;
						aLbx[oLbx:nAT,02],;
						aLbx[oLbx:nAT,03]}}

	DEFINE SBUTTON oOk FROM 150,164 TYPE 1 Action(oDlg:End()) ENABLE OF oDlg
	oOk:SetFocus()

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aAreaPRD)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVDOpcDescบAutor  ณVendas CRM          บ Data ณ  27/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o caixa pode conceder descontos quando o cenarioบฑฑ
ฑฑบ          ณde vendas esta ativo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDOpcDesc(cCaixa)

Local lRet		:= .T.
Local aArea		:= GetArea()
Local aAreaSLF	:= SLF->(GetArea())

DEFAULT cCaixa := xNumCaixa()

If lCenVenda .AND. SLF->(FieldPos("LF_OPCDESC")) > 0

	DbSelectArea("SLF")
	DbSetOrder(1) //LF_FILIAL+LF_COD  
	
	If DbSeek(xFilial("SLF")+cCaixa)
		lRet := SLF->LF_OPCDESC <> 1 
	EndIf

EndIf

RestArea(aAreaSLF)
RestArea(aArea)

Return lRet
                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVDXEMoeda บAutor  ณVendas CRM         บ Data ณ  27/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega a moeda 											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//
Function FTVDXEMoeda(cProduto, nQtde, cCliente, cLoja)
Local nRet 		:=  1

	If lCenVenda	                
		//nRet	:= DA1->DA1_MOEDA		
	Else
		nRet	:=	Max(&("SB0->B0_MOEDA" + FTVDDefTab()),1)
	EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVD7Bonus  บAutor  ณVendas CRM          บ Data ณ  05/11/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o processamento das regras de bonificacao do cena-  บฑฑ
ฑฑบ          ณrio de vendas                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVD7Bonus(nOpc,lTefPendCS,aTefBKPCS,aBonus)

Local aArea		:= GetArea()	   		 							// Armazena o posicionamento atual
Local nX		:= 0			   		 							// Auxiliar de loop 
Local aColsBon	:= {}					  							// aCols enviado a funcao de regra de descontos
Local aPosCpos	:= {1,2,3}											// Posicao dos campos codigo, quant. e TES no aColsBon
Local nPItem	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_ITEM"})	// Posicao do campo Item
Local nPProduto	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_PRODUTO"})	// Posicao do campo Codigo
Local nPQuant	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_QUANT"})	// Posicao do campo Quantidade
Local nPTotItem	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_VLRITEM"})	// Posicao do campo Total do item
Local nPTES		:= aScan(aHeaderDet,{|x|AllTrim(x[2])=="LR_TES"})	// Posicao do campo TES
Local nPos		:= 0												// Indice de pesquisa no aColsBon
Local cCondPg	:= M->LQ_CONDPG										// Condicao de pagamento utilizada
Local cTabPreco	:= cTabPad											// Tabela de precos utilizada
Local nTamItem	:= TamSX3("LR_ITEM")[1]								// Tamanho do campo LR_ITEM
Local cItem		:= StrZero(0,nTamItem)								// Item do aCols para controle dos novos itens
Local cCampo	:= ""												// Nome do campo do aCols
Local cBkReadVar:= __ReadVar										// Backup da variavel __ReadVar
Local nValDesc	:= 0												// Valor de desconto do item
Local cCond		:= ""												// Condicao de pagamento utilizada
Local cTesOri	:= ""												// TES original do produto
Local nAnt		:= N												// Armazena em qual linha a getdados estava posicionada
Local nValDscAnt:= FTVDT_DscV(2)									// Valor do desconto atual aplicado ao total da venda
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSintetiza os produtos validos em um acols simplificado para aณ
//ณrotina de regra de bonificacao                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aCols)
	If !aTail(aCols[nX]) .And. !Empty(aCols[nX][nPProduto])
		If (nPos:= aScan(aColsBon,{|x|x[1] == aCols[nX][nPProduto] .AND. x[3] == aColsDet[nX][nPTES]})) == 0
			AAdd(aColsBon,{aCols[nX][nPProduto],aCols[nX][nPQuant],aColsDet[nX][nPTES],.F.})
		Else
			aColsBon[nPos][2] += aCols[nX][nPQuant]
		EndIf
	EndIf
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessa a regra de bonificacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aColsBon) > 0
	aBonus	:= FTVDxeRBonus(aColsBon,aPosCpos,M->LQ_CLIENTE,M->LQ_LOJA,cTabPreco,cCondPg)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao houver bonus, aborta o processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aBonus) == 0
	RestArea(aArea)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica qual o maior item da vendaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aCols)
	If aCols[nX][nPItem] > cItem
		cItem := aCols[nX][nPItem]
	EndIf
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ'Clona' uma linha em branco do aCols, limpando seus valores.   ณ
//ณEsta linha sera usada para referencia ao adicionar novos itens.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLinRef	:= aClone(aCols[1])

For nX := 1 to Len(aHeader)  

	cCampo	:= AllTrim(aHeader[nX][2])
	
	If !(cCampo $ "L2_REC_WT/L2_ALI_WT")
		aLinRef[nX] := CriaVar(cCampo,.F.)
	ElseIf cCampo == "L2_ALI_WT"
		aLinRef[nX] := "SL2"
	ElseIf cCampo == "L2_REC_WT"
		aLinRef[nX] := 0
	EndIf      
	
Next nX

//Limpa a marca de linha deletada
aLinRef[Len(aHeader)+1] := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona os produtos bonificados na vendaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aBonus)

	cItem := Soma1(cItem)
	
	AAdd(aCols,aClone(aLinRef)) 
	
	N := Len(aCols)     
	
	oGetVA:oBrowse:nAt := N
	oGetVA:oBrowse:Refresh()
	
	aCols[N][nPItem]	:= cItem

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProcessa a acao de digitacao do campo quantidadeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCols[N][nPQuant]	:= aBonus[nX][2]
	M->LR_QUANT			:= aBonus[nX][2]
	__ReadVar			:= "M->LR_QUANT" 
	
	FTVDVlItem( 1 , .T. )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProcessa a acao de digitacao do campo quantidadeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	aCols[N][nPProduto]	:= aBonus[nX][1]	
	M->LR_PRODUTO		:= aBonus[nX][1]
	__ReadVar			:= "M->LR_PRODUTO" 
	
	FTVDProd(,.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAjusta a TES do produtoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTesOri	:= aColsDet[n][nPTES]

	FTVDAltTes(aBonus[nX][3], @lTefPendCS, @aTefBKPCS)

	If cPaisLoc <> "BRA" .AND. cTesOri <> aColsDet[n][nPTES]
		FTVDRecalImp(n,2,"IT_TES",Nil,cTesOri)
	EndIf
	
	//Tratar totalizacao para desconto no total
	nValDesc	+= aCols[N][nPTotItem]

Next nX

oGetVA:oBrowse:Refresh()

If nValDesc > 0
	FTVDVldDesc( Nil, Nil, nValDesc + nValDscAnt )
EndIf

__ReadVar	:= cBkReadVar 

N := nAnt
oGetVa:oBrowse:nAt := N
oGetVa:oBrowse:Refresh()

RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FTVDValCenVdบAutor ณVendas CRM          บ Data ณ  24/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao dos campos que nao sao necessarios para o   บฑฑ
ฑฑบ          ณmodulo de loja.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCENARIO DE VENDAS                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDValCenVd()  

Local cConteudo := " "

If nModulo == 12 .OR. nModulo  == 23
	cConteudo  := "V"
EndIf

DbSelectArea( "SX3" )
DbSetOrder( 2 )

Begin Transaction 

	DbSeek( "DA0_CONDPG" )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VISUAL With cConteudo
	MsUnlock()
		
	DbSeek( "ACO_CONDPG" )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VISUAL With cConteudo
	MsUnlock()
		
	DbSeek( "ACO_FORMPG" )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VISUAL With cConteudo
	MsUnlock()
	
	DbSeek( "ACQ_CONDPG" )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VISUAL With cConteudo
	MsUnlock()
	
	DbSeek( "ACQ_FORMPG" )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VISUAL With cConteudo
	MsUnlock()
                                                	
End Transaction 

Return Nil 
