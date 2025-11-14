#INCLUDE "RESTSTMG.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRstStMg   บAutor  ณMary C. Hergert     บ Data ณ  18/04/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua o calculo do valor da restituicao de ICMS ST de Minasบฑฑ
ฑฑบ          ณGerais.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpD1: Data inicial do processamento                        บฑฑ
ฑฑบ          ณExpD2: Data final do processamento                          บฑฑ
ฑฑบ          ณExpD2: Produto inicial a processar                          บฑฑ
ฑฑบ          ณExpD2: Produto final a processar                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMatr974 e SintegMG                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RstStMg(dDataFech,dDataIni,dDataFim,cProdIni,cProdFim,cArqTmp)  

Local aResumo	:= {}
Local aEntrada	:= {}
Local aSaida	:= {}    
Local aNFsProc	:= {}    
Local aProcCod	:= {}
                            
Local cFilProd	:= ""
Local cAliasEst	:= ""
Local cTitulo	:= ""
Local cProblema	:= ""
Local cSolucao	:= ""   
Local cIndINV	:= ""   
Local cChave	:= ""

Local lRgEspSt	:= GetNewPar("MV_RGESPST",.F.)
Local lUsaSFT	:= AliasInDic("SFT") .And. SFT->(FieldPos("FT_RGESPST")) > 0
Local lRet		:= .T.

Local nX		:= 0
Local nEntrada	:= 0
Local nQtdeEnt 	:= 0
Local nICMSEnt	:= 0
Local nSTEnt	:= 0
Local nQtdeTot	:= 0
Local nSTTot	:= 0
Local nICMSTot	:= 0
Local nRestitui	:= 0
Local nCredita	:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSomente ira imprimir gerar as informacoes se utilizar o SFT.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lUsaSFT
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria o arquivo temporario com a apuracaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cArqTmp := RstMGTmp()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณO "Resumo Geral por Produto" sera emitido com base na FSEstInv, registros 88 do Sintegraณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aResumo := {"INV",""}                 
	
	Processa({|| FsEstInv(aResumo,1,.T.,.F.,dDataFech,.F.,.T.,.F.,"",aNFsProc,@aProcCod) }, STR0012) //"Verificando os produtos em estoque"

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria indice no arquivo temporario de estoqueณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("INV")
	cIndINV	:=	CriaTrab(Nil,.F.)
	cChave	:= "CODPRD"
	IndRegua ("INV",cIndINV,cChave,,,STR0003)  //"Criando ํndice para a tabela de inventแrio"
	INV->(DbGoTop())

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica as saidas para fora do estado do periodoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
	Processa({|| aSaida 	:= RstMGSai(dDataIni,dDataFim,@cFilProd,cProdIni,cProdFim) }, STR0013) //"Verificando as saํdas do perํodo"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se ocorreram entradas no periodo (mes do processamento)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Len(aSaida) > 0
		Processa({|| aEntrada := RstMGEnt(dDataIni,dDataFim,cFilProd,lRgEspSt) }, STR0014) //"Verificando as entradas do perํodo"
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o arquivo com as restituicoes do periodoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcRegua(Len(aSaida))
	INV->(dbSetOrder(1))
	INV->(dbGoTop())
	For nX := 1 to Len(aSaida)
	
		IncProc(STR0015) // "Verificando os valores a restituir"
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPosiciona a entrada do mes, se existirณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nQtdeEnt 	:= 0
		nICMSEnt	:= 0
		nSTEnt		:= 0
		nEntrada := aScan(aEntrada,{|x| Alltrim(x[1]) == Alltrim(aSaida[nX][01])})
		If nEntrada > 0
			nQtdeEnt 	:= aEntrada[nEntrada][02]
			nICMSEnt	:= aEntrada[nEntrada][03]
			nSTEnt		:= aEntrada[nEntrada][04]		
		Endif
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica o saldo de inventarioณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !INV->(dbSeek(aSaida[nX][01]))
			Loop
		Endif
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCalculando a restituicao - somente serao apresentados os produtos com direito a restituicaoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nQtdeTot	:= INV->QUANT + nQtdeEnt
		nSTTot		:= INV->ICMSRET + nSTEnt
		nICMSTot	:= INV->VALICMS + nICMSEnt
		nCredita	:= (nICMSTot / nQtdeTot) * aSaida[nX][02]
		nRestitui 	:= 0
		If nSTTot > nICMSTot
			nRestitui 	:= ((nSTTot - nICMSTot) / nQtdeTot) * aSaida[nX][02]
		Endif
	
		If nRestitui > 0 .Or. nCredita > 0
		
			RecLock("RST",.T.)
			
			RST->RST_COD		:= aSaida[nX][01]
			RST->RST_QTDEST		:= INV->QUANT
			RST->RST_STEST		:= INV->ICMSRET
			RST->RST_ICMEST		:= INV->VALICMS
			RST->RST_QTDENT		:= nQtdeEnt
			RST->RST_STENT		:= nSTEnt
			RST->RST_ICMSEN		:= nICMSEnt
			RST->RST_QTDSAI		:= aSaida[nX][02]
			RST->RST_STSAI		:= aSaida[nX][04]
			RST->RST_ICMSSA		:= aSaida[nX][03]
			RST->RST_QUANT		:= nQtdeTot
			RST->RST_VALST		:= nSTTot
			RST->RST_VALICM		:= nICMSTot
			RST->RST_RESTIT		:= nRestitui
			RST->RST_CREDIT		:= nCredita
		
			MsUnLock()
			
		Endif
	
	Next
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFecha as areas criadas para a funcao FsEstInvณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	FsEstInv(aResumo,2,,,dDataFech,.T.)
	Ferase (cIndINV+GetDBExtension())
	Ferase (cIndINV+OrdBagExt())

Else                  
	cTitulo 	:= STR0004 	//"Livro Fiscal por Item"
	cProblema	:= STR0005	//"A tabela de livro fiscal por item (SFT) nใo ้ utilizada pelo sistema ou "
	cProblema	+= STR0006	//"o campo FT_RGESTST nใo estแ criado. As movimenta็๕es para cแlculo dos "
	cProblema	+= STR0007	//"valores de restitui็ใo serใo verificadas atrav้s das escritura็๕es dos "
	cProblema	+= STR0008	//"itens das notas fiscais de entrada e de saํda em conjunto com o saldo em "
	cProblema	+= STR0009	//"estoque dos itens movimentados no perํodo."
	cSolucao	:= STR0010	//"Serแ necessแrio verificar a exist๊ncia da tabela SFT e do campo FT_RGESPST"
	cSolucao	+= STR0011	//"para prosseguir. Consulte a documenta็ใo t้cnica da rotina para maiores detalhes."		
	xMagHelpFis(cTitulo,cProblema,cSolucao)
	lRet := .F.
Endif
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRstMGTmp  บAutor  ณMary C. Hergert     บ Data ณ  18/04/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o temporario para gravacao da apuracao dos valores a   บฑฑ
ฑฑบ          ณrestituir.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRestSTMG                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RstMGTmp()

Local aStruRst 	:= {}

Local cArqRst	:= ""	

AADD(aStruRst,{"RST_COD",		"C",TamSx3("B1_COD")[01],0})
AADD(aStruRst,{"RST_QTDEST",	"N",14,2})
AADD(aStruRst,{"RST_STEST",		"N",17,2})
AADD(aStruRst,{"RST_ICMEST",	"N",17,2})
AADD(aStruRst,{"RST_QTDENT",	"N",14,2})
AADD(aStruRst,{"RST_STENT",		"N",17,2})
AADD(aStruRst,{"RST_ICMSEN",	"N",17,2})
AADD(aStruRst,{"RST_QTDSAI",	"N",14,2})
AADD(aStruRst,{"RST_STSAI",		"N",17,2})
AADD(aStruRst,{"RST_ICMSSA",	"N",17,2})
AADD(aStruRst,{"RST_QUANT",		"N",14,2})
AADD(aStruRst,{"RST_VALST",		"N",17,2})
AADD(aStruRst,{"RST_VALICM",	"N",17,2})
AADD(aStruRst,{"RST_RESTIT",	"N",17,2})
AADD(aStruRst,{"RST_CREDIT",	"N",17,2})

cArqRst	:=	CriaTrab(aStruRst)
dbUseArea(.T.,__LocalDriver,cArqRst,"RST")
IndRegua("RST",cArqRst,"RST_COD")
RST->(dbSetOrder(1))

Return(cArqRst)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRstMGSai  บAutor  ณMary C. Hergert     บ Data ณ  18/04/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica as saidas interestaduais ou com isencao ocorridas  บฑฑ
ฑฑบ          ณno mes para identificar o direito ao ressarcimento de ST    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpD1: Data incial para o processamento                     บฑฑ
ฑฑบ          ณExpD2: Data final para o processamento                      บฑฑ
ฑฑบ          ณExpC3: Expressao em codebase com os produtos a processar    บฑฑ
ฑฑบ          ณExpC4: Expressao em sql com os produtos a processar         บฑฑ
ฑฑบ          ณExpC5: Codigo do produto inicial a ser processado           บฑฑ
ฑฑบ          ณExpC6: Codigo do produto final a ser processado             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRestSTMG                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RstMGSai(dDataIni,dDataFim,cFilProd,cProdIni,cProdFim)

Local aCamposFT	:= {} 
Local aStruSFT	:= {}                    
Local aSaida	:= {}

Local cAliasSFT	:= "SFT"    
Local cCmpQry	:= ""

Local lQuery	:= .F.

Local nSaida	:= 0   
Local nX		:= 0

#IFDEF TOP                 
	Local cQuery	:= ""
#ELSE
	Local cArqInd	:= ""
	Local cChave	:= ""
	Local cFiltro 	:= ""
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSomente terao direito a restituicao do ICMS ST pago, as saidas          ณ
//ณinterestaduais e as saidas isentas.                                     ณ
//ณRICMS MG - 2002 - Cap. III (Subst. Tributaria) - Subse็ใo IV - Artigo 22ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SFT")
dbSetOrder(1)

#IFDEF TOP
  
    If TcSrvType()<>"AS/400"
    
   	    aAdd(aCamposFT,"FT_PRODUTO")
   	    aAdd(aCamposFT,"FT_VALICM")
   	    aAdd(aCamposFT,"FT_QUANT")
   	    aAdd(aCamposFT,"FT_ICMSRET")
   	    aAdd(aCamposFT,"FT_TIPO")
   	    
    	aStruSFT  := SFT->(RestMGStr(aCamposFT,@cCmpQry))
    	(cAliasSFT)->(dbCloseArea())

		lQuery    := .T.
		cAliasSFT := GetNextAlias()
		
		cQuery := "SELECT "
		cQuery += cCmpQry
		cQuery += "FROM " + RetSqlName("SFT") + " SFT "
		cQuery += "WHERE "
		cQuery += "FT_FILIAL = '" + xFilial("SFT") + "' AND "
		cQuery += "FT_ENTRADA >= '" + Dtos(dDataIni) + "' AND "
		cQuery += "FT_ENTRADA <= '" + Dtos(dDataFim) + "' AND "
		cQuery += "((FT_CFOP >= '6' AND FT_CFOP < '7') OR FT_ISENICM > 0) AND "
		cQuery += "FT_DTCANC = '' AND "	
		cQuery += "FT_PRODUTO >= '" + cProdIni + "' AND "	
		cQuery += "FT_PRODUTO <= '" + cProdFim + "' AND "
		cQuery += "SFT.D_E_L_E_T_ = ' ' "
	   	cQuery += "ORDER BY " + SqlOrder(SFT->(IndexKey()))
	
	    cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFT,.T.,.T.)
	
		For nX := 1 To len(aStruSFT)
			If aStruSFT[nX][2] <> "C" 
				TcSetField(cAliasSFT,aStruSFT[nX][1],aStruSFT[nX][2],aStruSFT[nX][3],aStruSFT[nX][4])
			EndIf
		Next nX
	
		dbSelectArea(cAliasSFT)
			
	Else

#ENDIF
		cArqInd	:=	CriaTrab(NIL,.F.)
		cChave	:=	SFT->(IndexKey())

		cFiltro += 'FT_FILIAL == "' + xFilial("SFT") + '" .AND. '
		cFiltro += 'FT_ENTRADA >= "' + Dtos(dDataIni) + '" .AND. '
		cFiltro += 'FT_ENTRADA <= "' + Dtos(dDataFim) + '" .AND. '
		cFiltro += '(LEFT(FT_CFOP,1) == "6" .OR. FT_ISENICM > 0) .AND. "
		cFiltro += 'EMPTY(FT_DTCANC) .AND. '	
		cFiltro += 'FT_PRODUTO >= "' + cProdIni + "' .AND. '	
		cFiltro += 'FT_PRODUTO <= "' + cProdFim + "''

		IndRegua(cAliasSFT,cArqInd,cChave,,cFiltro,STR0001)  //"Selecionando registros - saํdas do perํodo"
		
		#IFNDEF TOP
			DbSetIndex(cArqInd+OrdBagExt())
		#ENDIF  
		              
		(cAliasSFT)->(dbGotop())

#IFDEF TOP
	Endif    
#ENDIF

ProcRegua(LastRec())

Do While !(cAliasSFT)->(Eof())

	IncProc()
	
	nSaida := aScan(aSaida,{|x| Alltrim(x[1]) == Alltrim((cAliasSFT)->FT_PRODUTO)})
	If nSaida == 0
		aAdd(aSaida,{	(cAliasSFT)->FT_PRODUTO,;          
						Iif((cAliasSFT)->FT_TIPO$("P/I/C"),0,(cAliasSFT)->FT_QUANT),;
						(cAliasSFT)->FT_VALICM,;
						(cAliasSFT)->FT_ICMSRET} )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta as expressoes com os produtos que tiveram saida no periodoณ
		//ณpara efetuar a query ou o filtro das entradas.                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Empty(cFilProd)
			cFilProd 	+= "'" + Alltrim((cAliasSFT)->FT_PRODUTO) + "'" 
		Else
			cFilProd 	+= ",'" + Alltrim((cAliasSFT)->FT_PRODUTO) + "'" 
		Endif

	Else
		// Complementos nao somam na quantidade vendida	
		If !(cAliasSFT)->FT_TIPO$("P/I/C")
			aSaida[nSaida][02] += (cAliasSFT)->FT_QUANT
		Endif
		aSaida[nSaida][03] += (cAliasSFT)->FT_VALICM 
		aSaida[nSaida][04] += (cAliasSFT)->FT_ICMSRET 
	Endif                 
	     
	(cAliasSFT)->(dbSkip())
Enddo               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFechando as areas criadas pela query e filtroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lQuery
	RetIndex("SFT")	
	dbClearFilter()	
	Ferase(cArqInd+OrdBagExt())
Else
	dbSelectArea(cAliasSFT)
	dbCloseArea()
Endif

Return(aSaida)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRstMGEnt  บAutor  ณMary C. Hergert     บ Data ณ  18/04/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica as entradas interestaduas do periodo com os        บฑฑ
ฑฑบ          ณprodutos que tiveram saidas interestauais ou isentas        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpD1: Data incial para o processamento                     บฑฑ
ฑฑบ          ณExpD2: Data final para o processamento                      บฑฑ
ฑฑบ          ณExpC3: Expressao em codebase com os produtos a processar    บฑฑ
ฑฑบ          ณExpC4: Expressao em sql com os produtos a processar         บฑฑ
ฑฑบ          ณExpL5: Se possui regime especial de ST                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRestSTMG                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RstMGEnt(dDataIni,dDataFim,cFilProd,lRgEspSt)

Local aCamposFT	:= {} 
Local aStruSFT	:= {}                    
Local aEntrada	:= {}

Local cAliasSFT	:= "SFT"
Local cCmpQry	:= ""

Local lQuery	:= .F.

Local nEntrada	:= 0 
Local nX		:= 0

#IFDEF TOP                 
	Local cQuery	:= ""
#ELSE
	Local cArqInd	:= ""
	Local cChave	:= ""
	Local cFiltro 	:= ""
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSomente terao direito a restituicao do ICMS ST pago, as saidas          ณ
//ณinterestaduais e as saidas isentas.                                     ณ
//ณRICMS MG - 2002 - Cap. III (Subst. Tributaria) - Subse็ใo IV - Artigo 22ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SFT")
dbSetOrder(1)

#IFDEF TOP
  
    If TcSrvType()<>"AS/400"
    
   	    aAdd(aCamposFT,"FT_PRODUTO")
   	    aAdd(aCamposFT,"FT_VALICM")
   	    aAdd(aCamposFT,"FT_QUANT")
   	    aAdd(aCamposFT,"FT_ICMSRET")
   	    aAdd(aCamposFT,"FT_TIPO")
   	    
    	aStruSFT  := SFT->(RestMGStr(aCamposFT,@cCmpQry))
    	(cAliasSFT)->(dbCloseArea())

		lQuery    := .T.
		cAliasSFT := GetNextAlias()
		
		cQuery := "SELECT "
		cQuery += cCmpQry
		cQuery += "FROM " + RetSqlName("SFT") + " SFT "
		cQuery += "WHERE "
		cQuery += "FT_FILIAL = '" + xFilial("SFT") + "' AND "
		cQuery += "FT_ENTRADA >= '" + Dtos(dDataIni) + "' AND "
		cQuery += "FT_ENTRADA <= '" + Dtos(dDataFim) + "' AND "
		cQuery += "(FT_CFOP >= '2' AND FT_CFOP < '3') AND "
		cQuery += "FT_DTCANC = '' AND "	              
		cQuery += "FT_PRODUTO IN(" + cFilProd + ") AND "
		If !lRgEspSt
			cQuery	+= "FT_ICMSRET > 0 AND "
		Endif
		cQuery += "SFT.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY " +  SqlOrder(SFT->(IndexKey()))
	
	    cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFT,.T.,.T.)
	
		For nX := 1 To len(aStruSFT)
			If aStruSFT[nX][2] <> "C" 
				TcSetField(cAliasSFT,aStruSFT[nX][1],aStruSFT[nX][2],aStruSFT[nX][3],aStruSFT[nX][4])
			EndIf
		Next nX
	
		dbSelectArea(cAliasSFT)
			
	Else

#ENDIF
		cArqInd	:=	CriaTrab(NIL,.F.)
		cChave	:=	SFT->(IndexKey())

		cFiltro += 'FT_FILIAL == "' + xFilial("SFT") + '" .AND. '
		cFiltro += 'FT_ENTRADA >= "' + Dtos(dDataIni) + '" .AND. '
		cFiltro += 'FT_ENTRADA <= "' + Dtos(dDataFim) + '" .AND. '
		cFiltro += '(LEFT(FT_CFOP,1) == "2") .AND. "
		cFiltro += 'EMPTY(FT_DTCANC) .AND. '
		cFiltro += 'ALLTRIM(FT_PRODUTO)$(' + cFilProd + ')'
		If !lRgEspSt
			cFiltro	+= ' .AND. FT_ICMSRET > 0'
		Endif

		IndRegua(cAliasSFT,cArqInd,cChave,,cFiltro,STR0002)  //"Selecionando registros - entradas do perํodo"
		
		#IFNDEF TOP
			DbSetIndex(cArqInd+OrdBagExt())
		#ENDIF  
		              
		(cAliasSFT)->(dbGotop())

#IFDEF TOP
	Endif    
#ENDIF

ProcRegua(LastRec())

Do While !(cAliasSFT)->(Eof())

	IncProc()
	
	nEntrada := aScan(aEntrada,{|x| Alltrim(x[1]) == Alltrim((cAliasSFT)->FT_PRODUTO)})
	If nEntrada == 0
		aAdd(aEntrada,{	(cAliasSFT)->FT_PRODUTO,;          
						Iif((cAliasSFT)->FT_TIPO$("P/I/C"),0,(cAliasSFT)->FT_QUANT),;
						(cAliasSFT)->FT_VALICM,;
						(cAliasSFT)->FT_ICMSRET} )
	Else
		// Complementos nao somam na quantidade vendida	
		If !(cAliasSFT)->FT_TIPO$("P/I/C")
			aEntrada[nEntrada][02] += (cAliasSFT)->FT_QUANT
		Endif
		aEntrada[nEntrada][03] += (cAliasSFT)->FT_VALICM 
		aEntrada[nEntrada][04] += (cAliasSFT)->FT_ICMSRET 
	Endif                 
	     
	(cAliasSFT)->(dbSkip())
Enddo               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFechando as areas criadas pela query e filtroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lQuery
	RetIndex("SFT")	
	dbClearFilter()	
	Ferase(cArqInd+OrdBagExt())
Else
	dbSelectArea(cAliasSFT)
	dbCloseArea()
Endif

Return(aEntrada)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRestMGStr บAutor  ณMary Hergert        บ Data ณ 18/04/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontar um array apenas com os campos utiLizados na query    บฑฑ
ฑฑบ          ณpara passagem na funcao TCSETFIELD                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray com os campos da query                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaCampos: campos a serem tratados na query                   บฑฑ
ฑฑบ          ณcCmpQry: string contendo os campos para select na query     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMATR948                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
#IFDEF TOP

	Static Function RestMGStr(aCampos,cCmpQry)
	
	Local	aRet	:=	{}
	Local	nX		:=	0
	Local	aTamSx3	:=	{}
	
	For nX := 1 To Len(aCampos)
		If(FieldPos(aCampos[nX])>0)
			aTamSx3 := TamSX3(aCampos[nX])
			aAdd (aRet,{aCampos[nX],aTamSx3[3],aTamSx3[1],aTamSx3[2]})
			cCmpQry	+=	aCampos[nX]+", "
		EndIf
	Next(nX)
	
	If(Len(cCmpQry)>0)
		cCmpQry	:=	" " + SubStr(cCmpQry,1,Len(cCmpQry)-2) + " "
	EndIf 
		
	Return(aRet) 
	
#ENDIF


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRstDlTmp  บAutor  ณMary C. Hergert     บ Data ณ  18/04/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDeleta os temporarios criados                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Alias                                                บฑฑ
ฑฑบ          ณExpC2: Indice criado                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRestSTMG                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RstDlTmp(cAlias,cArqTmp)

If File(cArqTmp+GetDBExtension())
	dbSelectArea(cAlias)
	dbCloseArea()
	Ferase(cArqTmp+GetDBExtension())
	Ferase(cArqTmp+OrdBagExt())
Endif

Return .T.