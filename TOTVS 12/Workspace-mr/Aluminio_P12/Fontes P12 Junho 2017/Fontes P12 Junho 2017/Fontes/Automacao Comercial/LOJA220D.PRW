#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA220D.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Dados³ Autor ³ Vendas Clientes       ³ Data ³ 02/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao de arquivos.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³lj220Dados( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                            
Function lj220Dados(cCaixa		, cOrcam	, cNumSX8	, cProduto		,;
					cDescrProd	, cTmpProd	, nVlrUnit	, nQuant		,;
					nTmpQuant	, nDescItem	, nVlrTot	, nPreco		,;
					nVlrTotItem	, nAltura	, nItem		, nPerDesItem	,;
					oCaixa		, oOrcam	, oProduto	, oDescrProd	,;
					oQuant		, oVlrTot	, oVlrUnit	, oVlrTotItem	,;
					oTmpProd	, oTmpQuant	, aTroco	, nSaveSx8)

Local j              := 0
Local nI             := 0
Local cc             := 0
Local co             := 0
Local va             := 0
Local nMaxItens      := 0
Local nValor         := 0
Local nValorCheque   := 0
Local nValorOut      := 0
Local nBsIcmRetF2    := 0
Local nVlIcmRetF2    := 0
Local nSmIcmRetF2    := 0
Local nVlmF2         := 0
Local nBsISSF2       := 0
Local nISSF2         := 0
Local nDescF2        := 0
Local dVenctoOut     := 0
Local nIcmF2         := 0
Local nBsIcmF2       := 0
Local nIPIF2         := 0
Local nBsIPIF2       := 0
Local nDif           := 0
Local cNatureza      := " "
Local cTipo          := SuperGetMV("MV_SIMB1")  //R$
Local cTelefone      := CriaVar("A1_TEL")
Local cRG            := CriaVar("A1_RG")
Local cFirst, nItens := 0
Local aCusto         := {}
Local aCM            := {}
Local lRet           := .T.
Local lFirst         := .T.
Local lVaBe001T      := ExistTemplate("VABE001") 
Local lVaBe001       := ExistBlock("VABE001")
Local lLL2Local      := ExistBlock("LL2LOCAL")
Local lL220TERM      := ExistBlock("L220TERM")
Local lL220NF        := ExistBlock("L220NF")
Local lNoArredImp    := cPaisLoc == "CHI" .AND. nMoedaCor == 1                                           
Local i
Local dSaeVencto
Local dSaeDias
Local dDataVencto
Local cTes
Local cBanco
Local cAgencia
Local cConta
Local cNumCheque
Local cComp
Local cParcela
Local lEntrou        := .F. // Quando multiplas notas s¢ pergunta uma vez se Imprime o CP fiscal
Local lImpCupFis     := .F. // Se .T. Imprimir  o Cupom na Impressora fiscal
Local aTributos	     := {}
Local nC             := 0
Local aVendedor      := {}
Local nVend
Local nQParcela      := 0
Local cIteNf         := REPLICATE( "0", TamSx3("L2_ITEM")[1] )
Local cIteNfSD2      := REPLICATE( "0", TamSx3("D2_ITEM")[1] )
Local aRegSE1        := {}
Local aTmpRegSE1     := {}
Local aCaixaFin      := {}
Local aIcmsSol       := {}
Local a220NF         := {}
Local nPICMRET, cGRTRIB
Local cMay,cNumAux
Local aLivro         := {} 
Local nX             := 0  
Local nY             := 0 
Local nE             := 0
Local nCA            := 0  
Local nImpostoFat    := 0
Local nRndFat        := MsDecimais(nMoedaCor)
Local nPerJur        := SuperGetMV("MV_TXPER")
Local nRegCli
Local aGrvPar        := {}
Local nDecs          := MsDecimais(nMoedaCor)
Local nDecs1         := MsDecimais(1)
Local lCxEstrang     := .F.
Local nRndBco
Local nValMerc       := 0
LOCAL aGetBook
Local nPrimeiro      := 0
Local nPerVend       := 0
Local nSomPerVen     := 0
Local nItensVenda    := 0
Local aNotas         := {}
Local nQtdNotas      := 0
Local nNotaAtu       := 0
Local nPosAux        := 1
Local cCampo         := ""
Local nCont          := 0
Local nTotVlrItem    := 0
Local c1DUP          := SuperGetMV("MV_1DUP")
Local cLojaNF        := Alltrim(SuperGetMV("MV_LOJANF"))
Local aCliente       := {}
Local l220Cli        := Existblock("L220CLI")
Local nTmpDescPro    := 0 //Verifica diferenca do Rateio
Local nVlrItem       := 0
Local nDesct         := 0
Local nRndItem	     :=	If(nDecs==0,nDecs,TamSX3("L2_VRUNIT")[2])
Local nAcrAcum       := 0
Local nAcresc        := 0
Local nPosCpo        := 0
Local cAliasNF		 := ""
Local cNumAnt        := Space(TamSx3("L1_DOC")[1])
Local cEspecie       := "NF "
Local lExiste        := .T.
Local nAltera        := SuperGetMV("MV_ALTNUM",,1)
Local cTipoDocCF     := ""  //Compatibilizacao com Venda Balcao na gravacao do SF2
Local cNumDocCF      := ""
Local cClienteCF     := ""  
Local cEnderCF       := ""
Local nAliqIcms
Local lCriaSerie     := .F.
Local nRegSX5        := 0
Local cTipoDoc       := ""
Local cSerAtu        := ""
Local cProxNum       := ""
Local nItensRT       := 0
Local nPRT           := 0
Local lErrCupTEF     := .F.
Local lTicket        := .F.
Local lSeqEspecie    := SuperGetMV("MV_SEQESPE",,.F.)
Local cDocSerie      := ""
Local nPorcRT        := 0
Local nValUnit       := 0
Local nValDescPro    := 0
Local nComisSE1 	 := 0
Local nTotNFISS      := 0
Local nRestISS       := 0
Local lTipFin        := .F.
Local lAbatDinh      := .T.
Local nRestDiv       := 0
Local lTPAbISS       := ( GetNewPar("MV_TPABISS", "1") == "2" )
Local nTotAbat       := 0
Local cCliAbat		 
Local cLojAbat		
Local cPrefAbat		
Local cNumAbat 
Local cParcelaAbat 
Local cLoteAbat 
Local aAliasSE1 
Local cBaixaAbat
Local lRetLJTES      := .T.                   //Recebe o retorno do PE
Local aDadosBanc	:= {}                     //array com dados de ag e conta CADASTRADOS Na SA6

Private aAComis      := ARRAY(5,2)
Private nNParc       := 0
Private aVendas      := {}

If cPaisLoc <> "BRA"
   PRIVATE aImpsSF2 := {}

   cNumNota := SPACE( TamSx3( "L1_DOC" )[1] )
   cSerie   := SPACE( TamSx3( "L1_SERIE" )[1] ) 
   lTicket  := (cPaisLoc == "GUA" .AND. nCheck == 3 .AND. !lFiscal)   
EndIf

//Inicializa o array acumulador de comissäes dos vendedores
For i:= 1 To 5
	aAComis[i][1]:= 0
	aAComis[i][2]:= 0
Next

aDadosBanc := GetAdvFVal( "SA6", { "A6_AGENCIA", "A6_NUMCON" },xFilial("SA6")+xNumCaixa(), 1, { ".", "."} )		//³ Busca AG e conta cadastrados na SA6
nPerJur	    := If( nPerJur==NIL, 0, nPerJur )
nCheques    := 0
nFinanciado := 0
nConvenio   := 0
nDinheiro   := 0
nVales      := 0
nValorDebi  := 0
nOutros     := 0
nCartao     := 0
nEntrada    := 0

nDecs     := MsDecimais(nMoedaCor)
nQParcela := Len(aParcelas)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³-- Caso tenha npValISS (Valor de ISS onde A1_RECISS == "1" e MV_DESCISS == .T.) e o parâmetro MV_TPABISS == "1"³
//³-- o título será gravado sem o valor do ISS, caso contrário, soma o valor do ISS nas parcelas e será gerado um ³
//³-- título de abatimento desse ISS (-IS) para cada parcela.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTPAbISS .AND. npValISS > 0 .AND. ;
   ( nQParcela <> 1 .OR. ( nQParcela == 1 .AND. aParcelas[1][2] > 0 ) )

	For nX := 1 to nQParcela

		aParcelas[nX][2] += NoRound(( npValISS / nQParcela ), 2)
		nRestDiv         += NoRound(( npValISS / nQParcela ), 2)

		If lAbatDinh
			lAbatDinh := .F.
		EndIf

	Next nX

	If nRestDiv < npValISS
		aParcelas[nQParcela][2] += ( npValISS - nRestDiv )
	EndIf

EndIf

For j := 1 To Len(aParcelas)
	
	If aParcelas[j][3] == cSimbCheq
		nCheques += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf aParcelas[j][3] == "CC"
		nCartao += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf aParcelas[j][3] == "CO"
		nConvenio +=Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf aParcelas[j][3] == "VA"
		nVales += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf IsMoney(aParcelas[j][3])
		nDinheiro +=Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf aParcelas[j][3] == "FI"
		nFinanciado += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf aParcelas[j][3] == "CD"
		nValorDebi += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	Else
		nOutros +=Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	EndIf
	
	If aParcelas[j][1] == dDatabase
		nEntrada += Round(xMoeda(aParcelas[j][2],aParcelas[j][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	EndIf
	
Next j

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o numero da nota fiscal, se for o caso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItensVenda := Len(aItensVenda)
If (nCheck == 1 .OR. nCheck == 3 .OR. nCheck == 4) .AND. !lFiscal
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o n£mero m xumo de itens para ser gerado na nota fiscal ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nMaxItens := SuperGetMV("MV_SER"+cSerie,.F.,SuperGetMV("MV_NUMITEN"))					
	If nItensVenda > nMaxItens
		nQtdNotas := Int(nItensVenda/nMaxItens) + If(Mod(nItensVenda,nMaxItens)>0,1,0)
	Else
		nQtdNotas := 1
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui a serie de acordo com o tipo do cliente desde que o parametro nao tenha³
	//³chamada a um programa customizado - Loc. Argentina                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A impressao de ticket nao tem limitacao de itens - Loc. Guatemala³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If cPaisLoc == "ARG" .AND. Substr(cLojaNF,1,1) <> "&" 
	   cLojaNF := Lj010SerArg()				   	         
	ElseIf lTicket
	   nMaxItens := 999
	   nQtdNotas := 1  
    EndIf   								    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Verifica se existe um sinal de & (macro substituicao), dessa forma³
    //³possibilita ao usuario montar um parametro o qual seja executada  ³
    //³uma condicional.                                                  ³
    //³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
    //³erro na base de clientes ja implantada.                           ³
    //³Solicitado por: Projeto Kodak.                                    ³
    //³Incluido a funcao PadR, para que, a variavel fique com o mesmo    ³
  	//³tamanho do campo L1_SERIE evitando problemas com MsSeek.          ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLojaNF := PADR(If(Substr(cLojaNF,1,1)=="&",&(Substr(cLojaNF,2,Len(cLojaNF))),cLojaNF), TamSX3("L1_SERIE")[1])

	While .T.
		If lj220Nota(	cLojaNF		, @lImpCupFis	, @lEntrou	, nQtdNotas		,;
						@aNotas		, @lCriaSerie	, @nRegSX5	, nItensVenda	,;
						@nMaxItens	, lTicket		, @cDocSerie)
			Exit
		Else
			lRet := .F.
			Exit
		EndIf
	End
	
	If cPaisLoc <> "BRA"        
    	DBSelectArea("SF2")
     	dbSetOrder(1)
           
		cNumNota      := aNotas[1,2]
		cNumNota      := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("F2_DOC")[1] )		
		cNumAnt       := cNumNota
		cAliasNF	  := "SF2"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle da numeracao da NF usando MayIUseCode³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		While lExiste
       		lExiste:=  !aNumNaoExiste(cAliasNF,cSerie,cNumNota,SL1->L1_CLIENTE,SL1->L1_LOJA,cEspecie,"LOJ")              
          	If lExiste 
				cNumNota := PadR( StrZero(Val(cNumNota)+1,Len(cNumNota)) , TamSX3("F2_DOC")[1] )		    	
          	Else
            	If cNumAnt <> cNumNota
                	nI := 1
                	aNotas  := {}
                	While nI <= nQtdNotas
	               		Aadd(aNotas,{cSerie,cNumNota})
		           		If nI < nQtdNotas
							cNumNota := PadR( StrZero(Val(cNumNota)+1,Len(cNumNota)) , TamSx3("F2_DOC")[1] )			          		
			    		Endif	                   
	               		nI++
                	End              
                	cNumNota  := aNotas[1,2]
					cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("F2_DOC")[1] )			          			            	
	            	
	            	If nAltera == 1                                             
	               	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³" O Numero do Documento foi alterado de: " ### " para: " ### "Numero"³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		           		MsgInfo( STR0014 + cNumAnt + STR0015 + cNumNota, STR0016)		         
	            	ElseIf nAltera == 2                                                                  
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³" O documento no.: "  ### " ja existe, confirma alteracao da numeracao para: "³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		           		lRet := MsgYesNo(STR0010 + cNumAnt +STR0011 + cNumNota )
	     			Else                                      
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³//" O documento no.: "  ### " ja existe " ### "Numero do Documento "³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		           		MsgInfo(STR0010 + cNumAnt + STR0012,STR0013)
   		           		lRet := .F.
	            	EndIf
	            	
	            	If lRet .AND. LjLocAtuSX5(lSeqEspecie,cDocSerie)
	               		lRet  := .T.
	            	EndIf
	         	EndIf   
          	EndIf	          
       	End
	EndIf				
Else
	If lFiscal
	   If cPaisLoc <> "ARG"	
	      cSerie := LjGetStation("LG_SERIE")
	   Else 
	      cSerie  := Lj010SerArg()
	   Endif
	   nMaxItens := 9999	   
	   aAdd(aNotas,{cSerie,cNumCupFis})
	Endif
EndIf

cNumNota := aNotas[1][2]
cSerie 	 := aNotas[1][1]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a Impressao do cupom fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Aguarde a impress„o do Cupom Fiscal...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjMsgRun(STR0001,,;
	{ || lRet := Lj220Fisc(nVlrTot),CLR_HRED } )
	If lRet
		lImpCupFis := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³HOMOLOGACAO: Controlar a transação TEF para efetuar ou não o cancelamento do Cupom Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCancelado := .F.

If lUsaTef .AND. lTefOk .AND. cTipTEF $ "2;3;4" // Sem Client / Com Client / Discado
	If lRet
		lTefOk := LOJA010T( "I", "V" )
		If !lTefOk		//Não conseguiu imprimir o cupom TEF
			lErrCupTEF := .T.
		EndIf
	Else
		lTefOk := LOJA010T( "F", "N" )
		If lTefOk
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a transação TEF foi cancelada e o cupom fiscal já foi fechado vou gravar a venda ³
			//³posteriormente efetuar o cancelamento e manter o controle de status de cancelamento ³
			//³efetuado pelo TEF                                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			iRet := IFStatus( nHdlECF, '5', @cRetorno )
			If iRet = 0 .AND. lImpCupFis
				MsgInfo(STR0020) //"Operação TEF não efetuada!"
				lRet 		:= .T.
				lErrCupTEF 	:= .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o cupom fiscal não foi impresso controlar o cancelamento do mesmo                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf iRet = 7  .OR. (iRet = 0 .AND. !lImpCupFis)			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³"Atenção"                                                                         ³
				//³"Operação TEF não efetuada. Você deseja cancelar o cupom ou finalizar a venda?"   ³
				//³Cancelar Finalizar                                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (1==Aviso(STR0021,STR0022,{STR0023,STR0024}))
					iRet := IFCancCup( nHdlECF )
					If L010AskImp(.F.,iRet)
	                    lCancelado := .F.
	                    lTefOk	   := .F.
					Else
						lCancelado := .T.				
					EndIf
					Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
				Else
					lCancelado := .F.    
	                lTefOk	   := .F.					
				EndIf					
			Endif
		EndIf
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Refaz a numeracao dos itens pois podem haver itens deletados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( aItensVenda )
		aItensVenda[nI][nPosItem] := nI
		nValMerc                  += Round((aItensVenda[nI][nPosQuant]*aItensVenda[nI][nPosVlrUni]),nDecs)
	Next nI
	
	If l220Cli
		aCliente := Execblock("L220CLI",.F.,.F.)
		cCliente := aCliente[1][1]
		cLojaCli := aCliente[1][2]
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Cliente escolhido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SA1")
	dbSetOrder(1)
	MsSeek( xFilial("SA1") + cCliente + cLojacli )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no vendedor escolhido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SA3")
	dbSetOrder(1)
	MsSeek( xFilial("SA3") + cVendLoja )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa cursor de Espera ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CursorWait()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se houver Desconto no Total, fazer o rateio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTmpDescPro := 0

	If nTotalDesc <> 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³-- Rateio de ISS - Inicio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItensRT := 0
		nPRT     := 0
		
		aEval(aItensVenda, { |x| If( Posicione("SF4", 1, xFilial("SF4") + x[nPosTES], "SF4->F4_ISS") == "S" .AND. LjAnalisaLeg(8)[1], ;
		                              nPRT += If( nTotalDesc > 0, NoRound(( ( x[nPosVlrTot] / nValMerc ) * 100 ), nDecs), 0 ), ;
                                      nItensRT ++ ) })
	
		If nPRT > 0 .AND. nItensRT > 0
			nPRT := NoRound(( nPRT / nItensRT ), nDecs)
		Else
			nPRT := 0
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³-- Rateio de ISS - Final³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nSomPerVen := 0

		For nI := 1 to Len(aItensVenda)

			If ! ( Posicione("SF4", 1, xFilial("SF4") + aItensVenda[nI,nPosTES], "SF4->F4_ISS") == "S" .AND. LjAnalisaLeg(8)[1] )

				nPorcRT    := Round(( ( ( aItensVenda[nI][nPosVlrTot] / nValMerc ) * 100 ) + nPRT ), nDecs)
				nSomPerVen += nPorcRT
				
				if nI == Len(aItensVenda) .AND. nSomPerVen <> 100
					nPorcRT += If( nSomPerVen < 100, ( 100 - nSomPerVen ), ( -1 * ( nSomPerVen - 100 ) ) )
				EndIf
				
				aItensVenda[nI][nPosVlRat] := Round(( ( nTotalDesc * nPorcRT ) / 100 ), 4)

			EndIf

			nTmpDescPro += aItensVenda[nI][nPosVlRat]

		Next nI

	EndIf
	        
	While nTmpDescPro < nTotalDesc

		For nI := 1 to Len(aItensVenda)

			If nTmpDescPro < nTotalDesc
				aItensVenda[nI][nPosVlRat] += If( aItensVenda[nI][nPosVlRat] > 0, ( 1 / ( 10^nDecs ) ), 0 )
				nTmpDescPro                += If( aItensVenda[nI][nPosVlRat] > 0, ( 1 / ( 10^nDecs ) ), 0 )
			EndIf

			If nTmpDescPro == nTotalDesc
				Exit
			EndIf

		Next nI

	End
	      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula os tributos para esta venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTributos := RetTributos()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o controle se transa‡„o ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o n£mero do Orcamento j  foi utilizado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumAux := cOrcam
	DBSelectArea("SL1")
	DbSetorder(1)
	cMay := "SL1" + Alltrim(xFilial("SL1"))+cNumAux
	While MsSeek(xFilial("SL1")+cNumAux) .OR. !MayIUseCode(cMay)
		cNumAux := Soma1(cNumAux,Len(cNumAux))
		cMay    := "SL1" + Alltrim(xFilial("SL1"))+cNumAux
	End
	If ( cNumAux <> cOrcam )
		cOrcam  := cNumAux
		cNumSX8 := cOrcam
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do SL1 - Cabecalho da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lL220Nf
		a220NF   := ExecBlock("L220NF",.F.,.F.,{cOrcam})
		cNumNota := a220NF[1,1]       // Numero da Nota
		cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("L1_DOC")[1] )		
		cSerie   := a220NF[1,2]       // Serie da Nota
	EndIf
	Reclock("SL1",.T.)
	SL1->L1_FILIAL  := xFilial("SL1")
	SL1->L1_NUM 	 := cOrcam
	SL1->L1_VEND	 := SA3->A3_COD
	SL1->L1_COMIS	 := SA3->A3_COMIS
	SL1->L1_CLIENTE := SA1->A1_COD
	SL1->L1_EMISSAO := dDataBase
	SL1->L1_TIPOCLI := SA1->A1_TIPO
	If cPaisLoc == "BRA"
		SL1->L1_VLRTOT 	 := NoRound(( nValorBase + nTotalDesc + npValISS ),2)
		SL1->L1_DESCONT	 := NoRound(nTotalDesc,2)
		SL1->L1_VALMERC	 := nVlrTot
		SL1->L1_VLRLIQ   := SL1->L1_VLRTOT - SL1->L1_DESCONT
	Else
		SL1->L1_VLRTOT 	 := Round(nValorBase,nDecs)
		SL1->L1_DESCONT	 := Round(nTotalDesc,nDecs)
		SL1->L1_VALMERC	 := nValMerc
		SL1->L1_VLRLIQ   := nValMerc
	EndIf
	SL1->L1_NROPCLI	 := ""
	SL1->L1_DTLIM	 := dDataBase
	SL1->L1_DOC 	 := cNumNota
	SL1->L1_SERIE	 := cSerie
	SL1->L1_PDV 	 := cNumPdv
	SL1->L1_EMISNF 	 := dDataBase
	SL1->L1_VALBRUT	 := SL1->L1_VLRTOT
	SL1->L1_TIPO	 := "V"
	SL1->L1_DESCNF 	 := nTotalPerD
	SL1->L1_OPERADO	 := xNumCaixa()
	SL1->L1_DINHEIR	 := nDinheiro
	SL1->L1_CHEQUES	 := nCheques
	SL1->L1_CARTAO 	 := nCartao
	SL1->L1_CONVENI	 := nConvenio
	SL1->L1_VALES	 := nVales
	SL1->L1_FINANC 	 := nFinanciado
	SL1->L1_OUTROS 	 := nOutros
	SL1->L1_ENTRADA	 := nEntrada
	SL1->L1_JUROS	 := nJuros
	SL1->L1_PARCELA	 := nParcelas
	SL1->L1_INTERV 	 := 0
	
	If cPaisLoc == "BRA"
		SL1->L1_VALIPI 	:= NoRound(aTributos[1],2)
		SL1->L1_VALICM 	:= NoRound(aTributos[2],2)
		SL1->L1_VALISS 	:= NoRound(aTributos[3],2)
	EndIf
	
	SL1->L1_TXDESC 	:= 0
	SL1->L1_CONDPG 	 := cCondicao
	SL1->L1_FORMPG 	 := cFormaPg
	SL1->L1_CREDITO	 := 0
	SL1->L1_LOJA	 := SA1->A1_LOJA
	SL1->L1_VEND2	 := SA3->A3_GEREN
	SL1->L1_VEND3	 := SA3->A3_SUPER
	SL1->L1_CONFVEN	 := Replicate("S",7)+If(lFiscal,"S","N")+If(!lFiscal.AND.nCheck=1,"S","N") + Replicate("S",3)
	SL1->L1_MULTNOT	 := ""
	SL1->L1_FATOR	 := 0
	SL1->L1_IMPRIME	 := Str(nCheck,1) + If(lCheck,"S","N")
	SL1->L1_VLRDEBI	 := nValorDebi
	SL1->L1_ADMFIN 	 := ""
	SL1->L1_NUMCFIS	 := If(lFiscal , SL1->L1_DOC, "")
	SL1->L1_HORA     := SubStr(Time(),1,5)
	If cPaisLoc <> "BRA"
		SL1->L1_MOEDA   := nMoedaCor
		SL1->L1_TXMOEDA	:= nTaxaMoeda
		nValMerc        := 0
		If !Empty(aTroco)
			For nC := 1 TO Len(aTroco)
				nPosCpo := SL1->(FieldPos("L1_TROCO"+Alltrim(STR(nC))))
				If ( ( nPos := ASCAN( aTroco, { |x| x[4] == nC } ) ) > 0)
					SL1->(FieldPut(nPosCpo, aTroco[nPos][2]))
				EndIf
			Next nC
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso ocorra erro na transacao TEF, continua a gravacao do cupom, ³
	//³ pois o mesmo nao pode ser cancelado no ECF.                      ³
	//³ Neste caso sera necessario realizar uma NOTA DE DEVOLUCAO.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lErrCupTEF
		SL1->L1_STATUS := "T"						// Indica que houve erro na Transacao TEF
	EndIf	
	If lUsaTef .AND. lTefOk .AND. !lErrCupTEF
		SL1->L1_VENDTEF := "S"
		SL1->L1_DATATEF := aTefDados[1][2]
		SL1->L1_HORATEF := aTefDados[1][3]
		SL1->L1_DOCTEF  := aTefDados[1][4]
		SL1->L1_AUTORIZ := aTefDados[1][5]
		SL1->L1_INSTITU := aTefDados[1][8]
		SL1->L1_DOCCANC := aTefDados[1][6]
		SL1->L1_DATCANC := aTefDados[1][12]
		SL1->L1_HORCANC := aTefDados[1][7]
		SL1->L1_NSUTEF  := aTefDados[1][9]
		SL1->L1_TIPCART := aTefDados[1][10]
		If ! Empty(aTefDados[1][15])
			SL1->L1_FORMPG  := aTefDados[1][15]
		EndIf
		If SL1->(FieldPos("L1_PARCTEF"))>0
			// Tipo de Parcelamento ("0" - Estabelecimento / "1" - Administradora) + Quantidade de Parcelas
			SL1->L1_PARCTEF := aTefDados[1][16]+aTefDados[1][17]
		EndIf
	Else
		SL1->L1_VENDTEF := "N"
	EndIf

	MsUnLock()       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o commit para evitar Error.Log quando o controle de³
	//³transacao estiver ativado.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL1->(FKCommit())
	
	If __lSX8
		If cNumSx8 == cOrcam
			While (GetSX8Len() > nSaveSx8)
				ConfirmSX8()
			End
		Endif
	Endif
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura aItensVenda	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³nPosItem       --> 1   ³
³nPosQuant      --> 2   ³
³nPosProd       --> 3   ³
³nPosVlrTot     --> 4   ³
³nPosDescr      --> 5   ³
³nPosDesc       --> 6   ³
³nPosPerDes     --> 7   ³
³nPosVlrUni     --> 8   ³
³nPosLocal      --> 9   ³
³nPosTes        --> 10  ³
³nPosUM         --> 11  ³
³nPosTipo       --> 12  ³
³nPosIcms       --> 13  ³
³nPosIpi        --> 14  ³
³nPosIss        --> 15  ³
³nPosCF         --> 16  ³
³nPosTabela     --> 17  ³
³nPosBsIcms     --> 18  ³
³nPosPrcTab     --> 19  ³
³nPosBsIpi      --> 20  ³
³nPosBsIss      --> 21  ³
³Situcao Tributo -> 22  ³
³nPosVend     ----> 23  ³
³cLoteCtl     ----> 24  ³
³cNlote       ----> 25  ³
³cLocaliz     ----> 26  ³
³cNserie      ----> 27  ³
³cBConta      ----> 28  ³
³nPosVlRat    ----> 29  ³
³nPosSubTrib  ----> 30  ³           
|nPosBRSubTrib ---> 31  |
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do SL2 - Itens de venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSomPerVen  := 0
	For nI := 1 to Len(aItensVenda)
		If cPaisLoc == "BRA"  
			RecLock("SL2",.T.)
			SL2->L2_FILIAL 	:= xFilial("SL2")
			SL2->L2_NUM 	:= SL1->L1_NUM
			SL2->L2_PRODUTO	:= aItensVenda[nI][nPosProd]
			cItenf 			:= SomaIt(cIteNF)
			SL2->L2_ITEM	:= cIteNF
			SL2->L2_DESCRI 	:= Upper(aItensVenda[nI][nPosDescr])
			SL2->L2_QUANT	:= aItensVenda[nI][nPosQuant]
			SL2->L2_VRUNIT 	:= NoRound(aItensVenda[nI][nPosVlrUni] ,2)
			SL2->L2_VLRITEM	:= NoRound(aItensVenda[nI][nPosVlrTot] - aItensVenda[nI][nPosIpi] ,2)
			SL2->L2_LOCAL	:= aItensVenda[nI][nPosLocal]
			SL2->L2_UM		:= aItensVenda[nI][nPosUM]
			SL2->L2_DESC	:= aItensVenda[nI][nPosPerDes]
			SL2->L2_VALDESC	:= NoRound(aItensVenda[nI][nPosDesc] ,2)
			SL2->L2_TES 	:= aItensVenda[nI][nPosTes]
			SL2->L2_CF		:= aItensVenda[nI][nPosCF]
			SL2->L2_VENDIDO	:= "S"
			If SL2->( FieldPos("L2_ITEMSD1")) > 0
				SL2->L2_ITEMSD1 := "000000"
			EndIf
			If lFiscal
				SL2->L2_DOC 	:= cNumNota
				SL2->L2_SERIE	:= cSerie
			Else
				SL2->L2_DOC 	:= aNotas[nNotaAtu+1][2]
				SL2->L2_SERIE	:= aNotas[nNotaAtu+1][1]
			Endif
			SL2->L2_PDV 	:= SL1->L1_PDV
			SL2->L2_VEND	:= aItensVenda[nI][23]
			If ( nVend := ASCAN( aVendedor, { |x| x[1] = SL2->L2_VEND } ) ) == 0
				Aadd(aVendedor, {SL2->L2_VEND, 0, 0, 0, 0, "", "", 0, {} } )
			EndIf
			
			SL2->L2_VALIPI 	:= NoRound(aItensVenda[nI][nPosIpi],2)
			SL2->L2_VALICM 	:= NoRound(aItensVenda[nI][nPosIcms],2)
			SL2->L2_VALISS 	:= NoRound(aItensvenda[nI][nPosIss],2)
			SL2->L2_BASEICM	:= NoRound(aItensVenda[nI][nPosBsIcms],2)
			SL2->L2_TABELA 	:= aItensVenda[nI][nPosTabela]
			SL2->L2_STATUS 	:= ""
			SL2->L2_EMISSAO	:= dDatabase
	  		SL2->L2_BRICMS  := aItensVenda[nI][nPosBRSubTrib] 
			SL2->L2_ICMSRET := aItensVenda[nI][nPosSubTrib]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha desconto no total proporcionaliza nos itens.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SL1->L1_DESCONT > 0
			
				SL2->L2_DESCPRO := aItensVenda[nI][nPosVlRat]

				nVlrItem        := Round(( SL2->L2_VLRITEM - SL2->L2_DESCPRO ), 4)
				nValUnit        := Round(( nVlrItem / SL2->L2_QUANT ), 4)
				nVlrItem        := Round(( nValUnit * SL2->L2_QUANT ), 2)
				nValDescPro     := Round(( SL2->L2_VLRITEM - nVlrItem ), 4)
				
				If nI == Len(aItensVenda) .AND. ( nDif + nValDescPro ) > nTotalDesc

					nValDescPro				   := ( nTotalDesc - nDif )
					nVlrItem                   := Round(( SL2->L2_VLRITEM - nValDescPro ), 4)
					nValUnit                   := Round(( nVlrItem / SL2->L2_QUANT ), 4)
					nVlrItem                   := Round(( nValUnit * SL2->L2_QUANT ), 2)
					nValDescPro                := Round(( SL2->L2_VLRITEM - nVlrItem ), 4)

				EndIf

				aItensVenda[nI][nPosVlRat] := nValDescPro

				SL2->L2_DESCPRO := nValDescPro
				SL2->L2_VLRITEM := nVlrItem
				SL2->L2_VRUNIT  := nValUnit

				nDif            += SL2->L2_DESCPRO

			EndIf
			
			SL2->L2_CUSTO1 	:= 0
			SL2->L2_CUSTO2 	:= 0
			SL2->L2_PRCTAB 	:= aItensVenda[nI][nPosPrcTab]
			
			If nI == 1
				nPrimeiro := Recno()
			EndIf
			
		Else
			RecLock("SL2",.T.)
			SL2->L2_FILIAL	:= xFilial("SL2")
			SL2->L2_NUM		:= SL1->L1_NUM
			SL2->L2_PRODUTO	:= aItensVenda[nI][nPosProd]
			cItenf 			:= SomaIt(cIteNF)
			SL2->L2_ITEM	:= cIteNF
			SL2->L2_DESCRI	:= Upper(aItensVenda[nI][nPosDescr])
			SL2->L2_QUANT	:= aItensVenda[nI][nPosQuant]
			SL2->L2_VRUNIT	:= aItensVenda[nI][nPosVlrUni]
			SL2->L2_VLRITEM	:= Round((aItensVenda[nI][nPosQuant]*aItensVenda[nI][nPosVlrUni]),nDecs)
			SL2->L2_LOCAL	:= aItensVenda[nI][nPosLocal]
			SL2->L2_UM		:= aItensVenda[nI][nPosUM]
			SL2->L2_DESC	:= aItensVenda[nI][nPosPerDes]
			SL2->L2_VALDESC	:= aItensVenda[nI][nPosDesc]
			SL2->L2_TES		:= aItensVenda[nI][nPosTes]
			SL2->L2_CF		:= aItensVenda[nI][nPosCF]
			SL2->L2_VENDIDO	:= "S"
			If SL2->( FieldPos("L2_ITEMSD1")) > 0
				SL2->L2_ITEMSD1 := "000000"       
			EndIf
			If lFiscal
				SL2->L2_DOC		:= cNumNota
				SL2->L2_SERIE	:= cSerie
			Else
				SL2->L2_DOC		:= aNotas[nNotaAtu+1][2]
				SL2->L2_SERIE	:= aNotas[nNotaAtu+1][1]
			Endif
			SL2->L2_PDV 	:= SL1->L1_PDV
			SL2->L2_EMISSAO	:= dDataBase
			SL2->L2_STATUS 	:= ""
			SL2->L2_TABELA 	:= aItensVenda[nI][nPosTabela]
			SL2->L2_VEND	:= aItensVenda[nI][23]			
			If ( nVend := ASCAN( aVendedor, { |x| x[1] = SL2->L2_VEND } ) ) == 0
				Aadd(aVendedor, {SL2->L2_VEND, 0, 0, 0, 0, "", "", 0, {} } )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha desconto no total proporcionaliza nos itens.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SL1->L1_DESCONT > 0
				//Verifica quanto esse item corresponde no total da venda
				nPerVend  := Round((((aItensVenda[nI][2] * aItensVenda[nI][8]) * 100) / (SL1->L1_VALMERC)),2)
				//Realiza esse calculo para evitar que o desconto nao seja dado na
				//sua totalidade
				nSomPerVen+= nPerVend
				If nI == Len(aItensVenda) .AND. nSomPerVen <> 100
					nPerVend += If(nSomPerVen < 100,(100-nSomPerVen),-1*(nSomPerVen-100))
				EndIf
				//Calcula a proporcao do desconto
				SL2->L2_DESCPRO := Round((SL1->L1_DESCONT * nPerVend) / 100,nDecs)
				SL2->L2_VLRITEM -= SL2->L2_DESCPRO
				SL2->L2_VRUNIT  := Round(SL2->L2_VLRITEM / SL2->L2_QUANT,nDecs)
				nVlrItem         := Round(SL2->L2_VRUNIT * SL2->L2_QUANT,nDecs)
				If nVlrItem > (SL2->L2_VLRITEM)
					// Subtrai a diferenca do Desconto proporcional
					SL2->L2_DESCPRO -= (nVlrItem - SL2->L2_VLRITEM)
					// Acerta o Total do Item
					SL2->L2_VLRITEM := nVlrItem
				ElseIf nVlrItem < (SL2->L2_VLRITEM)
					// Soma a diferenca do Desconto proporcional
					SL2->L2_DESCPRO += (SL2->L2_VLRITEM - nVlrItem)
					// Acerta o Total do Item
					SL2->L2_VLRITEM := nVlrItem
				EndIf
			EndIf
			SB1->( dbSetOrder(1) )
			SB1->( MsSeek( xFilial("SB1")+SL2->L2_PRODUTO ) )
			
			SF4->( dbSetOrder(1) )
			SF4->( MsSeek( xFilial("SF4")+SL2->L2_TES) )
			
			MsUnLock()
			If nI == 1
				nPrimeiro := Recno()
			EndIf
			nValMerc += SL2->L2_VLRITEM
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha Acrescimo no total proporcionaliza nos itens.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nJuros > 0
			RecLock("SL2",.F.)
			If cPaisLoc == "BRA"
				nAcresc := SL2->L2_VLRITEM * nJuros / 100
			Else
				If nI == Len(aItensVenda)
					nAcresc	 :=	aDadosJur[1] - nAcrAcum    //Acrescimo pela diferenca para o ultimo
				Else                                        //item para evitar problemas de arredondamento
					nAcresc  := Round((SL2->L2_VLRITEM/SL1->L1_VLRLIQ) * aDadosJur[1],nDecs)
					nAcrAcum += nAcresc
				Endif
			EndIf
			SL2->L2_VLRITEM := NoRound(SL2->L2_VLRITEM + nAcresc,nDecs)
			SL2->L2_VRUNIT  := NoRound(SL2->L2_VRUNIT + (nAcresc / SL2->L2_QUANT),nDecs)
			MsUnLock()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona localizadao ao SL2             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SL2",.F.)
		SL2->L2_LOTECTL	:= aItensVenda[nI][24]
		SL2->L2_NLOTE	:= aItensVenda[nI][25]
		SL2->L2_LOCALIZ	:= aItensVenda[nI][26]
		SL2->L2_NSERIE  := aItensVenda[nI][27]
		SL2->L2_BCONTA  := aItensVenda[nI][28]
		SL2->L2_CUSTO1 	:= 0
		SL2->L2_CUSTO2 	:= 0
		SL2->L2_PRCTAB 	:= aItensVenda[nI][nPosPrcTab]
		MsUnLock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma os totais dos Itens no SL2 para    ³
		//³ acerto da Diferenca no ultimo produto.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotVlrItem += SL2->L2_VLRITEM
	Next nI

	If cPaisLoc == "BRA"

		SL2->( DbGoto( nPrimeiro ) )
		While SL1->L1_DESCONT > nDif .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM .AND. SL2->( !EOF() )

			RecLock("SL2",.F.)
			If ((SL2->L2_VLRITEM - (SL1->L1_DESCONT - nDif))/SL2->L2_QUANT) < 0.01
				SL2->L2_VRUNIT  := 0.01
				nDif            -= (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
				SL2->L2_DESCPRO += (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
				SL2->L2_VLRITEM := (SL2->L2_VRUNIT * SL2->L2_QUANT)
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acerto do totais dos itens considerando ³
				//³ a diferenca no desconto.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotVlrItem     -= ( SL1->L1_DESCONT - nDif )
				
				SL2->L2_DESCPRO += ( SL1->L1_DESCONT - nDif )
				SL2->L2_VLRITEM -= ( SL1->L1_DESCONT - nDif )
				SL2->L2_BASEICM -= ( SL1->L1_DESCONT - nDif )
				SL2->L2_VRUNIT  := NoRound(L2_VLRITEM / L2_QUANT,nRndFat)
				nDif            := SL1->L1_DESCONT
			EndIf
			MsUnLock()
			SL2->( DBSkip() )
		End
		
		If SL1->L1_DESCONT > nDif
			RecLock("SL1",.F.)
			SL1->L1_DESCONT -= NoRound(SL1->L1_DESCONT - nDif ,nDecs)
			SL1->L1_VLRLIQ += NoRound(SL1->L1_DESCONT - nDif ,nDecs)
			If SuperGetMV("MV_ARREFAT") == "S"
				SL1->L1_DESCNF := Round((SL1->L1_DESCONT / SL1->L1_VLRTOT)*100,nDecs)
			Else
				SL1->L1_DESCNF := NoRound((SL1->L1_DESCONT / SL1->L1_VLRTOT)*100,nDecs)
			EndIf
			MsUnLock()
		EndIf
	Else
		If SL1->L1_DESCONT > 0
			DBSelectArea("SL2")
			SL2->( DBSetOrder(1) )
			SL2->( DbGoto(nPrimeiro) )
			nDesct := 0
			While SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM .AND. SL2->( !Eof() )
				nDesct += SL2->L2_DESCPRO
				SL2->( DBSkip() )
			End
			nDif := SL1->L1_DESCONT - nDesct
			// Aplica a diferenca de modo que cada item nao fique menor que 0.01
			SL2->( DbGoto( nPrimeiro ) )
			While !nDif == 0 .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM .AND. SL2->( !Eof() )
				Reclock( "SL2" ,.F.)
				If NoRound((SL2->L2_VLRITEM - nDif) / SL2->L2_QUANT,nDecs) < (1/(10**nDecs))
					// Se o valor do item e' pequeno faz o ajuste deixando 1 centavo no VrUnit
					SL2->L2_VRUNIT := (1/(10**nRndItem))
					// Subtrai da variavel somente a diferenca que sera ajustada aqui.
					nDif -= (SL2->L2_VLRITEM - (L2_VRUNIT * L2_QUANT))
					// Adiciona ao desconto proporcional a diferenca que foi utilizada aqui.
					SL2->L2_DESCPRO += (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
					// Recalcula o valor total do item de acordo com o VrUnit*Qtd
					SL2->L2_VLRITEM := (SL2->L2_VRUNIT * SL2->L2_QUANT)
				Else
					// Se o valor do item permite entao faz o ajuste total
					// Soma a diferenca no desconto desse item porque o ajuste sera feito aqui
					SL2->L2_DESCPRO += nDif
					// Se aumentou o desconto entao diminui o valor do item na mesma proporcao
					SL2->L2_VLRITEM -= nDif
					nValMerc        -= nDif
					// Recalcula o valor unitario do item de acordo com o VrTotItem/Qtd
					SL2->L2_VRUNIT  := NoRound(SL2->L2_VLRITEM / SL2->L2_QUANT,nRndItem)
					// Como toda a diferenca foi utilizada entao zera a variavel para sair do laco (while).
					nDif := 0
				EndIf
				MsUnlock()
				SL2->( DBSkip() )
			End
		EndIf
		SL2->( DBSetOrder(1) )		
		SL2->( DbGoto( nPrimeiro ) )
		aImpVarSF2  := {}
		While SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM .AND. SL2->( !Eof() )
			nX ++
			If SL1->L1_DESCONT > 0
				aImpVarSD2[1] := SL2->L2_QUANT
				aImpVarSD2[2] := SL2->L2_VRUNIT
				aImpVarSD2[3] := SL2->L2_VLRITEM+SL2->L2_DESCPRO
				aImpVarSD2[4] := 0.00
				aImpVarSD2[5] := 0.00
				aImpVarSD2[6] := {}
				If cPaisLoc == "COL"
					aImpVarSD2[7] := SA1->A1_CGC // NIT Terceros
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Recalcular os Impostos para considerar os descontos...      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//Caso tenha sido dado um acrescimo os impostos ja foram
				//devidamente recalculados.
				If nJuros == 0
					CalcTesxIp( "S",SL2->L2_VLRITEM+SL2->L2_DESCPRO, SL2->L2_VRUNIT*SL2->L2_QUANT,SL2->L2_PRODUTO,1,nX,"RAPIDA" ,SL2->L2_DESCPRO,nTotalDesc)
					//Altera no array aImps a posicao referente aos impostos do
					//produto.
					aImpVarSD2[3] := SL2->L2_VLRITEM
					aImps[nX]     := aClone(aImpVarSD2)
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar os Impostos gerados atrav‚s do Roteiro de c lculo da ³
			//³ Amarra‡ao Tes X Impostos...								    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("SL2",.F.)
			For nCA := 1 To Len( aImps[ nX ][6] )
				If SUBSTR( aImps[ nX ][6][ nCA ][5], 2, 1) == "1"
					nImpostoFat += aImps[ nX ][6][ nCA ][4]
				EndIf
				If SUBSTR( aImps[ nX ][6][ nCA ][7], 3, 7) == "_BASIMP"
					cCampo := "L2" + SUBSTR( aImps[ nX ][6][ nCA ][7], 3, 8)
					If FieldPos( cCampo ) > 0
					   If lNoArredImp
						  SL2->( FieldPut( FieldPos( cCampo ), aImps[ nX ][6][ nCA ][3] ) )					   
					   Else
						  SL2->( FieldPut( FieldPos( cCampo ), Round( aImps[ nX ][6][ nCA ][3], nDecs) ) )
					   EndIf	  
					Endif
				EndIf
				If SUBSTR( aImps[ nX ][6][ nCA ][6], 3, 7) == "_VALIMP"
					cCampo := "L2" + SUBSTR( aImps[ nX ][6][ nCA ][6], 3, 8)
					If FieldPos( cCampo ) > 0
					   If lNoArredImp
						  SL2->( FieldPut( FieldPos( cCampo ), aImps[ nX ][6][ nCA ][4]) )					   				
					   Else
						  SL2->( FieldPut( FieldPos( cCampo ), Round( aImps[ nX ][6][ nCA ][4], nDecs) ) )
					   EndIf	  
					Endif
					cCampo := "L2_ALQIMP" + SUBSTR( aImps[ nX ][6][ nCA ][6], 10, 1 )
					If FieldPos( cCampo ) > 0
						SL2->( FieldPut( FieldPos( cCampo ), aImps[ nX ][6][ nCA ][2]) )
					Endif
				EndIf
			Next nCA
			MsUnlock()
            //Prepara o array aImpVarSF2 para a gravacao dos impostos no arquivo SL1
			For nCA := 1 To Len( aImps[ nX ][6] )
			    //Campo de valor do imposto
			    If ( nE := aScan( aImpVarSF2,{|x| x[1] == aImps[nX][6][nCA][8] } ) ) == 0
				   AAdd( aImpVarSF2, { aImps[nX][6][nCA][8], 0 } )
				   nE := Len( aImpVarSF2 )
			    End
				aImpVarSF2[nE][2] += aImps[nX][6][nCA][4]

			    //Campo de base do imposto
			    If ( nE := aScan( aImpVarSF2,{|x| x[1] == aImps[nX][6][nCA][9] } ) ) == 0
				   AAdd( aImpVarSF2, { aImps[nX][6][nCA][9], 0 } )
				   nE := Len( aImpVarSF2 )
			    End
				aImpVarSF2[nE][2] += aImps[nX][6][nCA][3]			
			Next nCA

			SL2->(DbSkip())
		End

        If lNoArredImp
           //Arredonda os valores totais de base e valor de imposto de acordo com o moeda
           For nY := 1 to Len(aImpVarSF2)   
              aImpVarSF2[nY][2]	:=	Round(NoRound(aImpVarSF2[nY][2],nDecs+1),nDecs)   
           Next nY
        EndIf   
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar os totais dos impostos em SL1...                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SL1",.F.)
	    For nCA := 1 To Len( aImpVarSF2 )
		   nPosCpo := SL1->(FieldPos("L1_"+Substr(aImpVarSF2[nCA,1],4)))
		   If nPosCpo > 0
		      SL1->(FieldPut(nPosCpo, 0))
		   EndIf   
	    Next nCA
	
	    For nCA := 1 To Len( aImpVarSF2 )
		   nPosCpo := SL1->(FieldPos("L1_"+Substr(aImpVarSF2[nCA,1],4)))
		   If nPosCpo > 0
		      SL1->(FieldPut(nPosCpo,aImpVarSF2[nCA,2]))
		   EndIf   
	    Next nCA			
		MsUnLock()
				
		//Realiza o ajuste do valor da mercadoria caso exista desconto/acrescimo
		//sobre o total da venda.
		If (SL1->L1_DESCONT > 0 .OR. SL1->L1_JUROS > 0)
			RecLock("SL1",.F.)
			SL1->L1_VALMERC := nValMerc+aDadosJur[1]
			SL1->L1_VLRLIQ  := nValMerc+aDadosJur[1]
			MsUnLock()
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerto do Valor unitario e base do ICM  ³
	//³ com base no arquivo SL1, somente nos    ³
	//³ casos em que ha acrescimo.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores de Substituicao Tributaria nao podem ser rateados nos itens   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotSubTrib := 0
	aEval( aItensVenda,{|ExpA1| nTotSubTrib += ExpA1[nPosSubTrib]} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada para a grava‡Æo do campo SL2->L2_LOCAL  ³
	//³ com um LOCAL diferente de "01"                           ³
	//³  Solicitado pelo cliente Centro Est. Vida.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLL2Local
		ExecBlock("LL2LOCAL",.F.,.F.,{cOrcam})
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao da forma de pagamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len(aParcelas)
		RecLock("SL4",.T.)
		SL4->L4_FILIAL 		:= xFilial("SL4")
		SL4->L4_NUM 		:= SL1->L1_NUM
		SL4->L4_DATA		:= aParcelas[ni][1]
		SL4->L4_VALOR		:= aParcelas[nI][2]
		SL4->L4_FORMA		:= aParcelas[nI][3]
		SL4->L4_ADMINIS		:= aParcelas[nI][4]
		SL4->L4_NUMCART		:= aParcelas[nI][5]
		SL4->L4_AGENCIA		:= aParcelas[nI][6]
		SL4->L4_CONTA		:= aParcelas[nI][7]
		SL4->L4_RG			:= aParcelas[nI][8]
		SL4->L4_TELEFON		:= aParcelas[nI][9]
		SL4->L4_TERCEIR		:= aParcelas[nI][10]
		SL4->L4_OBS 		:= ""
		If cPaisLoc <> "BRA"
			SL4->L4_MOEDA  := aParcelas[nI][11]
		EndIf
		SL4->L4_COMP  := aParcelas[nI][12]
		MsUnLock()
	Next nI
	
	If cPaisLoc <> "BRA"
		For nC := 1 To MoedFin()
			If &("SL1->L1_TROCO"+Alltrim(Str(nC))) > 0
				AtuaTroco(&("SL1->L1_TROCO"+Alltrim(Str(nC))),nC)
			EndIf
		Next nC
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera vetor aVendas para atualizar o SD2 e SF2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aVendas := {}
	DBSelectArea( "SL2" )
	SL2->( DBSetOrder(1) )
	SL2->( MsSeek( xFilial("SL2") + cOrcam ) )
	nItens := 0
	cFirst := cNumNota
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda o primeiro tes para utilizacao posterior ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTes := SL2->L2_TES
	
	While SL2->( !Eof() ) .AND. xFilial("SL2") == SL2->L2_FILIAL .AND. SL2->L2_NUM == SL1->L1_NUM
		AADD(aVendas,{	L2_PRODUTO		,;
						L2_DESCPRO		,;
						L2_VALDESC		,;
						L2_TES,L2_UM	,;
						L2_QUANT		,;
						L2_VRUNIT		,;
						L2_VALICM		,;
						L2_CF			,;
						L2_DESC			,;
						L2_DOC			,;
						L2_EMISSAO		,;
						L2_SERIE		,;
						L2_BASEICM		,;
						L2_LOCAL		,;
						L2_ITEM			,;
						L2_VALIPI		,;
						L2_VALISS		,;
						L2_VLRITEM		,;
						SL2->(Recno())	,;
						0				,;
						SL2->L2_DESCPRO	,;
						SL2->L2_PRCTAB	,;
						L2_TABELA})
		SL2->( DBSkip() )
	End
	
	cItenf := Repl("0",TamSx3("L2_ITEM")[1])
	For nI := 1 to Len(aVendas)
		SL2->( DbGoto( aVendas[ nI ][20] ) )
		
		DBSelectArea( "SF4" )
		If SF4->( MsSeek( xFilial("SF4") + aVendas[ nI ][4] ) )
			nItens ++
			If nItens > nMaxItens
				If cPaisLoc <> "BRA"
				    //Controle dos impostos variaveis para multiplas faturas
					For nCont := (nI-1) To nPosAux Step -1
						AAdd(aImpsSF2,aClone(aImps[nCont]))
					Next nCont
					nPosAux := nI					
				EndIf
				cItenfSD2 := Repl("0",TamSx3("D2_ITEM")[1])
				If !lFiscal
					nNotaAtu ++
					cSerie := aNotas[nNotaAtu][1]
					cNumNota := aNotas[nNotaAtu][2]
					cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("F2_DOC")[1] )					
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Chama a funcao de gravacao do SF2 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FechaSF2(	lFirst		, nICMF2		, nBsICMF2		, nIPIF2		,;
							nBSIPIF2	, nVlMF2		, nBsISSF2		, nISSF2		,;
							nDESCF2		, cFirst		, 				, @lEntrou		,;
							nVlIcmRetF2	, nBsIcmRetF2	, @lImpCupFis	, nImpostoFat	,;
							nMoedaCor	, nSmIcmRetF2	, aNotas		, nNotaAtu		,;
							Nil			, cTipoDocCF	, cNumDocCF		, cClienteCF	,;
							cEnderCF)
				
				If cPaisLoc <> "BRA"
				   If Len(aLivro) > 0
				      GravaLivro(@aLivro,cSerie,cNumNota)
				   EndIf				
				   aImpsSF2 := {}
				EndIf
				
				nSmIcmRetF2 := 0
				nBsIcmRetF2 := 0
				nVlIcmRetF2 := 0
				nIcmf2		:= 0
				nIssf2		:= 0
				nBsIcmF2 	:= 0
				nIPIF2		:= 0
				nBsIPIF2 	:= 0
				nVlmF2		:= 0
				nBsISSF2 	:= 0
				nISSF2		:= 0
				nDescF2		:= 0
				aLivro      := {}
				If lFirst
					RecLock("SL1",.F.)
					SL1->L1_MULTNOT := "S"
					MsUnlock()
				EndIf
				nItens := 1
				lFirst := .F.
			EndIf
			If !lFiscal
				Reclock("SL2")
				SL2->L2_DOC := aNotas[nNotaAtu+1][2]
				MsUnlock()
			Endif
			aCusto := {}
			
			DBSelectArea("SB1")
			SB1->( DbSetOrder(1) )
			SB1->( MsSeek( xFilial("SB1") + aVendas[ nI ][1] ) )
			
			SF2->(dbSetOrder( 1 ))
			cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSX3("F2_DOC")[1] )
			If ! SF2->( MsSeek( xFilial( "SF2" )+ cNumNota + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA ) )
				RecLock( "SF2", .T. )
				SF2->F2_FILIAL  := xFilial( "SF2" )
				SF2->F2_DOC     := cNumNota
				SF2->F2_SERIE   := SL1->L1_SERIE
				SF2->F2_CLIENTE := SL1->L1_CLIENTE
				SF2->F2_LOJA    := SL1->L1_LOJA
				MsUnlock()
			EndIf
			Reclock( "SD2",.T.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Descricao dos Itens do Array (aVendas)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			/*
			01 - Produto
			02 - Descricao
			03 - Valor desconto
			04 - Tes
			05 - Unidade de Medida
			06 - Quantidade
			07 - Valor Unitario
			08 - Valor do Icm
			09 - Cf
			10 - Desconto em %
			11 - Numero da NF
			12 - Data de Emissao
			13 - Serie da nota
			14 - Base de Icm
			15 - Local
			16 - Item
			17 - Valor do Ipi
			18 - Valor do Iss
			19 - Valor total do item
			20 - recno do sl2
			21 - Zero
			22 - Desconto Proporcional
			23 - Preco de Tabela
			24 - Tabela de preco utilizada no item
			*/
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravacao do SD2 para integracao com outros m¢dulos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cProxNum 		:= ProxNum()
			SD2->D2_FILIAL	:= xFilial("SD2")
			SD2->D2_COD		:= aVendas[nI,1]
			SD2->D2_UM		:= aVendas[nI,5]
			SD2->D2_QUANT	:= aVendas[nI,6]
			SD2->D2_VALIPI	:= aVendas[nI,17]
			SD2->D2_PRCVEN	:= aVendas[nI,07]
			
			If SuperGetMV("MV_ARREFAT")== "S"
				SD2->D2_VALACRS := Round(((aVendas[nI,23]-(aVendas[nI,02]+aVendas[nI,03])) * nTxJuros)/100,nRndFat)
			Else
				SD2->D2_VALACRS := NoRound(((aVendas[nI,23]-(aVendas[nI,02]+aVendas[nI,03])) * nTxJuros)/100,nRndFat)
			EndIf				
						
			SD2->D2_TOTAL	:= Round(aVendas[nI,19],nDecs)
			SD2->D2_VALICM	:= aVendas[nI,8] + aVendas[nI,18]
			SD2->D2_TES		:= aVendas[nI,4]
			SD2->D2_CF		:= aVendas[nI,9]
			SD2->D2_CLIENTE := SL1->L1_CLIENTE
			SD2->D2_LOJA	:= SL1->L1_LOJA
			SD2->D2_DOC		:= SL2->L2_DOC
			SD2->D2_PDV		:= SL1->L1_PDV
			SD2->D2_EMISSAO	:= dDataBase
			SD2->D2_GRUPO	:= SB1->B1_GRUPO
			SD2->D2_PESO 	:= SB1->B1_PESO
			SD2->D2_SERIE	:= SL1->L1_SERIE
			SD2->D2_PRUNIT	:= aVendas[nI,23]
			SD2->D2_BASEICM	:= aVendas[nI,14]
			SD2->D2_LOCAL	:= aVendas[nI,15]
			SD2->D2_TIPO	:= "N"
			cIteNfSD2		:= SomaIt(cIteNfSD2)
			SD2->D2_ITEM	:= cIteNfSD2
			SD2->D2_ITEMPV	:= SL2->L2_ITEM
			SD2->D2_IPI 	:= If(SF4->F4_IPI == "S",SB1->B1_IPI,0)
		    SD2->D2_BASEIPI	:= aItensVendas[nI][20]		
			SD2->D2_TP		:= SB1->B1_TIPO
			SD2->D2_NUMSEQ	:= cProxNum
			SD2->D2_EST		:= SA1->A1_EST
			SD2->D2_DESCON	:= aVendas[nI,3] + aVendas[nI,22]
			SD2->D2_CLASFIS := ( SubStr(SB1->B1_ORIGEM, 1, 1) + SF4->F4_SITTRIB )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava numero da serial - atualizacao da localizacao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SD2->D2_NUMSERIE   := SL2->L2_NSERIE
			SD2->D2_LOTECTL    := SL2->L2_LOTECTL
			SD2->D2_NUMLOTE    := SL2->L2_NLOTE
			SD2->D2_LOCALIZ    := SL2->L2_LOCALIZ
			
			nDescD2 := ((SL2->L2_DESCPRO + SL2->L2_VALDESC) * 100) / (SL2->L2_PRCTAB * SL2->L2_QUANT)
			
			If cPaisLoc <> "BRA"
			    nDescD2  := Round(((SL2->L2_DESCPRO + SL2->L2_VALDESC) * 100) / (SL2->L2_PRCTAB * SL2->L2_QUANT),nRndFat)
				If nDescD2 > 100.00
					nDescD2 := 100.00
				Endif
			Else
				If nDescD2 > 99.99
					nDescD2 := 99.99
				Endif
			EndIf
			
			SD2->D2_DESC := nDescD2
			
			If cPaisLoc == "BRA"
				If SF4->F4_ISS = "S"
					SD2->D2_PICM	:= If(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,SuperGetMV("MV_ALIQISS"))
					SD2->D2_CODISS 	:= SB1->B1_CODISS
					nBsISSF2 		+= SD2->D2_TOTAL
					nIssF2			+= SD2->D2_VALICM
					SD2->D2_ALIQISS := SD2->D2_PICM
					SD2->D2_BASEISS	:= SD2->D2_TOTAL
					SD2->D2_VALISS	:= SD2->D2_VALICM
				Else
					nAliqIcms := lj220VerIcm( VAL( aVendas[ nI ][16] ) )
					SD2->D2_PICM := nAliqIcms
					nIcmF2       += SD2->D2_VALICM
					nBsIcmF2     += SD2->D2_BASEICM
				EndIf
				*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				*³Caso Exista ICM Retido na Fonte e Cliente Tipo "S"olidario Grava ³
				*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPICMRET := SB1->B1_PICMRET
				cGRTRIB  := SB1->B1_GRTRIB
				If SA1->A1_TIPO $ SuperGetMV("MV_TPSOLCF") .OR. ( SA1->A1_TIPO == "S" )
					aIcmsSol := LjIcmsSol( aVendas[ nI ][19], aVendas[ nI ][6], aVendas[ nI ][7] )
					
					SD2->D2_BRICMS  := aIcmsSol[1]
					SD2->D2_ICMSRET := aIcmsSol[2]
					nBsIcmRetF2 +=  SD2->D2_BRICMS
					nVlIcmRetF2 +=  SD2->D2_ICMSRET
				EndIf
				If !SF4->F4_INCSOL == "N"
					nSmIcmRetF2 +=  SD2->D2_ICMSRET
				EndIf
				
				IF SD2->D2_IPI > 0
					If SuperGetMV("MV_IPIBRUT") == "S"
						nBsIPIF2 += ( SD2->D2_TOTAL + SD2->D2_DESCON )
					Else
						nBsIPIF2 += SD2->D2_TOTAL
					EndIf
					nIPIF2 += SD2->D2_VALIPI
				EndIf
			Else
				cEspecie := If(lImpCupFis, "CF", MVNOTAFIS)
				
				SD2->D2_ESPECIE := cEspecie
				SD2->D2_TIPODOC := "01" 				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava os valores dos impostos no SD2         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nCA := 1 To Len(aImps[ nI ][6])
					If SUBSTR( aImps[ nI ][6][ nCA ][7], 3, 7 ) == "_BASIMP"
						cCampo := "D2" + SUBSTR( aImps[ nI ][6][ nCA ][7], 3, 8)
						If FieldPos(cCampo) > 0
						   If lNoArredImp                                                                       
							  SD2->( FieldPut( FieldPos( cCampo ), aImps[ nI ][6][ nCA ][3] ) )							  						   
						   Else
							  SD2->( FieldPut( FieldPos( cCampo ), Round( aImps[ nI ][6][ nCA ][3], nDecs) ) )							  
						   EndIf	  
						Endif
					EndIf
					If SUBSTR( aImps[ nI ][6][ nCA ][6], 3, 7) == "_VALIMP"
						cCampo := "D2" + SUBSTR( aImps[ nI ][6][ nCA ][6], 3, 8)
						If FieldPos(cCampo) > 0
						   If lNoArredImp                                                                       						
							  SD2->( FieldPut( FieldPos( cCampo ), aImps[ nI ][6][ nCA ][4] ) )						   
						   Else
							  SD2->( FieldPut( FieldPos( cCampo ), Round( aImps[ nI ][6][ nCA ][4], nDecs) ) )
						   EndIf	  
						Endif
						cCampo := "D2_ALQIMP" + SUBSTR( aImps[ nI ][6][ nCA ][6], 10, 1)
						If FieldPos(cCampo) > 0
							SD2->( FieldPut( FieldPos( cCampo ), aImps[ nI ][6][ nCA ][2] ) )
						Endif
					EndIf
				Next nCA
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Qdo for pais Mexico nao podera ser gerado livro fiscal on-line³
				//³para cupom fiscal. A geracao sera feita na rotina de Factura  ³
				//³Global.                                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc <> "MEX" .OR. (cPaisLoc == "MEX" .AND. !lImpCupFis)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera o Livro Fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aLivro := GetBook( @aGetBook, aImps[ nI ], "V", nTaxaMoeda, aLivro, "S" )
				EndIf
			EndIf
			
			nVlmf2			 += SD2->D2_TOTAL
			nDescF2			 += SD2->D2_DESCON
			SD2->D2_ORIGLAN  := "LO"
			
			For i:=1 to Len(aVendedor)
				&("SD2->D2_COMIS"+Str(I,1)) := AvaliaComis(@aVendedor,I,D2_COD,D2_CLIENTE,D2_TOTAL)
			Next i
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava arquivo de demandas SB3 ao gerar SD2 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LjGrvSB3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o TES atualize o estoque ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "S"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pega os 5 custos medios finais ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aCM := PegaCMAtu(SD2->D2_COD,SD2->D2_LOCAL,SD2->D2_TIPO )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava o custo da nota fiscal de entrada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aCusto := GravaCusD2(aCM,SD2->D2_TIPO)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o saldo final (VFIM) com os dados do SD2 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				B2AtuComD2(aCusto,,,.F.)
			EndIf
			If cPaisLoc <> "BRA"  //Localizacoes 17/05/2000
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera Lancamento Contabeis a nivel de itens        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lLancPad10
					nTotal+=DetProva(nHdlPrv,"610","LOJA220",cLoteFat)
				Endif
			Endif
		EndIf
		MsUnlockAll( )
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao de gravacao do SF2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItens > 0
		If !lFiscal
			nNotaAtu ++
			cSerie   := aNotas[nNotaAtu][1]
			cNumNota := aNotas[nNotaAtu][2]
		Endif
		If cPaisLoc <> "BRA"
			For nCont := Len(aImps) To nPosAux Step -1
				AAdd(aImpsSF2,aClone(aImps[nCont]))
			Next nCont
		EndIf
		FechaSF2(	lFirst		, nICMF2		, nBsICMF2	 , nIPIF2		,;
					nBSIPIF2	, nVlMF2		, nBsISSF2	 , nISSF2		,;
					nDESCF2		, cFirst		, .T.		 , @lEntrou		,;
					nVlIcmRetF2	, nBsIcmRetF2	, @lImpCupFis, nImpostoFat	,;
					nMoedaCor	, nSmIcmRetF2	, aNotas	 , nNotaAtu,Nil	,;
					cTipoDocCF	, cNumDocCF		, cClienteCF , cEnderCF)
	EndIf
	
	If cPaisLoc <> "BRA"  //Localizacoes 17/05/2000
		DBSelectArea("SF2")
		SF2->( DBSetOrder(1) )
		cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSX3("F2_DOC")[1] )		
		SF2->( MsSeek( xFilial("SF2") + cNumNota + cSerie) )
		If SF2->( Found() )
			If lLancPad20
				nTotal += DetProva(nHdlPrv,"620","LOJA220",cLoteFat)
				If nTotal > 0
					RecLock("SF2",.F.)
					SF2->F2_DTLANC := dDatabase
					MsUnlock()
				Endif
			Endif
		Endif
 	    If Len(aLivro) > 0
		   GravaLivro(@aLivro,cSerie,cNumNota)
		EndIf		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza dados do cliente somente se for diferente do cliente padrao       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SA1->( MsSeek( xFilial("SA1") + cCliente + cLojaCli ) )
	   If cCliente + cLojaCli <> SuperGetMV("MV_CLIPAD") + SuperGetMV("MV_LOJAPAD")
		  Reclock( "SA1" ,.F.)
			  SA1->A1_MCOMPRA := If(SL1->L1_VLRLIQ > SA1->A1_MCOMPRA, Round( xMoeda( SL1->L1_VLRLIQ, nMoedaCor, 1, SL1->L1_EMISSAO, nDecs1+1, nTaxaMoeda), nDecs1), SA1->A1_MCOMPRA )
			  SA1->A1_NROCOM  := SA1->A1_NROCOM+1
			  SA1->A1_ULTCOM  := SL1->L1_EMISNF
			  SA1->A1_PRICOM  := If( EMPTY( SA1->A1_PRICOM ), SL1->L1_EMISNF, SA1->A1_PRICOM )
			  SA1->A1_VACUM   += Round( xMoeda( SL1->L1_VLRLIQ, nMoedaCor, 1, SL1->L1_EMISSAO, nDecs1+1, nTaxaMoeda), nDecs1)
		  MsUnlock()
	   EndIf
	Endif

	If lTPAbISS .AND. npValISS > 0 .AND. lAbatDinh
		nDinheiro += NoRound(( npValISS / Len(aParcelas) ), 2)
		lTipFin   := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava‡ao da comissao do vendedor/ Gerente / Supervisor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotNFISS := SL1->L1_VALISS
	nImpostos := If( ! lTipFin .AND. GetNewPar("MV_RTIPFIN",.F.), nQParcela, 1 )
	nNParc    := 0
	j         := 0              
	
	If nModulo == 72
  	 lRetLJTES := KEXF580(cTes)
  		If ValType(lRetLJTES) <> "L"
 			lRetLJTES := .T.
		Endif
  	EndIf

	If ExistBlock("LJTES",,.T.)
  	 lRetLJTES := ExecBlock("LJTES",.F.,.F.,cTes)
  	 	If ValType(lRetLJTES) <> "L"
 			lRetLJTES := .T.
		Endif
	EndIf
		
	If nCheques > 0 .AND.lRetLJTES
		For i:=1 To nQParcela
			If cSimbCheq $ Trim(aParcelas[i][3])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria caixa p/ tratamento multi-moeda  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lCxEstrang := .F.
				If cPaisLoc <> "BRA" .AND. aParcelas[i][11] > 1
					lCxEstrang := .T.
					VerifCaixa(aParcelas[i][11],xNumCaixa())
				EndIf
				nNParc++
				nDecs := MsDecimais(aParcelas[i][11])
				j:=j+1
				cBanco		 := aParcelas[i][4]
				cNumCheque	 := aParcelas[i][5]
				cConta		 := aParcelas[i][6]
				cAgencia 	 := aParcelas[i][7]
				cRG			 := aParcelas[i][8]
				cTelefone	 := aParcelas[i][9]
				nValorCheque := aParcelas[i][2]
				dDataVencto  := aParcelas[i][1]
				Reclock( "SE1",.T.)
				SE1->E1_FILIAL  := cFilial
				SE1->E1_FILORIG := SL1->( xFilial( "SL1" ))
				SE1->E1_PREFIXO := SF2->F2_PREFIXO
				SE1->E1_NUM 	:= SL1->L1_DOC
				SE1->E1_PORTADO := xNumCaixa()
				If !lCxEstrang
					SE1->E1_AGEDEP  := aDadosBanc[1]
				Else
					SE1->E1_AGEDEP  := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
				EndIf
				SE1->E1_CONTA		:= aDadosBanc[2]
				SE1->E1_PARCELA 	:= LJParcela( j, c1DUP )
				SE1->E1_VALOR		:= Round(nValorCheque,nDecs)
				SE1->E1_VLRREAL 	:= Round(nValorCheque,nDecs)
				SE1->E1_SALDO		:= Round(nValorCheque,nDecs)
				SE1->E1_VLCRUZ  	:= xMoeda(SE1->E1_SALDO,aParcelas[i][11],1,dDatabase,nDecs+1,If(nMoedaCor==aParcelas[i][11],nTaxaMoeda,0))
				SE1->E1_MOEDA   	:= aParcelas[i][11]
				SE1->E1_VENCTO  	:= dDataVencto
				SE1->E1_VENCREA 	:= DataValida(dDataVencto,.T.)
				SE1->E1_EMISSAO 	:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_EMIS1		:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_CLIENTE 	:= SL1->L1_CLIENTE
				SE1->E1_NOMCLI  	:= SA1->A1_NREDUZ
				SE1->E1_TIPO	 	:= MVCHEQUE
				SE1->E1_VENCORI 	:= dDataVencto
				SE1->E1_SITUACA 	:= IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,MVCHEQUE,xNumCaixa()),"0")
				SE1->E1_NATUREZ 	:= &(SuperGetMV("MV_NATCHEQ"))
				SE1->E1_LOJA	 	:= SL1->L1_LOJA
				SE1->E1_NUMNOTA 	:= cNumCheque
				SE1->E1_SERIE	 	:= SL1->L1_SERIE
				SE1->E1_STATUS  	:= "A"
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DBSelectArea("SED")
				dbSetOrder(1)
				MsSeek(xFilial("SED")+SE1->E1_NATUREZ)            
				
				If SED->ED_CALCISS=="S"
					SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
					nRestISS        += SE1->E1_ISS
	
					If i == nImpostos
						SE1->E1_ISS += ( nTotNFISS - nRestISS )
						nTotNFISS   := nRestISS := 0
					EndIf
				Endif

				If cPaisLoc <> "BRA"
					SE1->E1_BCOCHQ := cBanco
					SE1->E1_AGECHQ := cAgencia
					SE1->E1_CTACHQ := cConta
				EndIf
				For nVend := 1 To Len(aVendedor)
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				SE1->E1_ORIGEM  := FunName()
				SE1->E1_MULTNAT	:= "2"
				SE1->E1_FLUXO	:= "S"
				msUnlock( )
				aadd( aRegSE1, SE1->(Recno()) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizacao de titulos a receber, gerando todos os dados³
				//³complementares a uma implantacao de titulo.             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A040DupRec(FunName(),(i == 1), 0, .F., lTPAbISS, .F.)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o saldo do cliente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == cCliente+cLojaCli
					IF SA1->( MsSeek( xFilial("SA1") + cCliente + cLojaCli ) )
						
						AtuSalDup(	"+",;
									SE1->E1_VALOR,;
									SE1->E1_MOEDA,;
									SE1->E1_TIPO,;
									If(SE1->E1_MOEDA==nMoedaCor,nTaxaMoeda,0),;
									SE1->E1_EMISSAO)
									
						RecLock("SA1",.F.,.F.)
						SA1->A1_MSALDO  := If( SA1->(A1_SALDUPM > A1_MSALDO), A1_SALDUPM, A1_MSALDO )
						SA1->( MsUnlock())
					Else						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifique sua base de dados. Cliente nao encontrado:³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						MsgSTOP(STR0008+cCliente+"/"+cLojaCli)
					EndIf
				EndIF
				
			EndIf
		Next i
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Cheques ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	j := 0
	If (nCheques > 0) .AND. (lInfCheq)
		For i:=1 To Len(aParcelas)
			If cSimbCheq $ Trim(aParcelas[i][3])
				j:=j+1
				dDataVencto  := aParcelas[i][1]
				nValorCheque := aParcelas[i][2]
				cBanco		 := aParcelas[i][4]
				cNumCheque	 := aParcelas[i][5]
				cAgencia 	 := aParcelas[i][6]
				cConta		 := aParcelas[i][7]
				cRG			 := aParcelas[i][8]
				cTelefone	 := aParcelas[i][9]
				cComp        := aParcelas[i][12]
				
				Reclock( "SEF" , .T. )
					SEF->EF_FILIAL	:= xFilial("SEF")
					SEF->EF_NUM		:= cNumCheque
					SEF->EF_BANCO	:= cBanco
					SEF->EF_AGENCIA	:= cAgencia
					SEF->EF_CONTA	:= cConta
					SEF->EF_VALOR	:= nValorCheque
					SEF->EF_DATA	:= dDataBase
					SEF->EF_VENCTO	:= dDataVencto
					SEF->EF_BENEF	:= SM0->M0_NOMECOM
					SEF->EF_CART	:= "R"
					SEF->EF_TEL		:= cTelefone
					SEF->EF_RG		:= cRG
					SEF->EF_NUMNOTA	:= SL1->L1_DOC
					SEF->EF_SERIE	:= SL1->L1_SERIE
					SEF->EF_TITULO	:= SL1->L1_DOC
					SEF->EF_PREFIXO	:= SF2->F2_PREFIXO
					SEF->EF_TIPO	:= MVCHEQUE
					SEF->EF_TERCEIR	:= aParcelas[i][10]
					SEF->EF_HIST	:= ""    // para rdmake
					SEF->EF_PARCELA	:= If(SuperGetMV("MV_1DUP")=="1",Str(j,1),Chr(j+64))
					SEF->EF_COMP	:= cComp
					//-- Gravação dos dados do cliente no cheque 
					If SEF->(FieldPos("EF_CLIENTE"))>0 .AND. SEF->(FieldPos("EF_LOJACLI"))>0
						SEF->EF_CLIENTE := SA1->A1_COD
						SEF->EF_LOJACLI := SA1->A1_LOJA
					Endif
					SEF->EF_CPFCNPJ := SA1->A1_CGC
					SEF->EF_EMITENT := SA1->A1_NOME
				MsUnlock()
			EndIf
		Next i
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Contas a Receber e Saldo de Caixa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	j:=0
	If nFinanciado > 0
		DBSelectArea( "SF4" )
		SF4->( MsSeek( cFilial + cTes ) )
		If SF4->F4_DUPLIC == "S"
			For i:=1 To nQParcela
				If ALLTRIM( aParcelas[ i ][3]) == "FI"
					nValorDup := aParcelas[ i ][2]
					dVenctoDup:= aParcelas[ i ][1]
					nNParc++
					Reclock( "SE1",.T.)
					If ROUND( nValorDup, 2) > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Cria caixa p/ tratamento multi-moeda  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lCxEstrang := .F.
						If cPaisLoc <> "BRA" .AND. aParcelas[i][11] > 1
							lCxEstrang := .T.
							VerifCaixa(aParcelas[i][11],xNumCaixa())
						EndIf
						j:=j+1
						SE1->E1_FILIAL  := cFilial
						SE1->E1_FILORIG := SL1->( xFilial( "SL1" ))
						SE1->E1_PREFIXO := SF2->F2_PREFIXO
						SE1->E1_NUM 	 := SL1->L1_DOC
						// Mais de 9 parcelas comeca a gerar como A,B,C, etc...
						SE1->E1_PARCELA  := LJParcela( j, c1DUP )
						SE1->E1_TIPO	 := "FI"
						If ExistBlock("LJGRVPAR")
							// Permite customizacao para utilizar mais de 35 parcelas
							aGrvPar := 	ExecBlock("LJGRVPAR",.F.,.F.,{SE1->E1_PARCELA,SE1->E1_TIPO})
							SE1->E1_PARCELA	:= aGrvPar[1]
							SE1->E1_TIPO	:= aGrvPar[2]
						EndIf
						SE1->E1_PORTADO := xNumCaixa()
						If !lCxEstrang
							SE1->E1_AGEDEP  := aDadosBanc[1]
						Else
							SE1->E1_AGEDEP  := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
						EndIf
						SE1->E1_CONTA	 := aDadosBanc[2]
						SE1->E1_VALOR	 := nValorDup
						SE1->E1_VLRREAL := nValorDup
						SE1->E1_SALDO	 := nValorDup
						SE1->E1_VLCRUZ  := Round(xMoeda(SE1->E1_SALDO,aParcelas[i][11],1,dDatabase,nDecs1+1,If(nMoedaCor==aParcelas[i][11],nTaxaMoeda,0)),nDecs1)
						SE1->E1_MOEDA   := aParcelas[i][11]
						SE1->E1_VENCTO  := dVenctoDup
						SE1->E1_VENCREA := DataValida(dVenctoDup,.T.)
						SE1->E1_EMISSAO := If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
						SE1->E1_EMIS1	:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
						SE1->E1_CLIENTE := SL1->L1_CLIENTE
						SE1->E1_NOMCLI  := SA1->A1_NREDUZ
						SE1->E1_VENCORI := dVenctoDup
						SE1->E1_SITUACA := IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,"FI",xNumCaixa()),"0")
						SE1->E1_NATUREZ := &(SuperGetMV("MV_NATFIN"))
						SE1->E1_PORCJUR := nPerJur
						SE1->E1_VALJUR  := Round(nValorDup * (nPerJur / 100),2)
						SE1->E1_LOJA	 := SA1->A1_LOJA
						SE1->E1_NUMNOTA := SL1->L1_DOC
						SE1->E1_SERIE	 := SL1->L1_SERIE
						SE1->E1_STATUS  := "A"

						// Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos
						DBSelectArea("SED")
						dbSetOrder(1)
						MsSeek(xFilial("SED")+SE1->E1_NATUREZ)            
						
						If SED->ED_CALCISS=="S"
							SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
							nRestISS        += SE1->E1_ISS
	
							If i == nImpostos
								SE1->E1_ISS += ( nTotNFISS - nRestISS )
								nTotNFISS   := nRestISS := 0
							EndIf
						Endif

						For nVend := 1 To Len(aVendedor)
							If nVend < 6 //Pois s¢ tem 5 campos
								&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
								nComisSE1 := 0
								aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
								&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
							EndIf
						Next
						SE1->E1_ORIGEM  := FunName()
						SE1->E1_MULTNAT	:= "2"
						SE1->E1_FLUXO	:= "S"
						SE1->E1_NUMCART := aParcelas[i][5]	//so grava no Windows
						aadd( aRegSE1, SE1->(Recno()) )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualizacao de titulos a receber, gerando todos os dados³
						//³complementares a uma implantacao de titulo.             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						A040DupRec(FunName(), (i == 1), 0, .F., lTPAbISS, .F.)

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza o saldo do cliente ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						IF ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == cCliente+cLojaCli
							IF SA1->(MsSeek(xFilial("SA1") + cCliente + cLojaCli ))
								AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,If(SE1->E1_MOEDA==nMoedaCor,nTaxaMoeda,0),SE1->E1_EMISSAO)
								RecLock("SA1",.F.,.F.)
								SA1->A1_MSALDO  := If( SA1->(A1_SALDUPM > A1_MSALDO), A1_SALDUPM, A1_MSALDO )
								SA1->( MsUnlock())
							Else
								// Verifique sua base de dados. Cliente nao encontrado:
								MsgSTOP(STR0008+cCliente+"/"+cLojaCli)
							EndIf
						EndIF
					EndIf
					msUnlock( )
				EndIf
			Next i
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Contas a Receber ja' baixado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDinheiro > 0 .AND. If(ExistBlock("LJTES",,.T.),ExecBlock("LJTES",.F.,.F.,cTes),.T.)
		For i := 1 To nQParcela
			If IsMoney(aParcelas[i][3])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria caixa p/ tratamento multi-moeda  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lCxEstrang := .F.
				If cPaisLoc <> "BRA" .AND. aParcelas[i][11] > 1
					lCxEstrang := .T.
					VerifCaixa(aParcelas[i][11],xNumCaixa())
				EndIf
				nNParc++
				nDecs := MsDecimais(aParcelas[i][11])
				Reclock( "SE1",.T.)
				SE1->E1_FILIAL  := cFilial
				SE1->E1_FILORIG := SL1->( xFilial( "SL1" ))
				SE1->E1_PREFIXO := SF2->F2_PREFIXO
				SE1->E1_NUM 	 := SL1->L1_DOC
				SE1->E1_PORTADO := xNumCaixa()
				If !lCxEstrang
					SE1->E1_AGEDEP  := aDadosBanc[1]
				Else
					SE1->E1_AGEDEP  := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
				EndIf
				SE1->E1_CONTA	 := aDadosBanc[2]
				If cPaisLoc == "BRA"
					SE1->E1_VALOR	 := nDinheiro
					SE1->E1_VLRREAL := nDinheiro
					SE1->E1_VLCRUZ  := xMoeda(nDinheiro,aParcelas[i][11],1,dDatabase)
				Else
					SE1->E1_VALOR	 := Round(aParcelas[i][2],nDecs)
					SE1->E1_VLRREAL  :=Round(aParcelas[i][2],nDecs)
					SE1->E1_VLCRUZ   := Round(xMoeda(aParcelas[i][2],aParcelas[i][11],1,dDatabase,nDecs1+1,If(nMoedaCor==aParcelas[i][11],nTaxaMoeda,0)),nDecs1)
				EndIf
				SE1->E1_MOEDA   := aParcelas[i][11]
				SE1->E1_PARCELA := " "       // "A"
				SE1->E1_VENCTO  := aParcelas[1,1]
				SE1->E1_VENCREA := DataValida(SE1->E1_VENCTO,.T.)
				SE1->E1_EMISSAO := If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_EMIS1	:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_CLIENTE := SA1->A1_COD
				SE1->E1_NOMCLI  := SA1->A1_NREDUZ
				SE1->E1_TIPO	 := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
				SE1->E1_VENCORI := SE1->E1_VENCTO 
				SE1->E1_SITUACA := IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,SE1->E1_TIPO,xNumCaixa()),"0")
				SE1->E1_SALDO	 := 0
				SE1->E1_NATUREZ := &(SuperGetMV("MV_NATDINH"))
				SE1->E1_LOJA	 := SL1->L1_LOJA
				SE1->E1_NUMNOTA := SL1->L1_NUM
				SE1->E1_SERIE	 := SL1->L1_SERIE
				SE1->E1_HIST	 := STR0002 		  // "VENDA EM DINHEIRO"
				SE1->E1_STATUS  := "B"

				// Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos
				DBSelectArea("SED")
				dbSetOrder(1)
				MsSeek(xFilial("SED")+SE1->E1_NATUREZ)            
				
				If SED->ED_CALCISS=="S"
					SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
					nRestISS        += SE1->E1_ISS
	
					If i == nImpostos
						SE1->E1_ISS += ( nTotNFISS - nRestISS )
						nTotNFISS   := nRestISS := 0
					EndIf
				Endif

				For nVend := 1 To Len(aVendedor)
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				SE1->E1_BASCOM1 := SE1->E1_VLCRUZ
				SE1->E1_ORIGEM  := FunName()
				SE1->E1_BAIXA	 := dDataBase
				SE1->E1_VALLIQ  := SE1->E1_VALOR
				If cPaisLoc <> "BRA"
					SE1->E1_PARCELA := LJParcela( i, c1DUP )
				EndIf
				MsUnlock()
				aadd( aRegSE1, SE1->(Recno()) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizacao de titulos a receber, gerando todos os dados³
				//³complementares a uma implantacao de titulo.             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A040DupRec(FunName(), (i == 1), 0, .F., lTPAbISS, .F.)
				
				If cPaisLoc <> "BRA"
					If !Empty(SE1->E1_PORTADO)
						SA6->(DBSetOrder(1))
						If SA6->(MsSeek( xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
							nMoedaBco := Max(SA6->A6_MOEDA,1)
							nRndBco := MsDecimais(nMoedaBco)
						EndIf
					EndIf
				EndIf
				
				cCliAbat     := SE1->E1_CLIENTE
				cLojAbat     := SE1->E1_LOJA
				cPrefAbat    := SE1->E1_PREFIXO
				cNumAbat     := SE1->E1_NUM
				cParcelaAbat := SE1->E1_PARCELA
				cLoteAbat    := SE1->E1_LOTE
				aAliasSE1    := SE1->( GetArea() )
				
				If ( nTotAbat := SumAbatRec(cPrefAbat,cNumAbat,cParcelaAbat,1,"S",dDataBase) ) > 0

					If Select( "__SE1" ) <> 0
						DBSelectArea( "__SE1" )							
						dbCloseArea()
					EndIf

					//Apos rodar a funcao acima "SumAbatRec", o alias __SE1 eh criado
					DBSelectArea("SE1")
					SE1->(dbSetOrder(2))
					SE1->(MsSeek(xFilial("SE1")+cCliAbat+cLojAbat+cPrefAbat+cNumAbat+cParcelaAbat))
						
					While !EOF() .AND. E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA == ;
									   xFilial( "SE1" )+cCliAbat+cLojAbat+cPrefAbat+cNumAbat+cParcelaAbat
										   
						IF E1_TIPO $ MVABATIM+"/"+MVIRABT+"/"+MVINABT+"/"+MVPIABT+"/"+;
							MVCFABT+"/"+MVCSABT   

							cBaixaAbat   := E1_BAIXA
							RecLock( "SE1",.F. )
							Replace E1_SALDO	  With 0
							Replace E1_BAIXA	  With If(cBaixaAbat <= dDataBase, dDataBase, cBaixaAbat)
							Replace E1_LOTE	      With cLoteAbat
							Replace E1_MOVIMEN    With dDataBase
							Replace E1_STATUS     With "B"
							Replace E1_SDACRES    With 0
							Replace E1_SDDECRE    With 0
							MsUnlock()

						EndIF
						dbSkip()
						
					End
					SE1->(dbSetOrder(1))
						
					RestArea( aAliasSE1 )
	
     			EndIf				

				//A funcao A040DUPREC Abre o titulo porque não foi gerado o SE5 para ele, sendo assim
				//forco a baixa e recalculo dos abatimentos
				DBSelectArea( "SE1" )
				DbGoto( aRegSE1[Len(aRegSE1)] )
				RecLock( "SE1", .F. )
				Replace E1_SALDO   With 0
				Replace E1_BAIXA   With If(E1_BAIXA <= dDataBase, dDataBase, E1_BAIXA)
				Replace E1_MOVIMEN With dDataBase
				Replace E1_STATUS  With "B"
				Replace E1_VALLIQ  With ( E1_VALOR - nTotAbat )
				MsUnlock() 

    			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o Movimento bancario ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock("SE5" , .T. )
				SE5->E5_FILIAL  := xFilial()
				SE5->E5_FILORIG := SE1->( xFilial( "SE1" ))
				SE5->E5_TIPODOC := "LJ"
				If cPaisLoc == "BRA"
					SE5->E5_VALOR	 := SE1->E1_VALOR
				Else
					SE5->E5_VALOR	 := Round(xMoeda(aParcelas[i][2],aParcelas[i][11],nMoedaBco,dDataBase,nRndBco+1,If(nMoedaCor==aParcelas[i][11],nTaxaMoeda,0),If(nMoedaCor==nMoedaBco,nTaxaMoeda,0)),nRndBco)
					SE5->E5_MOEDA	 :=	StrZero(nMoedaBco,2)
					SE5->E5_VLMOED2	 :=	SE1->E1_VALOR
				EndIf
				
				SE5->E5_BANCO	 := xNumCaixa()
				SE5->E5_AGENCIA := If (cPaisLoc=="BRA",aDadosBanc[1],SE1->E1_AGEDEP)
				SE5->E5_CONTA	 := aDadosBanc[2]
				SE5->E5_DATA	 := dDataBase
				SE5->E5_DTDIGIT := dDataBase
				SE5->E5_DTDISPO := SE1->E1_EMISSAO
				SE5->E5_PREFIXO := SE1->E1_PREFIXO
				SE5->E5_NUMERO  := SE1->E1_NUM
				SE5->E5_PARCELA := SE1->E1_PARCELA
				SE5->E5_TIPO	 := SE1->E1_TIPO
				SE5->E5_SEQ 	 := "01"
				SE5->E5_NATUREZ := SE1->E1_NATUREZ
				SE5->E5_CLIFOR  := SE1->E1_CLIENTE
				SE5->E5_CLIENTE := SE1->E1_CLIENTE
				SE5->E5_LOJA	 := SE1->E1_LOJA
				SE5->E5_RECPAG  := "R"
				SE5->E5_HISTOR  := STR0003 		  // BAIXA REF VENDA EM DINHEIRO
				SE5->E5_MOTBX	 := "NOR"
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo do BANCO Caixa ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,;
				SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
			EndIf
		Next i
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Contas a Receber VA-CC-CO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nCartao > 0 .OR. nVales > 0 .OR. nConvenio > 0 .OR. nValorDebi > 0) .AND. If(ExistBlock("LJTES",,.T.),ExecBlock("LJTES",.F.,.F.,cTes),.T.)
		For i:=1 to nQParcela
			SAE->(MsSeek(cFilial+Substr(aParcelas[i][4],1,3)))
			if Empty(SAE->AE_DIAS)
				dSaeDias := dDataBase
			Else
				If Month(dDataBase) == 2 .AND. SAE->AE_DIAS > 28
					dSaeDias := LastDay(CtoD("01/02/"+Right(StrZero(Year(dDataBase),4),2),"ddmmyy"))
				Else
					dSaeDias := CtoD(StrZero(SAE->AE_DIAS,2)+"/"+StrZero(Month(dDataBase),2)+"/"+Right(StrZero(Year(dDataBase),4),2),"ddmmyy")
				EndIf
			Endif
			If Empty(SAE->AE_VENCTO)
				dSaeVencto := aParcelas[i][1] + SAE->AE_DIAS
			Else
				If (Month(dDataBase) == 2 .AND. SAE->AE_VENCTO > 28) .AND. ! Empty(SAE->AE_VENCTO)
					dSaeVencto := LastDay(CtoD("01/02/"+Right(StrZero(Year(dDataBase),4),2),"ddmmyy"))
				Else
					dSaeVencto := CtoD(StrZero(SAE->AE_VENCTO,2)+"/"+StrZero(Month(dDataBase),2)+"/"+Right(StrZero(Year(dDataBase),4),2),"ddmmyy")
				EndIf
			Endif
			if dSaeDias > dSaeVencto .OR. dDataBase > dSaeDias .AND. ! Empty(SAE->AE_VENCTO)
				If Month(lastday(dSaeVencto)+1) == 2 .AND. SAE->AE_VENCTO > 28
					dSaeVencto := LastDay(CtoD("01/02/"+Right(StrZero(Year(lastday(dSaeVencto)+1),4),2),"ddmmyy"))
				Else
					dSaeVencto := CtoD(StrZero(SAE->AE_VENCTO,2)+"/"+StrZero(Month(lastday(dSaeVencto)+1),2)+"/"+Right(StrZero(Year(lastday(dSaeVencto)+1),4),2),"ddmmyy")
				EndIf
			Endif
			nValorBase -= (nDinheiro + nCheques)
			If ALLTRIM( aParcelas[ i ][3] ) == "VA"
				cTipo 	  := "VA"
				nValorVale := aParcelas[ i ][2] - (aParcelas[ i ][2] * SAE->AE_TAXA / 100)
				cNatureza  := SuperGetMV("MV_NATVALE")
				nValor	  := aParcelas[ i ][2]
			ElseIf ALLTRIM( aParcelas[ i ][3] ) == "CC"
				cTipo 	  := "CC"
				nValorCart := aParcelas[ i ][2] - (aParcelas[ i ][2] * SAE->AE_TAXA / 100)
				cNatureza  := SuperGetMV("MV_NATCART")
				nValor	  := aParcelas[ i ][2]
			ElseIf ALLTRIM( aParcelas[ i ][3] ) == "CO"
				cTipo 	  := "CO"
				nValorConv := aParcelas[ i ][2] - (aParcelas[ i ][2] * SAE->AE_TAXA / 100)
				cNatureza  := SuperGetMV("MV_NATCONV")
				nValor	  := aParcelas[ i ][2]
			ElseIf ALLTRIM( aParcelas[ i ][3] ) == "CD"
				cTipo 	  := "CD"
				cNatureza	:= SuperGetMV("MV_NATTEF")
												
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se MV_NATTEF Iniciar com & passo o conteudo apartir do segundo byte para ser expandido via macro,  ³
				//³ senao passo o label para na expansao pegar o conteudo                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNatureza   := If( Substr(cNatureza,1,1)=="&", Substr(cNatureza,2,Len(cNatureza)) , 'SuperGetMV("MV_NATTEF")' )

				nValor	  := aParcelas[ i ][2]
			Else
				Loop
			EndIf
			
			If cTipo=="CO"                    // Incrementa as parcelas
				co++
			ElseIf cTipo=="CC" .OR. cTipo == "CD"
				cc++
			ElseIf cTipo=="VA"
				va++
			EndIf
			If cTipo=="CO"                    // Incrementa as parcelas
				cParcela:=LJParcela( co, c1DUP )
			ElseIf cTipo=="CC" .OR. cTipo == "CD"
				cParcela:=LJParcela( cc, c1DUP )
			ElseIf cTipo=="VA"
				cParcela:=LJParcela( va, c1DUP )
			EndIf
			
			nNParc++
			If cTipo == "CC" .AND. SE4->E4_JURCART == "1" .AND. ;
				MsSeek(cFilial+If(lImpCupFis,Substr(SL1->L1_PDV,2,3),SL1->L1_SERIE)+;
				SL1->L1_DOC+cParcela+cTipo)
				**ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				**³Gerar so um titulo, juros pago pela administradora ³
				**ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock( "SE1",.F.)
				SE1->E1_VALOR	 += nValor - (nValor * SAE->AE_TAXA / 100)
				SE1->E1_VLRREAL += nValor
				SE1->E1_SALDO	 := SE1->E1_VALOR
				For nVend := 1 To Len(aVendedor)
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria caixa p/ tratamento multi-moeda  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lCxEstrang := .F.
				If cPaisLoc <> "BRA" .AND. aParcelas[i][11] > 1
					lCxEstrang := .T.
					VerifCaixa(aParcelas[i][11],xNumCaixa())
				EndIf
				Reclock( "SE1",.T.)
				SE1->E1_FILIAL  := cFilial
				SE1->E1_FILORIG := SL1->( xFilial( "SL1" ))
				SE1->E1_PREFIXO := SF2->F2_PREFIXO
				SE1->E1_NUM 	 := SL1->L1_DOC
				SE1->E1_VALOR	 := nValor - (nValor * SAE->AE_TAXA / 100)
				SE1->E1_VLRREAL := nValor
				SE1->E1_PARCELA := cParcela
				SE1->E1_PORTADO := xNumCaixa()
				If !lCxEstrang
					SE1->E1_AGEDEP  := aDadosBanc[1]
				Else
					SE1->E1_AGEDEP  := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
				EndIf
				SE1->E1_CONTA	 := aDadosBanc[2]
				SE1->E1_VENCTO  := dSaeVencto
				SE1->E1_VENCREA := DataValida(dSaeVencto,.T.)
				SE1->E1_EMISSAO := If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_EMIS1	:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
				SE1->E1_CLIENTE := Subs(aParcelas[i][4],1,3)
				SE1->E1_NOMCLI  := Subs(aParcelas[i][4],7,Len(aParcelas[i][4])-7)
				SE1->E1_TIPO	 := cTipo
				SE1->E1_VENCORI := dSaeVencto
				SE1->E1_SITUACA := IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,cTipo,xNumCaixa()),"0")
				SE1->E1_SALDO	 := SE1->E1_VALOR
				SE1->E1_VLCRUZ  := xMoeda(SE1->E1_SALDO,aParcelas[i][11],1,dDatabase,,If(nMoedaCor==aParcelas[i][11],nTaxaMoeda,0))
				SE1->E1_MOEDA	 := aParcelas[1][11]
				SE1->E1_NATUREZ := &cNatureza
				SE1->E1_LOJA	 := SL1->L1_LOJA
				SE1->E1_NUMNOTA := SL1->L1_NUM
				SE1->E1_SERIE	 := SL1->L1_SERIE
				SE1->E1_STATUS  := "A"

				// Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos
				DBSelectArea("SED")
				dbSetOrder(1)
				MsSeek(xFilial("SED")+SE1->E1_NATUREZ)            
				
				If SED->ED_CALCISS=="S"
					SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
					nRestISS        += SE1->E1_ISS
	
					If i == nImpostos
						SE1->E1_ISS += ( nTotNFISS - nRestISS )
						nTotNFISS   := nRestISS := 0
					EndIf
				Endif
				
				For nVend := 1 To Len(aVendedor)
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))  := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				SE1->E1_ORIGEM  := FunName()
				SE1->E1_MULTNAT	:= "2"
				SE1->E1_FLUXO	:= "S"
				SE1->E1_NUMCART := aParcelas[i][5]	//Grava so no Windows
			EndIf
			msUnlock( )
			aadd( aRegSE1, SE1->(Recno()) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao de titulos a receber, gerando todos os dados³
			//³complementares a uma implantacao de titulo.             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A040DupRec(FunName(), (i == 1), 0, .F., lTPAbISS, .F.)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o saldo da administradora do cartao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRegCli := SA1->( Recno() )
			If SA1->(MsSeek(xFilial("SA1") + PadR(Subs(aParcelas[i][4],1,3),6) + '01' ))
				AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,If(SE1->E1_MOEDA==nMoedaCor,nTaxaMoeda,0),SE1->E1_EMISSAO)
				RecLock("SA1",.F.,.F.)
				SA1->A1_MSALDO  := If( SA1->(A1_SALDUPM > A1_MSALDO), A1_SALDUPM, A1_MSALDO )
				SA1->( MsUnlock())
			Else
				// Verifique sua base de dados. Administradora nao encontrada no SA1:
				MsgSTOP(STR0009+PadR(Subs(aParcelas[i][4],1,3),6)+"/01")
			EndIf
			SA1->( DbGoto( nRegCli ) )
		Next i
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tipo de pagamento Outros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOutros > 0 .AND. If(ExistBlock("LJTES",,.T.),ExecBlock("LJTES",.F.,.F.,cTes),.T.)
		For i:=1 To nQParcela
			If ! (AllTrim(aParcelas[i,3]) $ "FI;CO;VA;CH;CC;CD;" .OR. IsMoney(aParcelas[i,3]))
				nValorOut:=aParcelas[i][2]
				dVenctoOut:= aParcelas[i][1]
				nNParc++
				Reclock( "SE1",.T.)
				If round(nValorOut,2) > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Cria caixa p/ tratamento multi-moeda  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lCxEstrang := .F.
					If cPaisLoc <> "BRA" .AND. aParcelas[i][11] > 1
						lCxEstrang := .T.
						VerifCaixa(aParcelas[i][11],xNumCaixa())
					EndIf
					nDecs := MsDecimais(aParcelas[i][11])
					j:=j+1
					SE1->E1_FILIAL  := cFilial
					SE1->E1_FILORIG := SL1->( xFilial( "SL1" ))
					SE1->E1_PREFIXO := SF2->F2_PREFIXO
					SE1->E1_NUM 	 := SL1->L1_DOC
					SE1->E1_PORTADO := xNumCaixa()
					If !lCxEstrang
						SE1->E1_AGEDEP  := aDadosBanc[1]
					Else
						SE1->E1_AGEDEP  := SuperGetMV("MV_SIMB"+AllTrim(Str(aParcelas[i][11])))
					EndIf
					SE1->E1_CONTA	 	:= aDadosBanc[2]
					SE1->E1_PARCELA 	:= LJParcela( j, c1DUP )
					SE1->E1_VALOR	 	:= nValorOut
					SE1->E1_VLRREAL	 	:= nValorOut
					SE1->E1_VENCTO  	:= dVenctoOut
					SE1->E1_VENCREA 	:= DataValida(dVenctoOut,.T.)
					SE1->E1_EMISSAO 	:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
					SE1->E1_EMIS1		:= If(cPaisLoc=="BRA",dDataBase,aParcelas[i][13])
					SE1->E1_CLIENTE 	:= SL1->L1_CLIENTE
					SE1->E1_NOMCLI  	:= SA1->A1_NREDUZ
					SE1->E1_TIPO	 	:= AllTrim(aParcelas[i,3])
					SE1->E1_VENCORI 	:= dVenctoOut
					SE1->E1_SITUACA 	:= IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,AllTrim(aParcelas[i,3]),xNumCaixa()),"0")
					SE1->E1_SALDO	 	:= nValorOut
					SE1->E1_MOEDA		:= aParcelas[i][11]
					SE1->E1_VLCRUZ  	:= Round(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,1,SE1->E1_EMISSAO,nDecs1+1,If(nMoedaCor==SE1->E1_MOEDA,nTaxaMoeda,0)),nDecs1)
					SE1->E1_NATUREZ 	:= &(SuperGetMV("MV_NATOUTR"))
					SE1->E1_LOJA	 	:= SA1->A1_LOJA
					SE1->E1_NUMNOTA 	:= SL1->L1_DOC
					SE1->E1_SERIE	 	:= SL1->L1_SERIE
					SE1->E1_STATUS  	:= "A"

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DBSelectArea("SED")
					dbSetOrder(1)
					MsSeek(xFilial("SED")+SE1->E1_NATUREZ)            
					
					If SED->ED_CALCISS=="S"
						SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
						nRestISS        += SE1->E1_ISS
	
						If i == nImpostos
							SE1->E1_ISS += ( nTotNFISS - nRestISS )
							nTotNFISS   := nRestISS := 0
						EndIf
					Endif
					
					For nVend := 1 To Len(aVendedor)
						If nVend < 6 //Pois s¢ tem 5 campos
							&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
							nComisSE1 := 0
							aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
							&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
						EndIf
					Next
					SE1->E1_NUMCART := aParcelas[i][5]
					SE1->E1_ORIGEM  := FunName()
					SE1->E1_MULTNAT	:= "2"
					SE1->E1_FLUXO	:= "S"
					aadd( aRegSE1, SE1->(Recno()) )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualizacao de titulos a receber, gerando todos os dados³
					//³complementares a uma implantacao de titulo.             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A040DupRec(FunName(), (i == 1), 0, .F., lTPAbISS, .F.)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o saldo do cliente ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == cCliente+cLojaCli
						IF SA1->(MsSeek(xFilial("SA1") + cCliente + cLojaCli ))
							AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,If(SE1->E1_MOEDA==nMoedaCor,nTaxaMoeda,0),SE1->E1_EMISSAO)
							RecLock("SA1",.F.,.F.)
							SA1->A1_MSALDO  := If( SA1->(A1_SALDUPM > A1_MSALDO), A1_SALDUPM, A1_MSALDO )
							SA1->( MsUnlock())
						Else
							// Verifique sua base de dados. Cliente nao encontrado:
							MsgSTOP(STR0008+cCliente+"/"+cLojaCli)
						EndIf
					EndIF
				EndIf
				msUnlock( )
			EndIf
		Next i
	EndIf
	
	If SuperGetMV("MV_TPCOMLJ") == "O"
		For I:= 1 To Len(aRegSE1)
			DBSelectArea("SE1")
			SE1->( DbGoto(aRegSE1[I]) )
			Fa440CalcE("MATA460",,,,.T.)
		Next I
	endif

	If cPaisLoc <> "BRA"
	   //Busca caixa, agencia e conta do Caixa Geral do SigaLoja
	   aCaixaFin  := xCxLoja()
	   //Excluir do array os titulos referentes a dinheiro porque ja estao baixados
	   aTmpRegSE1 := AClone(aRegSE1)
	   nX         := 1
	   While nX <= Len(aTmpRegSE1)
	      SE1->(DbGoto(aTmpRegSE1[nX]))
		  If IsMoney(SE1->E1_TIPO)
		     ADel(aTmpRegSE1,nX)   
		     aSize(aTmpRegSE1,Len(aTmpRegSE1)-1)		         		   		         
		  Else
		     nX++   
		  EndIf 
	   End
	   //Baixa automatica dos titulos a vista, de acordo com a condicao de pagamento
	   If Len(aTmpRegSE1) > 0
          BaixAutSE1(cCondicao,aTmpRegSE1,aCaixaFin)		
       EndIf   
    EndIf       
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pontos de Entrada 			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVaBe001T
		ExecTemplate("VABE001",.F.,.F.)
	EndIf 
	
    If nModulo == 72
		KEXFA30() 
	Endif       
	
	If lVaBe001
		ExecBlock("VABE001",.F.,.F.)
	EndIf
	
	End Transaction		// Finaliza o controle de transacao
	FreeUsedCode()
	CursorArrow()
	
    If cPaisLoc == "SAL" .AND. lCriaSerie
	   SX5->(DbGoto(nRegSX5))
       cTipoDoc := Substr(SX5->X5_CHAVE,1,1)		      
	   cSerAtu  := Substr(SX5->X5_CHAVE,2,2)		      		      		   
	   LjCriaSerie(@cSerAtu,cTipoDoc,nRegSX5)
	   //"Foi criada a serie "###" no arquivo de controle de numeracao do Documento de Saida." 				 		
	   MsgStop(STR0017+cTipoDoc+cSerAtu+STR0018)
    EndIf		
EndIf
FreeUsedCode()
If lL220TERM
	ExecBlock("L220TERM",.F.,.F.,{cOrcam})
EndIf

aColsItem := Aclone(aItensVenda)   // Usado na Funcao LjAdiLog()

Return lRet
