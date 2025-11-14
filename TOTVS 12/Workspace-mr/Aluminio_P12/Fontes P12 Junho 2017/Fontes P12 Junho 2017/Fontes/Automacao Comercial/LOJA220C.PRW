#Include "PROTHEUS.CH"
#Include "TCBROWSE.CH"
#INCLUDE "LOJA220C.CH"

#DEFINE _PICTURE		13

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Fisc ³ Autor ³ Fernando Godoy        ³ Data ³ 15/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa as impressoras fiscais homologadas.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³lj220Fisc()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Autor     ³    Alteracoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³13/03/2002³Edilson    ³  Alterado o PE LJDEFFOR onde passa a ser       ³±±
±±³          ³           ³ considerado um terceiro parametro de retorno   ³±±
±±³          ³           ³ onde o valor e agregado na variavel nVlrTot.   ³±±
±±³26/03/2002³Edilson    ³Criado o PE LJDESCVR para validar o valor e     ³±±
±±³          ³           ³o percentual de desconto.                       ³±±
±±³17/06/2002³Edilson    ³Criado o PE LJ220VF5 com a finalidade de validar³±±
±±³          ³           ³a condicao de pagamento.                        ³±±
±±³30/09/2002³Edilson    ³Alterado o PE BLOMB1 onde foi implementado a    ³±±
±±³          ³           ³passagem do codigo do produto como parametro.   ³±±
±±³22/07/2005³Marcos     ³Alterado o nro da Nota Fiscal quando o pais for ³±±
±±³          ³           ³Argentina, onde Nro NF= Nro PDV + Nro CUPOM FIS ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function lj220Fisc(nVlrTot)
Local cMensag	 	:= AllTrim(GetMV("MV_LJFISMS"))
Local cVinculado 	:= '0'
Local lImprimiu  	:= .T.
Local nI 		 	:= 1
Local i         	:= 1
Local lDinheiro 	:= .F.
Local lCVale		:= GetMv("MV_CVALE")
Local lLjECF04 		:= ExistBlock("LJECF04")
Local cOldCupFis  	:= ""
Local lFound := 	.F.
Local nOldOrder 	:= nOldRecno := 0
Local aTotForm 		:= {}
Local aFormPag 		:= {}
Local sFormaPagto	:= ""
Local nTrocoAux 	:= nTroco
Local cFormRet    	:= GetPvProfString("Condicao de Pagamento", "Retencoes", "RETENCOES", ;
										GetClientDir()+"SIGALOJA.INI")
Local lTPAbISS    	:= ( GetNewPar("MV_TPABISS", "1") == "2" )
Local nLoopParc  	:= 0
Local nRestDiv   	:= 0
Local aParcTemp  	:= {}
Local nPos          := 0 //Controla a posicao dentro do array aFormPag

If !File( GetClientDir()+"SIGALOJA.INI" )
	WritePProString("Condicao de Pagamento", "Retencoes", "RETENCOES", GetClientDir()+"SIGALOJA.INI")
EndIf

aPgtos:={}

If (nDinheiro > 0)
	lDinheiro:= .T.
EndIf

If !lLjEcf04
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o desconto e o acrescimo da venda             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTotalDesc > 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controla se ocorreu registro de itens de serviço - "N" nenhum item,³
		//³"S" - so itens de servico, "T" - um ou mais itens de ICMS          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRet := IFDescTot( nHdlECF, Str(nTotalDesc,14,2) )
		
		If L010AskImp(.F.,iRet)
			If cRegISS == "S"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³"Não foi possível aplicar o desconto. Verifique se o seu Estado permite desconto em cupons com " +;³
				//³"ítens de ISS e se sua impressora está programada para aceitar esse tipo de operação."             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				Aviso(STR0018, STR0028, {STR0029} )	//"Atencao"
			EndIf
			Return (.F.)
		EndIf

	Elseif nJuros > 0
		iRet := IFAcresTot( nHdlECF, Strzero(nVlrTot*(nJuros/100),14,2) )
		If L010AskImp(.F.,iRet)
			Return (.F.)
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o ponto de entrada para montar a string com   ³
	//³as formas de pagamento.                                          ³
	//³O sistema vai verificar o parametro MV_LJPAGTO para verificar    ³
	//³qual a forma de pagamento sera registrada no ECF. O cliente      ³
	//³podera utilizar a descricao da tabela 24 do SX5 ou a descricao   ³
	//³cadastrada no arquivo de administradoras (SAE).                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock('LJ220PAG')
		sFormaPagto := ExecBlock('LJ220PAG')
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica quais as formas de pagamento estão registradas no ECF   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MonFormPag( @aFormPag )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o pais seja diferente de Brasil é necessário incluir todas as moedas      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc != "BRA"
			For nI := 2 To MoedFin()
				SX5->(DbSeek(xFilial()+"24"+GetMv("MV_SIMB"+Str(nI,1))))
				AAdd(aFormPag, {AllTrim(X5Descri()), GetMv("MV_SIMB"+Str(nI,1)), AllTrim(X5Descri()) })
			Next
		EndIf                    
		aTotForm := Array(Len(aFormPag))
		AFill(aTotForm, 0)

		aParcTemp := aClone(aParcelas)		
		nLoopParc := Len(aParcTemp)
	
		//Reajuste dos valores de Pis/COFInS nas parcelas
		If lTPAbISS .AND. npValISS > 0 .And. ;
		   ( nLoopParc != 1 .Or. ( nLoopParc == 1 .And. aParcTemp[01][02] > 0 ) )
			
			For nI := 1 to nLoopParc
				aParcTemp[nI][02] -= NoRound(( npValISS / nLoopParc ),2)
				nRestDiv          += NoRound(( npValISS / nLoopParc ),2)
			Next
			           
			If nRestDiv < npValISS
				aParcTemp[nLoopParc][02] -= ( npValISS - nRestDiv )
			EndIf

		EndIf

		For i := 1 To Len(aParcTemp)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O parametro MV_LJPAGTO retorna um valor inteiro. Pode ser      ³
			//³1 que irá indicar que a descrição da forma de pagto será a da  ³
			//³tabela 24 do SX5 ou 2, que será do cadastro de administradoras ³
			//³(SAE).                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IsMoney(aParcTemp[i][3]) .Or. AllTrim(aParcTemp[i][3]) == cSimbCheq  .or. GetMV("MV_LJPAGTO")==1
				nPos := 	AScan(aFormPag, {|x| Upper(x[2])==Upper(Alltrim(aParcTemp[i][3]))})
			Else
				nPos := 	AScan(aFormPag, {|x| Upper(x[1])==Upper(Alltrim(Subst(aParcTemp[i][4],7,30)))})
			Endif
			
			If nPos > 0
				If IsMoney(aParcTemp[i][3]) .Or. AllTrim(aParcTemp[i][3]) == "VA"
					aTotForm[nPos] += aParcTemp[i][2] + nTrocoAux
					nTrocoAux := 0
				Else
					aTotForm[nPos] += aParcTemp[i][2]
				Endif
			EndIf	
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registra o pagamento da venda                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		sFormaPagto := ''
		For i:=1 to Len(aFormPag)
			If aTotForm[i] > 0
				sFormaPagto := sFormaPagto + aFormPag[i][if(GetMV("MV_LJPAGTO")==1,3,1)] + '|' + Alltrim(Str(aTotForm[i],14,2)) + '|'
			Endif
		Next i
	
	Endif

	If ( npValISS ) > 0
		sFormaPagto += cFormRet + '|' + Alltrim(Str(npValISS,14,2)) + '|'
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se emite cupom vinculado ou nao.  Especifico para impressora Urano versao 3.00³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTEFOk .And. lUsaTef .And. nCartao+nValorDebi > 0
		cVinculado := '1'
	EndIf
	
	iRet := IFPagto( nHdlECF, sFormaPagto, cVinculado, nVlrTot)
	If L010AskImp(.F.,iRet)
		Return (.F.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda o n£mero do cupom que foi aberto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cOldCupFis := cNumCupFis
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
	//³possibilita ao usuario montar um parametro o qual seja executada  ³
	//³uma condicional.                                                  ³
	//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
	//³erro na base de clientes ja implantada.                           ³
	//³Solicitado por: Geraldo Magela/Heraclito (Siga Minas)             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensag := Substr( if( Substr(cMensag, 1, 1) == "&", &( Substr( cMensag, 2, Len(cMensag) ) ), cMensag ), 1, 492 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena o numero da nota fiscal com o numero do cupom  e pega o numero do pdv   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumNota   := cNumCupFis
	cNumPdv	  := Space(10)
	iRet := IFPegPDV( nHdlECF, @cNumPdv )
	If L010AskImp(.F.,iRet)
		Return (.F.)
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha o cupom e imprime a mensagem promocional              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRet := IFFechaCup( nHdlECF, cMensag )
	If L010AskImp(.F.,iRet)
		Return (.F.)                                                                    
	EndIf	     
	                                                                                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o Pais for Argentina, o Nro da NF sera composto por Nro PDV + Nro Cupom Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF cPaisLoc = "ARG"
		cNumNota := cNumPdv + Substr( cNumCupFis,1+Len(cNumPdv),Len(cNumCupFis)-Len(cNumPdv) )	
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura o cupom a ser gravado na base³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOldOrder := SL1->(IndexOrd())
	nOldRecno := SL1->(Recno())
	SL1->(DbSetOrder(2))
	lFound := SL1->(DbSeek(xFilial("SL1")+xNumCaixa()+cNumCupFis+cNumPdv))
	SL1->(DbSetOrder(nOldOrder))
	SL1->(DbGoto(nOldRecno))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz Consistˆncia do cupom³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if ! cOldCupFis == cNumCupFis .OR. lFound
		lImprimiu := .f.
	endif
	
	If lUsaDisPlay
		MsgDisplay(7,{nTroco})
	EndIf
Else
	ExecBlock("LJECF04",.F.,.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o Contra-Vale    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
if lImprimiu .And. (lCVale) .And. (!lDinheiro) .And. (nTroco > 0)
	ExecBlock(GetMV("MV_SCRVALE"),.F.,.F.,{nTroco})
Endif

Return lImprimiu

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DefinForma³ Autor ³ Fernando Godoy        ³ Data ³ 15/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama a janela para encerrar a venda.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DefinForma                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - Continua o Fechamento da Venda ".T." ou n„o ".F."   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Autor     ³    Alteracoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³24/07/2001³Julio Cesar³  Tratamento de multiplas moedas, nas parcelas  ³±±
±±³          ³           ³ geradas na venda, utilizando a variavel        ³±±
±±³          ³           ³ cPaisLoc.                                      ³±±
±±³16/08/06  ³Danilo Cali³ 104431 - Retirada a funcao Lj220Din do LOJA220A³±±
±±³          ³           ³ Incluida a funcao do LOJXFUND como LjxFunDin.  ³±±
±±³30/10/06  ³Danilo Cali³ 112199 - Alterada a chama de LjxFunDin para    ³±±
±±³          ³           ³ LojxDin pois estava duplicado.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DefinForma(   nVlrTot,   oVlrTot,  oProduto,  oQuant,;
					   oDescrProd,oVlrUnit, oVlrTotItem,   oX,;
					   oSimb1,    oSimb2,   oSimb3,   oDlgRapid,;
					   oTmpProd,  cOrcam,   cCaixa,   cNumSx8,;
					   cProduto,  cDescrProd,cTmpProd,nVlrUnit,;
					   nQuant,    nTmpQuant,nDescItem,nValorTot,;
					   nPreco,    nVlrTotItem,nAltura, nItem,   ;
					   nPerDesItem,oCaixa,  oOrcam,   oTmpQuant,;
					   nPassos,   oFotoProd,aTroco,   lTeclouF4,;
					   lTeclouF5, lTeclouF6,lTeclouF7,lTeclouF8,;
					   lTeclouF9,lTeclouF11,lTeclouF12,nSaveSx8)

Local lRet := .F.
Local oDlgFecha
Local oListCond
Local oButton2
Local oButton3
Local oDescTotal
Local oTotal
Local oCheck
Local oFntFecha
Local oFntFecha1
Local oFntFecha2
Local oFntFecha3
Local oFntFecha4
Local oFntFecha5
Local oDesPerTot
Local aCheques 	:= {}
Local aCondicoes	:= Lj010CondP()
Local cItemForma	:= AllTrim(GetMv("MV_FORMPAD"))
Local cItemCond	:= LjItemCond(aCondicoes)
Local cChoicCond	:= SubStr(cItemCond,6,22)
Local aTempCond	:= Aclone(aCondicoes)
Local nI, j 		:= 1
Local aDadosCh 	:= {}
Local lGetCheque	:= .F.
Local nTotal		:= ( nVlrTot - npValISS )
Local nTmpJuros	:= 0
Local nCh			:= 1
Local oCheckBox
Local lCheckBox	:= .F.
Local lVoltouCh	:= .F.
Local lDinheiro	:= .F.
Local uRet
Local lNegociada	:= .F.
Local aItens
Local nDesPerTot	:= if((GetMV("MV_CONFCLI") == "S"),SA1->A1_DESC,00.00)
Local nDescTotal	:= if((GetMV("MV_CONFCLI") == "S"),( ( nVlrTot - npValISS ) * SA1->A1_DESC ) / 100,0.00)
Local aTEfCh		:= {}  //tef
Local aTefCD		:= {}  //tef
Local aTefCC		:= {}  //tef
Local lLjDefFor	:= ExistBlock("LJDEFFOR")
Local lLj220nDe	:= ExistBlock("LJ220NDE")
Local lLj220Ini	:= ExistBlock("LJ220Ini")
Local lLj220Sup	:= ExistBlock("LJ220Sup")
Local aDesc 		:= {}
Local lAvalia		:= .T.
Local nBackMoeda  := nMoedaCor
Local lAltMoeda   := .F.
Local nTotVenda   	:= ( nVlrTot - npValISS )
Local cRetorno
Local lCartao := .F.
Local nTotPgto := 0
Local bOk 
Local cStrCupom  := IIf(cPaisLoc=="GUA",STR0027,STR0011)  //"Ticket"###"&Cupom de Controle"  				
Local nX												   //Controle de Loop

If lUsaDisplay
	MsgDisplay(6,{nVlrTot})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel setada para quando for Fiscal vir marcado com cupom fiscal e quando não for fiscal vir como NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCheck := 1
aPgtos := {}

If cPaisLoc <> "BRA"
	DEFINE FONT oFnt  NAME "Arial" SIZE 15,20 BOLD  //MARISOL
EndIf
If lLj220nDe
	Execblock("LJ220NDE",.F.,.F.)
Endif

dbSelectArea("SE4")
DbSeek(xFilial("SE4"))
If cPaisLoc == "BRA"
	Aadd(aPgtos,{dDataBase,nTotal,If(!Empty(SE4->E4_FORMA),SubStr(SE4->E4_FORMA,1,2),If(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),GetMv("MV_SIMB1"))),"","","","","","",.F.,nMoedaCor,""})
Else
	Aadd(aPgtos,{dDataBase,nTotal,If(!Empty(SE4->E4_FORMA),SubStr(SE4->E4_FORMA,1,2),If(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),GetMv("MV_SIMB1"))),"","","","","","",.F.,nMoedaCor,"",dDataBase})
EndIf

aItens := {}
dbSelectArea( "SX5" )
DbSeek( cFilial+"24" )
While !Eof() .and. cFilial==X5_FILIAL .and. X5_TABELA = "24"
	
	dbSelectArea("SAE")
	dbSetOrder(1)
	DbSeek(xFilial("SAE"))
	If Alltrim(SX5->X5_CHAVE) == GetMv("MV_SIMB1") .Or. Alltrim(SX5->X5_CHAVE) == cSimbCheq
		Aadd(aItens,{Capital(Alltrim(X5Descri())),Alltrim(SX5->X5_CHAVE)})
	Else
		While xFilial("SAE") == SAE->AE_FILIAL .And. !Eof()
			If Alltrim(SX5->X5_CHAVE) == AllTrim(SAE->AE_TIPO)
				Aadd(aItens,{Capital(Alltrim(X5Descri())),Alltrim(SX5->X5_CHAVE)})
				Exit
			EndIf
			dbSkip()
		EndDo
	EndIf
	
	dbSelectArea("SX5")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa o Array aParcelas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParcelas := {}
nEntrada  := 0

If lLj220Sup .OR. nModulo == 72
	If nModulo == 72 .AND. !lLj220Sup
    	aParcelas:=KEXF420(nTaxaMoeda)	
 	Else
  		aParcelas:=ExecBlock("Lj220Sup",.f.,.f.,{nTaxaMoeda})	
    EndIf
	IF Len(aParcelas) > 0	
		For nX := 1 To Len(aParcelas)
			If Len(aParcelas[nX]) < 11  //Se a posicao do aParcelas for < 11, entao preenche a posicao 11 do array com a Moeda
				Aadd( aParcelas[nX],(nMoedaCor))
			EndIf 					
			If Len(aParcelas[nX]) < 12  //Se a posicao do aParcelas for < 12, entao preenche a posicao 12 do array com <branco>
				Aadd( aParcelas[nX],(""))    
			EndIf 		
			If cPaisLoc != "BRA" 
				If Len(aParcelas[nX]) < 13  //Sendo Brasil, se a posicao do aParcelas for < 13, entao preenche a posicao 13 do array com Data Base do Sistema
					Aadd( aParcelas[nX],(dDatabase))
				EndIf 		
				If GetMv("MV_LJTRLOC")
			   		Lj220CalcTrc(@aTroco,nValorBase)
			 	EndIf	  
			EndIf
		Next nX
		lRet := .T.
	Else
		lRet := .F.
	EndIf		
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita alguns objetos p/ melhor visualizacao da tela de fechamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oProduto:Disable()
	oQuant:Disable()
	oDescrProd:Disable()
	oVlrUnit:Disable()
	oVlrTot:Disable()
	oVlrTotItem:Disable()
	oX:Disable()
	oSimb1:Disable()
	oSimb2:Disable()
	oSimb3:Disable()
	
	oProduto:Refresh()
	oQuant:Refresh()
	oDescrProd:Refresh()
	oVlrUnit:Refresh()
	oVlrTot:Refresh()
	oVlrTotItem:Refresh()
	oX:Refresh()
	oSimb1:Refresh()
	oSimb2:Refresh()
	oSimb3:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desativa teclas de funcao tempor rimente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ActivDesact(.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao de Fontes para esta janela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
	DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
	DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
	DEFINE FONT oFntFecha3 NAME "Ms Sans Serif" BOLD
	DEFINE FONT oFntFecha4 NAME "Courier New" SIZE 6,0
	DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD
	
	While .T.
		DEFINE MSDIALOG oDlgFecha FROM 106,65 TO 332,575 TITLE OemtoAnsi(STR0019) PIXEL OF oDlgRapid	// Fechamento da Venda
		
		// Ponto de entrada criado para possibilitar um tratamento especial das formas de pagamentos / parcelas
		If lLjDefFor .OR. nModulo == 72
			If nModulo == 72 .AND. !lLjDefFor
				aDesc      := KEXF520()
			Else 				
				aDesc      := ExecBlock("LJDEFFOR", .F., .F.)
			EndIf	
			nDesPerTot := aDesc[1]
			nDescTotal := aDesc[2]
			If( LEN( aDesc ) > 2 )
			    nVlrTot += aDesc[3]
			Endif
		EndIf
		  
		bOk := {|| (lRet := .T., If(Lj220CDes(nDesPerTot, nDescTotal, cItemCond) .and. Lj020ValAdm() .And. ;
				   lj010ComVl(nTotal, nTotalAcrs, 0),oDlgFecha:End(),(.F.,lRet:=.F.))) }
		
		// Botoes para confirmacao - colocados aqui para que o foco apareca neles
		DEFINE SBUTTON FROM 100,173 oButton2 TYPE 1 ENABLE OF oDlgFecha ;
		ACTION IIf(LjConfDesc(nDesPerTot, nDescTotal),Eval( bOk ),Nil) PIXEL
		
		DEFINE SBUTTON FROM 100,207 oButton3 TYPE 2 ENABLE OF oDlgFecha ;
		ACTION (lRet := .F.,oDlgFecha:End()) PIXEL

		@ 03, 003 TO  82, 163 LABEL STR0001 OF oDlgFecha PIXEL	// Forma/Condi‡„o &Pagamento
		@ 03, 167 TO  25, 252 LABEL STR0002 OF oDlgFecha PIXEL // &Desconto Valor/Percentual
		@ 84, 003 TO 112, 163 LABEL STR0003 OF oDlgFecha PIXEL // Total a Pagar final
		@ 28, 167 TO  82, 252 LABEL STR0004 OF oDlgFecha PIXEL // Impress„o
		@ 84, 167 TO  98, 252 LABEL ""      OF oDlgFecha PIXEL

		@ 0.7,1	LISTBOX oListCond VAR cItemCond SIZE 63, 70 OF oDlgFecha ;
	  		    ITEMS aCondicoes ;
	  		    ON CHANGE (cChoicCond := Substr(aCondicoes[oListCond:GetPos()],6,22) ,;
				lDescCond:= .T. ,CalcCond( @cItemCond, @nTotal, @nTmpJuros, @nDescTotal,;
				@nDesPerTot, oDescTotal, oDesPerTot, oTotal, nVlrTot, "" ),;
				cItemForma:= if(!Empty(SE4->E4_FORMA),SubStr(SE4->E4_FORMA,1,2),if(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),GetMv("MV_SIMB1"))))
		
		@ 0.7,9 BROWSE oPgtos SIZE 85, 70 OF oDlgFecha ON DBLCLICK ;
				LojxDin(aItens,nTotal,oFntFecha,nEntrada,;
				nFinanciado,oDlgFecha,@lNegociada,nVlrTot)
		oPgtos:SetArray( aPgtos )

		// Data / Valor / Forma de Pagamento / Moeda
		ADD COLUMN TO oPgtos HEADER iif(cPaisLoc == "BRA",STR0005,STR0024) OEM DATA {|| aPgtos[oPgtos:nAt,1] }  ALIGN LEFT SIZE 50 PIXELS
		ADD COLUMN TO oPgtos HEADER STR0006 OEM DATA {|| Transform(aPgtos[oPgtos:nAt,2],"@E 999,999,999.99")} ALIGN LEFT SIZE 80  PIXELS
		ADD COLUMN TO oPgtos HEADER STR0007 OEM DATA {|| aPgtos[oPgtos:nAt,3] } ALIGN LEFT SIZE 100	PIXELS
		ADD COLUMN TO oPgtos HEADER STR0020 OEM DATA {|| aPgtos[oPgtos:nAt,11] } ALIGN LEFT SIZE 100	PIXELS

		If cPaisLoc <> "BRA"
			ADD COLUMN TO oPgtos HEADER STR0023 OEM DATA {|| aPgtos[oPgtos:nAt,13] } ALIGN LEFT SIZE 100 PIXELS
		EndIf	

		oPgtos:nClrBackFocus := GetSysColor( 13 )
		oPgtos:nClrForeFocus := GetSysColor( 14 )
		
		// Duplo click para escolher as Administradoras
		oPgtos:cToolTip := STR0008
		
		@ 11, 171 MSGET oDescTotal VAR nDescTotal SIZE 46, 10 FONT oFntFecha1 OF oDlgFecha;
		PICTURE "@E 999,999.99" PIXEL;
		VALID LjMsgVal(nDescTotal,.T.).And. If( LJ010Nivel( 3, @nDescTotal, @oDescTotal ),;
		(if( ValDesconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
		oDesPerTot, oDescTotal, "V"), if( !lNegociada,CalcCond( @cItemCond,;
		@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,;
		oTotal, nVlrTot, "DESCONTO" ),),.F.) ), .F. ) ;
        WHEN IF( ExistBlock("LJDESCVR"), ExecBlock("LJDESCVR",.F.,.F.,{nDesPerTot,nDescTotal,nVlrTot}), .T. )
		
		@ 11, 216 MSGET oDesPerTot VAR nDesPerTot SIZE 35, 10 FONT oFntFecha1 OF oDlgFecha;
		PICTURE "@E 99.99" PIXEL ;
		VALID LjMsgVal(nDesPerTot,.T.).And. If( LJ010Nivel( 4, @nDesPerTot, @oDesPerTot ),;
		(if (ValDesconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
		oDesPerTot, oDescTotal, "P") , if( !lNegociada,CalcCond( @cItemCond,;
		@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,;
		oTotal, nVlrTot, "DESCONTO" ),),.F.) ), .F. );
		WHEN nDescTotal == 0 .AND. ;
             IF( ExistBlock("LJDESCVR"), ExecBlock("LJDESCVR",.F.,.F.,{nDesPerTot,nDescTotal,nVlrTot}), .T. )
		
	    // &Nota Fiscal / Cupom &Fiscal / &Cupom de Controle / Não Imprimir
        If lFiscal // Impressora Fiscal nao exibira a opcao Nao Imprimir
			@ 35 , 175 RADIO oCheck VAR nCheck ITEMS OemtoAnsi(STR0010) ;
          	SIZE 65,10 OF oDlgFecha PIXEL
        Else
    		@ 35 , 175 RADIO oCheck VAR nCheck ITEMS STR0009,STR0010,cStrCupom,STR0022 SIZE 68,10 OF oDlgFecha PIXEL
        Endif

		If ExistBlock("Lj010Chk")
			nCheck:=ExecBlock("Lj010Chk",.f.,.f.)
			oCheck:Refresh()
		Endif

		//&Imprime Cheques
		@ 88 , 180 CHECKBOX oCheckBox VAR lCheckBox PROMPT OemToansi(STR0012);
		SIZE 55,8 OF oDlgFecha PIXEL
		if !lUsaCH
			oCheckBox:Disable()
		endif
		oCheckBox:oFont := oDlgFecha:oFont
		
		@ 92, 16 SAY oTotal PROMPT Transform(nTotal,PesqPict("SL1","L1_VLRTOT",17,nMoedaCor)) ;
		SIZE 141, 21 OF oDlgFecha PIXEL RIGHT COLOR CLR_HRED FONT oFntFecha

		IF lLj220Ini
			lAvalia:=ExecBlock("Lj220Ini",.f.,.f.)
			If !lAvalia .AND. !lFiscal  // Alterado para TELESP para vir pr‚-selecionado
				nCheck := 2
				oCheck:Refresh()
			Endif
		Endif
		
		IF lAvalia
			ACTIVATE MSDIALOG oDlgFecha ON INIT LJ220INICND(lFiscal,oCheck,@nDescTotal,nVlrTot,oTotal,@nTotal,@nDesPerTot,;
			oDesPerTot, oDescTotal,lNegociada,@cItemCond,@nTmpJuros)
		Else
			ACTIVATE MSDIALOG oDlgFecha CENTERED
		Endif
        If lFiscal // Impressora Fiscal nao exibira a opcao Nao Imprimir
           If !GetMv("MV_FISNOTA")
           	  nCheck := 2
           EndIf	  
        EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada com a finalidade de avaliar a     ³
		//³ condicao de pagamento.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF ExistBlock( "LJ220VF5" ) .AND. lRet
		   If !ExecBlock( "LJ220VF5",.F.,.F.,{ LEFT( cItemCond, 3 ) } )
		      Loop
		   EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ aParcelas (ARRAY com as formas e parcelas de pagto)³
		//³ 1 -	Data de Pagamento 							   ³
		//³ 2 -	Valor 										   ³
		//³ 3 -	Forma de Pgto (R$,CC)						   ³
		//³ 4 -	Administradora 								   ³
		//³ 5 -	Numero do Cartao / Cheque					   ³
		//³ 6 -	Agencia	- Cheque 							   ³
		//³ 7 -	Conta 	- Cheque 							   ³
		//³ 8 -	Rg 		- Cheque 							   ³
		//³ 9 -	Telefone - Cheque 							   ³
		//³10 -	Cheque Terceiro 							   ³
		//³11 -	Moeda                                          ³
		//³12 -	Compensacao                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If lRet
			ActivDesact(.F.)
			lCheck	  := lCheckBox 																		  // Atribui para a Var lCheck
			If cPaisLoc <> "BRA" .And. lAltMoeda //nTotal deve conter o valor da venda na moeda da fatura e nao do titulo(caso sejam diferentes)
				nTotal := nTotVenda
			EndIf
			nValorBase := nTotal 																			  // Atribui para o total real da venda.
			If cPaisLoc == "BRA"
				If nTotal < ( nVlrTot - npValISS )
					nTotalDesc:=Abs(nTotal- ( nVlrtot - npValISS ))
				EndIf																			  // Atribui para o total real da venda.
            Else
				If aDadosJur[9] > 0
					nTotalDesc:= aDadosJur[5]+aDadosJur[9]
					nVlrTot   := nTotal
				EndIf
            EndIf
			// O percentual de desconto a sera o mesmo digitado no campo, nao sera mais recalculado aqui
			// nTotalPerD := Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),2)   // Atribui para a Var de Percent. de Descon.
			cCondicao  := cItemCond 																		  // Atribui para a Var cCondicao
			cFormaPg   := Substr(cItemForma,1,2)														  // Atribui para a Var cFormaPg
			nJuros	   := nTmpJuros
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aParcelas  := aClone(aPgtos)
			nParcelas  := Len(aPgtos)
			lGetCheque := .F.
			nEntrada   := 0
			lDinheiro  := .F.
			lVoltouCh  := .F.
			nDinheiro  := 0
			nOutros	  := 0
			nConvenio  := 0
			nCartao	  := 0
			nFinanciado:= 0
			nVales	  := 0
			nValorDebi:= 0
			cFormaPg := aParcelas[1][3]
			For j := 1 to Len(aParcelas)
				If aParcelas[j][3] == cSimbCheq
					If !lGetCheque
						lGetCheque := .T.
						For nI := 1 to Len(aParcelas)
							If Alltrim(aParcelas[nI][3]) == cSimbCheq
								Aadd( aCheques, { aParcelas[nI][1],aParcelas[nI][2],;
								aParcelas[nI][3],aParcelas[nI][4],aParcelas[nI][5],;
								aParcelas[nI][6],aParcelas[nI][7],aParcelas[nI][8],;
								aParcelas[nI][9],aParcelas[nI][12] } )
							EndIf
						Next
						
						If lInfCheq
							aDadosCh   := Lj220GetCh(oDlgRapid,cOrcam,aCheques)
							
							If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
								aParcelas  := {}
								nCheques   := 0
								nParcelas  := 1
								nValorBase := 0
								nTotalDesc := 0
								cCondicao  := ""
								cFormaPg   := ""
								aCheques   := {}
								lRet := .F.
								lVoltouCh := .T.	// Controla a volta para atela anterior
								Exit
							EndIf
							
							nCh := 1
							
							For nI := 1 to Len(aParcelas)
								If aParcelas[nI][3] <> cSimbCheq
									Loop
								EndIf
								aParcelas[nI][4] := aDadosCh[nCh][2]	// Repassa o aParcelas
								aParcelas[nI][5] := aDadosCh[nCh][3]	// com os dados do cheque.
								aParcelas[nI][6] := aDadosCh[nCh][4]
								aParcelas[nI][7] := aDadosCh[nCh][5]
								aParcelas[nI][8] := aDadosCh[nCh][6]
								aParcelas[nI][9] := aDadosCh[nCh][7]
								aParcelas[nI][12] := aDadosCh[nCh][9]
								nCh ++
							Next nI
						EndIf
					EndIf
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nCheques += aParcelas[j][2]
					Else
						nCheques += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
					aAdd(aTefCH,aParcelas[j])
				ElseIf aParcelas[j][3] == "CC"
					cFormaPg := "CC"
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nCartao += aParcelas[j][2]
					Else
						nCartao += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
					aAdd(aTefCC,aParcelas[j])
				ElseIf aParcelas[j][3] == "CO"
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nConvenio += aParcelas[j][2]
					Else
						nConvenio += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
				ElseIf aParcelas[j][3] == "VA"
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nVales += aParcelas[j][2]
					Else
						nVales += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
				ElseIf IsMoney(aParcelas[j][3])
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nDinheiro += aParcelas[j][2]
					Else
						nDinheiro += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
					lDinheiro := .T.
				ElseIf aParcelas[j][3] == "FI"
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nFinanciado += aParcelas[j][2]
					Else
						nFinanciado += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
				ElseIf aParcelas[j][3] == "CD"
					cFormaPg := "CD"
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nValorDebi += aParcelas[j][2]
					Else
						nValorDebi += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
					aAdd(aTefCD,aParcelas[j])
				Else
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nOutros += aParcelas[j][2]
					Else
						nOutros += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					Endif
				EndIf
				If aParcelas[j][1] == dDatabase
					If cPaisLoc == "BRA" .or. aParcelas[j][11] == nMoedaCor
						nEntrada += aParcelas[j][2]
					Else
						nEntrada += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
					EndIf
				EndIf
				// cTipTef == "4" -> Discado
				If AllTrim(aParcelas[j][3]) $ "CC;CD" .or. (((cTipTef == "4") .or. GetMV( "MV_TEFVERS" ) == "03.00") .and. AllTrim(aParcelas[j][3]) == cSimbCheq .and. At("S",LjGetStation("TEFCONS"))<>0)
					lCartao := .T.
				EndIf
				
			Next j
			nTotPgto := nDinheiro+nCheques+nCartao+nConvenio+nVales+nFinanciado+nValorDebi+nOutros+nTotalDesc
			If nTotPgto >0
				If nTotPgto < Round(( nVlrTot - npValISS ),nDecimais)
					MsgStop(STR0021) //"A soma do valor de parcelas e menor que o valor total da venda."
					lRet := .F.
					Loop
				EndIf
			EndIf			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se escolheu voltar na getcheques ³
			//³ retornar a tela anterior						 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVoltouCh
				lRet := .F.
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//O tratamento de troco, para outros paises, e realizado atraves da
			//funcao LjCalcTrc().
			If (cPaisloc == "BRA") .or. !GetMV("MV_LJTRLOC")
                // Nas Operacoes com TEF nao pode aparecer nenhuma tela antes de finalizar as TRN
				If (nCartao+nValorDebi)<=0  .And. (lDinheiro .Or. nVales>0)
					uRet	  := GetTroco( oDlgRapid,lDinheiro )
					If ValType( uRet ) == "L"
						If !uRet
							If lDinheiro
								nDinheiro := 0
							Else
								nVales:= 0
							EndIf
							
							lRet := .F.
							cRetorno := ' '
							
							If IFStatus( nHdlECF,'5',@cRetorno ) == 0	// Verifica se tem cupom aberto.
								Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
								@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nValorTot,;
								@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
								oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
								oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
								@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF11,@lTeclouF12,nSaveSx8)
								exit
							endif
							//Como existe desconto financeiro eh necessario
							//voltar o valor original...
							If (cPaisLoc <> "BRA") .And. (aDadosJur[9] > 0)
								nTotVenda  := aDadosJur[2]
                            	nVlrTot    := aDadosJur[2]
                            	nTotal     := aDadosJur[2]
                            	nValorBase := aDadosJur[2]
                            	nDesPerTot := aDadosJur[5]
                            	nDescTotal := aDadosJur[8]
							EndIf
							Loop
						EndIf
					Else
						nTroco := uRet
					EndIf
				EndIf
			Else
			    Lj220CalcTrc(@aTroco,nVlrTot)
			EndIf
			//HOMOLOGACAO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apos ser realizado a impressao do cupom TEF, eh gerado um  |
			//³ arquivo para a sua reimpressao, exceto VISANET. Este       |
			//³ arquivo deve ser apagado sempre que iniciar uma nova venda |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			L010DelImp()
            //Alteração do local pq nao pode haver inteface de tela antes da confirmação da transação TEF, loja010t('I'...
            
			If lUsaTef .And. lCartao
				aParcTef:= {}
			    aReceb := {}	
				For j := 1 To Len(aParcelas)
					If AllTrim(aParcelas[j][3]) $ "CC;CD" 
				 	   aAdd( aParcTef, aClone(aParcelas[j]) )
					   aAdd( aReceb,{aParcelas[j][1],aParcelas[j][2],aParcelas[j][3],aParcelas[j][4],aParcelas[j][5],aParcelas[j][6],aParcelas[j][7],aParcelas[j][8],aParcelas[j][9]})
					ElseIf (AllTrim(aParcelas[j][3]) == cSimbCheq .And. At("S",LjGetStation("TEFCONS"))<>0)
				 	   aAdd( aParcTef, aClone(aParcelas[j]) )
					   aAdd( aReceb,{aParcelas[j][1],aParcelas[j][2],aParcelas[j][3],aParcelas[j][4],aParcelas[j][5],aParcelas[j][6],aParcelas[j][7],aParcelas[j][8],aParcelas[j][9]})
					EndIf	
				Next j
                //HOMOLOGACAO: Inclusa a funcao de desfazimento					
				lTefOk := LOJA010T( "V" , , aReceb )
				If !Valtype(lTefOK) == "L"
					lTefOK := .F.
				ElseIf !lTefOK
					//HOMOLOGACAO: Enviar o desfazimento da operação TEF para impedir transações pendentes no Sitef
					If TEF_lEnvDF()
						If LOJA010T("F","D")
							MsgInfo(STR0025) 	//"Transação TEF cancelada!"
						EndIf
					//Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar enviei o desfazimento, respeito as versoes anteriores do Sitef
					ElseIf !(GetMV("MV_TEFVERS") == "03.00")
						LOJA010T("F","N") 		//Antigamente esta função não retornava verdadeiro ou falso
						MsgInfo(STR0025) 		//"Transação TEF cancelada!"
					EndIf
				EndIf
				If !lTefOk
					lRet := LojaOk(STR0026) 	//"Continua Manualmente?"
					If !lRet
						ActivDesact(.T.)
					EndIf	
				EndIf
			EndIf
			Exit
		Else
			ActivDesact(.T.)
			Exit
		EndIf
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Refresh dos dados na tela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oProduto:Enable()
	oQuant:Enable()
	oDescrProd:Enable()
	oVlrUnit:Enable()
	oVlrTot:Enable()
	oVlrTotItem:Enable()
	oX:Enable()
	oSimb1:Enable()
	oSimb2:Enable()
	oSimb3:Enable()
	
	oProduto:Refresh()
	oQuant:Refresh()
	oDescrProd:Refresh()
	oVlrUnit:Refresh()
	oVlrTot:Refresh()
	oVlrTotItem:Refresh()
	oX:Refresh()
	oSimb1:Refresh()
	oSimb2:Refresh()
	oSimb3:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o Array aCondicoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCondicoes := Aclone(aTempCond)
	If cPaisLoc <> "BRA"
		nMoedaCor   := nBackMoeda
	EndIf
Endif
otmpProd:Refresh()
otmpProd:SetFocus()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Tabela  ³ Autor ³ F bio Rog‚rio Peira ³ Data ³ 01/10/98³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permiti a escolha da tabela de pre‡os                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Lj220Tabela(oTmpProd,cTmpProd)

Local oDlgLojaTabela
Local oDlgLoja
Local oTabelas
Local oFont
Local cAlias	:= Alias()
Local cOrdem	:= IndexOrd()
Local cCampo	:= CriaVar("B0_PRV1")
Local nReg		:= Recno()
Local nI 		:= 0
Local lOk		:= .T.
Local lSaida	:= .F.
Local lBlomb1	:= ExistBlock("BLomb1")
Local nTabela	:= Val(cTabPad)

If ChkPsw( 32 )
	If Empty(cTmpProd)
		Help(" ","1","LJSEMPRODU")
		SetFocus(oTmpProd:hWnd)
		Return(.F.)
	EndIf
	
	If lBlomb1
		ExecBlock("Blomb1",.f.,.f., { cTmpProd })
	Else
		dbSelectArea("SB0")
		dbSetOrder(1)
		If DbSeek(xFilial("SB0") + cTmpProd)
			For nI := 1 To 9
				cCampo := "B0_PRV"+Str(nI,1)
				aTabelas[nI][2] := &("SB0->"+cCampo)
			Next nI
		Else
			SLK->(dbSetOrder(1))
			If SLK->(DbSeek( xFilial("SLK") + cTmpProd ))
				If dbSeek(xFilial("SB0") + SLK->LK_CODIGO)
					For nI := 1 To 9
						cCampo := "B0_PRV"+Str(nI,1)
						aTabelas[nI][2] := &("SB0->"+cCampo)
					Next nI
				Else
					Help(" ","1","NOPRECO")
					SetFocus(oTmpProd:hWnd)
					Return(.F.)
				EndIf
			Else
				Help(" ","1","NOPRECO")
				SetFocus(oTmpProd:hWnd)
				Return(.F.)
			EndIf
		EndIf
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o alias ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias)
	dbSetOrder(cOrdem)
	dbGoto(nReg)
	
	//Tabela de Pre‡os
	DEFINE MSDIALOG oDlgLojaTabela TITLE OemToAnsi(STR0013) FROM 10,10 To 200,300 STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLoja PIXEL
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -11
	
	oTabelas := TCBROWSE():New(5,5,100,80, , , , , , , , , ;
		{ || (lOk := .T.,lSaida := .T.,nTabela := oTabelas:nAt, oDlgLojaTabela:End())} ,;
		,oFont, , , , , .F. , , .T. , , .F. , ,)
	oTabelas:SetArray(aTabelas)
	ADD COLUMN TO oTabelas HEADER OemToAnsi(STR0014) OEM DATA {|| aTabelas[oTabelas:nAt,1] } ALIGN RIGHT SIZE 50 PIXEL //Tabela
	ADD COLUMN TO oTabelas HEADER OemToAnsi(STR0015) OEM DATA {||Transform(aTabelas[oTabelas:nAt,2],"@E 99,999,999.99")} SIZE 50 PIXEL   //Pre‡o
	oTabelas:bLine := { || {aTabelas[oTabelas:nAT,1],aTabelas[oTabelas:nAT,2] } }
	oTabelas:cToolTip := OemToAnsi(STR0016)	  //" Duplo Click do mouse para escolher a tabela"
	oTabelas:lNoHScroll := .F.
	oTabelas:nFreeze := 1
	
	DEFINE SBUTTON FROM 006,108 TYPE 1 ACTION (lOk := .T.,lSaida := .T.,	nTabela := oTabelas:nAt ,oDlgLojaTabela:End()) ENABLE OF oDlgLojaTabela
	DEFINE SBUTTON FROM 020,108 TYPE 2 ACTION (lOk := .F.,lSaida := .T.,oDlgLojaTabela:End()) ENABLE OF oDlgLojaTabela
	
	ACTIVATE MSDIALOG oDlgLojaTabela Valid lSaida CENTERED
	
	SetFocus(oTmpProd:hWnd)
	
	If !lOk
		Return( .F. )
	EndIf
	
	cTabPad := Str(nTabela,1)
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FinalizaVe³ Autor ³ Fernando Godoy        ³ Data ³ 11/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama as rotinas de fechamento da venda.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³True ou False                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinalizaVenda(cCaixa,cOrcam,cNumSX8,cProduto,cDescrProd,;
cTmpProd,nVlrUnit,nQuant,nTmpQuant,nDescItem,nVlrTot,nPreco,;
nVlrTotItem,nAltura,nItem,nPerDesItem,oCaixa,oOrcam,oProduto,;
oDescrProd,oQuant,oVlrTot,oVlrUnit,oFotoImpre,oVlrTotItem,oTmpProd,;
oTmpQuant,oX,oSimb1,oSimb2,oSimb3,nPassos,oDlgRapid, oFotoProd, nKey,;
lEditavel,oCbx,cMoeda,lTeclouF4,lTeclouF5,lTeclouF6,lTeclouF7,lTeclouF8,;
lTeclouF9,lTeclouF11,lTeclouF12,nSaveSx8)

Local lRet		  	:= .T.
Local aTroco      	:= {}

Private lInfCheq 	:= GetMV("MV_INFCHEQ")

If Len(aItensTela) <= 0 .Or. Len(aItensVenda) <= 0
	// N„o foram especificados itens para a Venda. Aten‡Æo
	MsgStop(OemToAnsi(STR0017),OemtoAnsi(STR0018))
	lRet := .F.
EndIf

nValorBase := nVlrTot

If lRet
	While .T.
		If nKey == 1 .and. ExistBlock('LJ220CTA')	// pressionou Ctrl+A
			lRetJanela := ExecBlock('LJ220CTA',.F.,.F.,{nVlrtot})
		ElseIf nKey == 2 .and. ExistBlock('LJ220CTB')	// pressionou Ctrl+B
			lRetJanela := ExecBlock('LJ220CTB',.F.,.F.,{nVlrtot})
		ElseIf nKey == 3 .and. ExistBlock('LJ220CTC')	// pressionou Ctrl+C
			lRetJanela := ExecBlock('LJ220CTC',.F.,.F.,{nVlrtot})
		ElseIf nKey == 4 .and. ExistBlock('LJ220CTD')	// pressionou Ctrl+D
			lRetJanela := ExecBlock('LJ220CTD',.F.,.F.,{nVlrtot})
		Else																		// pressionou F5 ou nao existe os pontos de entrada
			lRetJanela := DefinForma(nVlrTot, oVlrTot,oProduto,oQuant,oDescrProd,oVlrUnit,;
			oVlrTotItem,oX,oSimb1,oSimb2,oSimb3,oDlgRapid,oTmpProd,@cOrcam,@cCaixa,;
			@cNumSx8,@cProduto,@cDescrProd,@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,;
			@nDescItem,@nVlrtot,@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,;
			oCaixa,oOrcam,oTmpQuant,@nPassos,oFotoProd,@aTroco,@lTeclouF4,@lTeclouF5,;
			@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF11,@lTeclouF12,nSaveSx8)
		Endif
		
        If ExistBlock("LJ220FPAG")
           If !ExecBlock("LJ220FPAG",.f.,.f.)
               Loop
           EndIf    
        Endif
		If lRetJanela
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desativa todas as teclas de funcao especificas da venda ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama a funcao de gravacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lGravou := LJ220Dados(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
			@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
			@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
			oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
			oTmpProd,oTmpQuant,aTroco,nSaveSx8)
			
			If lGravou
				Lj220Imp()
				
				Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
				@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
				@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
				oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
				oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
				@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF11,@lTeclouF12,nSaveSx8)
				
				If ((cPaisLoc <> "BRA") .and. !(lEditavel) .and. GetMV("MV_L1TXMOE",,.T.))
                    lEditavel := .T.
					nTaxaMoeda:= RecMoeda(dDataBase,nMoedaCor)
					cMoeda    := aMoeda[nMoedaCor]
					oTaxaMoeda:Enable()
					oTaxaMoeda:Refresh()
					oCbx:Enable()
					oCbx:Refresh()
				EndIf
				If (nOrdProd < nOrdQtd)
					SetFocus(oTmpProd:hWnd)
				Else
					SetFocus(oTmpQuant:hWnd)
				EndIf
				Exit

			//HOMOLOGACAO: LIMPAR A TELA EM CASO DE CANCELAMENTO DE CUPOM FISCAL
			ElseIf !lGravou .And. lCancelado

				Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
				@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
				@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
				oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
				oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
				@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF11,@lTeclouF12,nSaveSx8)
				
				If ((cPaisLoc <> "BRA") .and. !(lEditavel) .and. GetMV("MV_L1TXMOE",,.T.))
                    lEditavel := .T.
					nTaxaMoeda:= RecMoeda(dDataBase,nMoedaCor)
					cMoeda    := aMoeda[nMoedaCor]
					oTaxaMoeda:Enable()
					oTaxaMoeda:Refresh()
					oCbx:Enable()
					oCbx:Refresh()
				EndIf
				If (nOrdProd < nOrdQtd)
					SetFocus(oTmpProd:hWnd)
				Else
					SetFocus(oTmpQuant:hWnd)
				EndIf
				Exit
			
			Else

				Loop
				If __lSX8
					While (GetSX8Len() > nSaveSx8)
						RollBackSx8()
					End
				EndIf

			EndIF
		Else
			lRet := .F.
			Exit
		EndIf
	End
Else
	lRet := .F.
EndIf
lTefOk 	 := .F.
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220CDes ³ Autor ³ Adriano Sacomani      ³ Data ³ 26/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pto de Entrada para permitir ou nao a saida da tela        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220CDes(nDesPerTot, nDescTotal, cItemCond)
Local lRet:=.T.
Local lLj220Ok := ExistBlock("LJ220OK")

If lLj220Ok
	lRet:=ExecBlock( "LJ220OK" ,.f.,.f.,{nDesPerTot, nDescTotal, cItemCond} )
Endif
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220All  ³ Autor ³ Fernando Godoy        ³ Data ³ 26/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atribui a Adm para todas as proximas parcelas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220All( aAdm_Back, nParcAtu, cComboAdm , cDigCart )
Local nI 		 := 0			//Controle de laço
Default cDigCart := Space(04)	//Para lTefMul preciso gravar os digitos do cartao ao replicar nas parcelas

For nI := nParcAtu To Len( aAdm_Back )
	aAdm_Back[nI] := cComboAdm
	//Gravando os dígitos do cartão nas próximas parcelas	
	If !Empty(cDigCart) .And. aPgtos[nI][3] $ "CC|CD"
	   aPgtos[nI][12]:=cDigCart
	EndIf
Next nI

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CarTabCon ³ Autor ³ F bio F. Pessoa       ³ Data ³ 02/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega tabela de conversao para teclado program vel. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aTabConv - Array que cont‚m a tabela de conversÆo.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CarTabCon(aTabConv)
Local cBuffer, nPos, cArq := "TECLAS.DEF"

If File(cArq)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHnd := FT_FUse( cArq )
	
	While !FT_FEof()
		
		cBuffer := Encript(FT_FReadLn(), 1)
		
		FT_FSkip()
		
		nPos := Rat(",", cBuffer)
		If !Empty(AllTrim(Substr(cBuffer, 4, nPos-4)))
			aAdd(aTabConv, {Substr(cBuffer, 1, 2	  ),;
			Substr(cBuffer, 4, nPos-4)})
		EndIf
		
	End
	FT_FUse()
	
EndIf
Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220IniCnd³ Autor ³Luis Marcelo Kotaki    ³ Data ³16/08/99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tela de calculo da condi‡„o negociada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGLOJA - Venda Rapida                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function lj220inicnd(LfISCAL,OcHECK,NdESCtOTAL,NvLRtOT,OtOTAL,NtOTAL,NdESpERtOT,;
oDesPerTot, oDescTotal,lNegociada,cItemCond,nTmpJuros)

If !lFiscal
   oCheck:Enable(1)
   oCheck:Disable(2)
   oCheck:Enable(3)  
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Toda venda deve ser impressa. Caso ocorra ³
   //³ algum erro na impressao, deve anular a NF ³
   //³ e emitir outro doc. - Loc. Guatemala      ³   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
   If cPaisLoc == "GUA"
      oCheck:Disable(4)      
   EndIf   
Elseif cPaisLoc <> "BRA"
    oCheck:Disable(2)
Endif
oCheck:Refresh()

If ValDesconto(@nDescTotal,@nVlrTot,oTotal,@nTotal,@nDesPerTot,oDesPerTot,oDescTotal,"")
	If !lNegociada
		CalcCond( @cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,oTotal, nVlrTot)
	Else
		Return(.F.)
	Endif
Endif


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LjConfDescºAutor  ³Fernando Salvatori  º Data ³  08/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se foi feito um desconto, caso positivo, solicita º±±
±±º          ³ permissao para faze-lo                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA220C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjConfDesc(nDesPerTot, nDescTotal)

If nDesPerTot == 0 .And. nDescTotal == 0
	Return .T.
EndIf

Return LjProfile( 11 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Lj220CalcTºAutor  ³Fernando Machima    º Data ³  27/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula troco                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA220C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Static Function Lj220CalcTrc(aTroco,nVlrTot) 				

Local aAux  := {}
Local nI
Local nValRec  := 0

//PE que retorna para quais formas de pagamento pode ser gerado troco. 
If nModulo == 72
	aAux := KEXF140()
EndIf

If ExistBlock("FORMSTRC")
   aAux := ExecBlock("FORMSTRC",.F.,.F.)
ElseIf nModulo <> 72
   //Caso nao exista o PE FORMSTRC podera ser gerado troco para todas 
   //as moedas mais cheque
   aAux := {GetMv("MV_SIMB1")}
   For nI := 2 To MoedFin()
      Aadd(aAux,&("MV_SIMB"+STR(nI,1)))
   Next
   Aadd(aAux,cSimbCheq)
EndIf
		
For nI := 1 To Len(aParcelas)
   If Ascan(aAux,{|x| Trim(x) == Trim(aParcelas[nI][3])}) > 0
      nValRec += Round(xMoeda(aParcelas[nI][2],aParcelas[nI][11],;
	                   nMoedaCor,dDataBase,nDecimais+1),nDecimais)
   EndIf
Next
aTroco := LjCalcTrc("RAPIDA",nValRec,nVlrTot)

Return .T.
