#INCLUDE "smimprnf.ch"
#Include "Protheus.ch"
#include "sm_relat.ch"   //nao retirar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4C110  ³ Autor ³ Daniel A. Matos       ³ Data ³23/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM4C110(cAlias, nReg ,cLayOut)

Local lContinua := .T.                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSB2	:= SB2->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSEA	:= SEA->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSE2	:= SE2->(GetArea())
Local aAreaSE6	:= SE6->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())

Local aPerg := {;
		{"IMPPDV","01","Pedido/Orcamento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
		{"IMPPDV","02","Pedido/Orcamento Ate      ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
		{"IMPPDV","03","Tipo                      ?","¨Tipo              ?","Tipo               ?","mv_ch3","N",1,0,1,"C","","mv_par03","Pedido de Venda","Pedido de Venda","Pedido de Venda","","","Orçamento","Orçamento","Orçamento","","","","","","","","","","","","","","","","","",""},;
		{"IMPPDV","04","Modelo 				      ?","Modelo 			 ?","Modelo 		   	?","mv_ch4","C",3,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SAD"}}
		
DEFAULT cLayOut := ""

CreateSX1(aPerg)

Pergunte("IMPPDV",.F.)

SetPrint("SM4C110",STR0001,"IMPPDV",132,.F.,.T.,,.T.) //"Impressao da Nota Fiscal"
	
SetDefault()
	
RptStatus({|lEnd| NFIMPRESS(@lEnd)},STR0001) //"Impressao da Nota Fiscal"
	
EndPrint()
	
RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA1)
RestArea(aAreaSA2)
RestArea(aAreaSB2)
RestArea(aAreaSB1)
RestArea(aAreaSEA)
RestArea(aAreaSE1)
RestArea(aAreaSE2)
RestArea(aAreaSE6)
RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aArea)

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFIMPRESS ³ Autor ³ Daniel Matos         ³ Data ³23/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Notas Fiscais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  NFIMPRESS(lEnd)

Local oSetPrint	:= GetObjPrinter()
Local lContinua := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+mv_par01,.T.)

While SC5->(!Eof() .And. lContinua .And. SC5->C5_NUM <= mv_par02 .And. SC5->C5_FILIAL == xFilial("SC5"))

	IncRegua()
	
	If Mv_Par03 == 1 .And. SC5->C5_STATUS $ "7/8"
		SC5->(dbSkip())
		Loop
	EndIf

	If Mv_Par03 == 2 .And. !SC5->C5_STATUS $ "7/8"
		SC5->(dbSkip())
		Loop
	EndIf

	If cPaisLoc != "BRA"
	   	If SC5->C5_TIPO != "1" //Imprimir somente NFs normais
	      	dbSkip()
	  		Loop	
	   	EndIf	  
	EndIf
	
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	Endif

	lContinua:=Impr_NotaFiscal("SC5", SC5->C5_NUM, Mv_Par04)
	
	SC5->(dbSkip())

EndDo

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Impr_NotaFiscalºAutor ³Daniel Matos     º Data ³ 23/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao de Nota Fiscal Entrada ou Saida                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Impr_NotaFiscal(cAlias, cChave, cCodLayout)
            
Local aPrint := {{},{},{}}
Local nLinPag, nLinDet, nMaxPag
Local aDupl     
Local aCFOP

Local cAliasDet := "SC6" //If(cAlias=="SF2", "SD2","SD1")

Local bChave := {||SC5->C5_NUM}
									 
Local bCondic := {||SC6->(!Eof() .And. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+SC5->C5_NUM)}	

Local bAvancReg := {||SC6->(dbSkip())}

Local bPos_SF4 :=  {||	dbSelectArea(cAliasDet),;
								dbSeek(xFilial(cAliasDet)+Eval(bChave)),;
								SF4->(dbSeek(xFilial(cAliasDet)+SC6->C6_TES)),;
								dbSelectArea(cAlias) }

Local bProcCab		:= {||aDupl := LerDupl(), If(Empty(aDupl),.T.,CargaDup(aPrint, aDupl, aLayout))}
Local bProcDet		:= {||LerNCM(SC6->C6_CODPROD, aNCM)}
Local bProcRoda	:= {||If(!Empty(aNcm),CargaNCM(aPrint, aNCM, aLayout),.T.)}

Local lContinua:=.T.

Private aNCM := {}
Private aCadFil := FWFilManut( cFilAnt )
Private cCFOPNF := ""  // Codigo da CFOP
Private cCFOPNFd := "" // Descricao da CFOP
Private bCFOPItm := {||Alltrim(&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CFOP")))}
Private aValTotProd := {} //Valor Total de produtos
Private aValTotServ := {} //Valor Total de serviços
Private cCLFISCAL := ""  // Codigo da Classificação Fiscal do Produto
Private cCodNCM := ""

If SAD->(dbSeek(xFilial("SAD")+cCodLayout))
	nLinPag := SAD->AD_NROLIN
	nMaxPag := SAD->AD_LINPAG
	nLinDet := SAD->AD_LINDET

	aLayout	:=	Car_Layout(cCodLayout)

	ImprCabItem(aPrint, cChave, cAlias, cAliasDet, bChave, bCondic, bAvancReg, aLayout, bPos_SF4, bProcCab, bProcDet, bProcRoda, nLinDet, nMaxPag)
   
	//Imprime_Rel(aPrint, nLinPag)
	Imp_Rel_Pag(aPrint, nLinPag)
Else
	lContinua:=.F.
	MsgStop(STR0003)	 //"Layout de impressao nao localizado."
EndIf	

Return(lContinua)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CargaNCM  ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega para o array aPrint o conteudo de ANCM              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CargaNCM(aPrint, aNCM, aLayout)
Local nCont, nPos
Local nLin, nCol, nMaxElem, nMin

nPos := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "_NCM_"})

If nPos > 0
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]+1
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
    	nMaxElem := aLayout[nPos][LAYOUT_LINHA_FINAL]-aLayout[nPos][LAYOUT_LINHA_INICIAL]
	    nMaxElem := (nMaxElem*6) //pois na mesma linha imprime 6 elementos
		nMin := Min(Len(aNCM),nMaxElem)
		For nCont := 1 to nMin
		   nColAux := If(Mod(nCont,nMin) != 0, nCol, nCol+15)
		   aAdd( aPrint[Val(aLayout[nPos][LAYOUT_TIPO])],;
		   			 						{nLin, nColAux, aNCM[nCont][1] +;
							   			  "-" + Transform(aNCM[nCont][2],"@R 9999.99.99")} )
		   nLin := nLin + If(Mod(nCont,nMin) != 0, 0, 1)
		Next
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LerDupl   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Leitura das Duplicatas a ser impresso no layout de NF       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LerDupl()

Local aDupl := {}, cAlias := ALIAS()

dbSelectArea("SEA")
dbSetOrder(1)
dbSeek(xFilial("SEA")+SC5->C5_NUM)

While ( !Eof()	.And. SEA->EA_NUM == SC5->C5_NUM ;
				.And. SEA->EA_FILIAL == xFilial("SEA") )
								
		aAdd(aDupl, {	SEA->EA_NUM + "/" + SEA->EA_PARCELA, ;
						SEA->EA_VENCREA,;
						SEA->EA_VALOR} )

	dbSelectArea("SEA")
	dbSkip()
EndDo

dbSelectArea("SEA")
dbSetOrder(1)

dbSelectArea(cAlias)

Return(aDupl)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CargaDup  ºAutor  ³Daniel A. M. Moreiraº Data ³  28/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega o array aDupl contendo as duplicatas no array aPrintº±±
±±º          ³de acordo com Layout escolhido (aLayout)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CargaDup(aPrint, aDupl, aLayout)

Local cExpMax:=0
Local cLayImp:="H"	//Tipo de Impressão => H=Horizontal V=Vertical A=Abaixo
Local nQtdDup:=0
Local nTabDup:=0

Local lPriCol:=.T.
Local nColNum:=0
Local nColDat:=0
Local nColVal:=0
Local nFinMax:=0
Local nNumFin:=0
Local nDatFin:=0
Local nValFin:=0
Local nPosNum:=0 
Local nPosDat:=0
Local nPosVal:=0
Local nPosMax:=0
Local nLin:=0
Local nLinha:=0
Local nLinImp:=0 // Variavel exclusiva para impressão do layout tipo A

//Posição dos campos no layout
nPosNum := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_NUMERO"})
nPosDat := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_DATA"})
nPosVal := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_VALOR"})

If nPosNum > 0 .Or. nPosDat > 0 .Or. nPosVal > 0

	//Ordem dos campos no layout
	nOrdNum := Iif(nPosNum>0,Val(aLayout[nPosNum][10]),0)
	nOrdDat := Iif(nPosDat>0,Val(aLayout[nPosDat][10]),0)
	nOrdVal := Iif(nPosVal>0,Val(aLayout[nPosVal][10]),0)
	
	//Qual eh a maior ordem
	nOrdMax:=IIf(Iif(nOrdNum>nOrdDat,nOrdNum,nOrdDat)>nOrdVal,Iif(nOrdNum>nOrdDat,nOrdNum,nOrdDat),nOrdVal)
	
	//Qual eh a posição da mmaior ordem
	Do Case
		Case nOrdNum==nOrdMax
			nPosMax:=nPosNum
		Case nOrdDat==nOrdMax
			nPosMax:=nPosDat
		Case nOrdVal==nOrdMax
			nPosMax:=nPosVal
	End Case
	
	If nPosMax > 0
	
		//Verifico a expressao da posição da maior ordem
		cExpMax := aLayout[nPosMax][LAYOUT_EXPRESSAO]

		If Len(AllTrim(cExpMax)) > 0 .And. AllTrim(cExpMax)<>'""
			//Verifico se o a impressão deverah ser realizada na vertical ou horizontal
			cLayImp:=Iif(Left(cExpMax,1)$"V/H/A",Left(cExpMax,1),"H")
			//Quantidade de duplicatas que cabem no PDV
			nQtdDup:=Iif(Val(SubStr(cExpMax,2,1))<10,Val(SubStr(cExpMax,2,1)),0)
			//Tabulão entre as duplicatas
			nTabDup:=Iif(Val(SubStr(cExpMax,3,2))<100,Val(SubStr(cExpMax,3,2)),0)
		Else
			cLayImp:="H"
		EndIf
	    
		For nLin:=1 To Len(aDupl)	 
		
			//Calculo da LINHA,COLUNA a ser impressa
			If cLayImp=="V" .And. nQtdDup > 0
				If nLin<>1 .And. nLin<>1+nQtdDup*(Iif(nLinha==0,1,nLinha))
					lPriCol:=.F.	//COLUNA
				Else
					lPriCol:=.T.	//COLUNA
					nLinha++		//LINHA
				EndIf
			ElseIf cLayImp=="A"     //Ambos
				If nLin<>1
					lPriCol:=.F.	//COLUNA
					nLinImp:=0      //Zera a linha de impressão para imprimir novamente numero data valor em linhas diferentes
				Else
					lPriCol:=.T.	//COLUNA
					nLinha++		//LINHA
				EndIf
			Else
				nLinha:=nLin
			EndIf
	
			//Ultima coluna impressa 		
			nFinMax:=IIf(Iif(nNumFin>nDatFin,nNumFin,nDatFin)>nValFin,Iif(nNumFin>nDatFin,nNumFin,nDatFin),nValFin)
	        
			If nPosNum > 0
			
				If lPriCol
					nColNum:=aLayout[nPosNum][LAYOUT_COLUNA_INICIAL]
				Else
					nColNum:=aLayout[nPosNum][LAYOUT_COLUNA_INICIAL]+nFinMax+nTabDup
				EndIf
				nNumFin:=nColNum
				
				If !(lPriCol) .And. (cLayImp=="A") // Acerta a coluna para o Abaixo em numero
					nColNum := aLayout[nPosNum][LAYOUT_COLUNA_INICIAL]+(nTabDup*(nLin-1))
				EndIf
						
				aAdd( aPrint[Val(aLayout[nPosNum][LAYOUT_TIPO])],;
			   								{ Iif(cLayImp<>"A", aLayout[nPosNum][LAYOUT_LINHA_INICIAL]+nLinha, aLayout[nPosNum][LAYOUT_LINHA_INICIAL]+nLinha+nLinImp++),;
			   								  nColNum,;
				                              Iif(cLayImp<>"A", aDupl[nLin][1], PadR(aDupl[nLin][1],12))} )
			EndIf
	
			If nPosDat > 0
			
				If lPriCol
					nColDat:=aLayout[nPosDat][LAYOUT_COLUNA_INICIAL]
				Else
					nColDat:=aLayout[nPosDat][LAYOUT_COLUNA_INICIAL]+nFinMax+nTabDup
				EndIf
				nDatFin:=nColDat
				
				If !(lPriCol) .And. (cLayImp=="A") // Acerta a coluna para o Abaixo em data
					nColDat := aLayout[nPosDat][LAYOUT_COLUNA_INICIAL]+(nTabDup*(nLin-1))
				EndIf
								
				aAdd( aPrint[Val(aLayout[nPosDat][LAYOUT_TIPO])],;
			   								{ Iif(cLayImp<>"A" ,aLayout[nPosDat][LAYOUT_LINHA_INICIAL]+nLinha,aLayout[nPosDat][LAYOUT_LINHA_INICIAL]+nLinha+nLinImp++),;
			   								  nColDat,;
								   			  Iif(cLayImp<>"A" ,DTOC(aDupl[nLin][2]), PadR(DTOC(aDupl[nLin][2]),12))} )

			EndIf
			
			If nPosVal > 0
			
				If lPriCol
					nColVal:=aLayout[nPosVal][LAYOUT_COLUNA_INICIAL]
				Else
					nColVal:=aLayout[nPosVal][LAYOUT_COLUNA_INICIAL]+nFinMax+nTabDup
				EndIf
				nValFin:=nColVal
				
				If !(lPriCol) .And. (cLayImp=="A") // Acerta a coluna para o Abaixo em valor
					nColVal := aLayout[nPosVal][LAYOUT_COLUNA_INICIAL]+(nTabDup*(nLin-1))
				EndIf

				aAdd( aPrint[Val(aLayout[nPosVal][LAYOUT_TIPO])],;
			   								{ Iif(cLayImp<>"A" ,aLayout[nPosVal][LAYOUT_LINHA_INICIAL]+nLinha,aLayout[nPosVal][LAYOUT_LINHA_INICIAL]+nLinha+nLinImp++),;
			   								  nColVal,;
								   			  Transform(aDupl[nLin][3],"@E 9,999,999.99")} )

			EndIf
				
		Next		
	EndIf
EndIf

Return