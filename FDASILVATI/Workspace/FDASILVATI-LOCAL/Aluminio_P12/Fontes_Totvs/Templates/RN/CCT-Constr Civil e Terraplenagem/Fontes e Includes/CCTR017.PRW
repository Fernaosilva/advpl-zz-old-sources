#include "protheus.ch"
#include "cctr017.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR017   ³ Rev.  ³ Edson Maricate        ³ Data ³ 07/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao das Composicoes Unitarias do Banco de Composicoes ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CCTR017()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local nRecAK1

Private nLin	:= 200
Private cRevisa

oPrint := PcoPrtIni("Composicoes" ,,2,,@lOk,"CCR017") 

If lOk
	RptStatus( {|lEnd| CCTR017Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
	
Return


Static Function CCTR017Imp(lEnd,oPrint)

Local Cabec1       := ""
Local Cabec2       := ""
Local aCompos      := {}
Local nItem        := 0
Local nCompos      := 0    
Local nSubA      := 0
Local nSubB      := 0
Local nSubE      := 0
Local nTotalA      := 0
Local nTotalB      := 0
Local nTotalD      := 0
Local nTotalE      := 0
Local nTotalF      := 0
Local nTotalG      := 0
Local nTotalH      := 0
Private nDecCst 	 := TamSX3("AE1_CUSTO")[2]
Private cTrunca	 := alltrim(str(MV_PAR03))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||CCR017Ini(@aCompos)},STR0006)  //"Verificando valores..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os dados da composicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aCompos))

For nCompos:= 1 To Len(aCompos)

	AE1->(dbSetOrder(1))
	AE1->(MsSeek(xFilial()+aCompos[nCompos,1]))
	nLin := 200
	PcoPrtCab(oPrint)
	PcoPrtCol({20,370,1850,2000,2250},.T.,2)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
	   Exit
	EndIf

	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AE1->AE1_ULTATU,oPrint,4,2,/*RgbColor*/,,,"AE1_ULTATU")
	nLin+=90

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados de equipamentos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"EQUIPAMENTOS ",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_HRIMPR")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_HRPROD")
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_CUSPRD")
	PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_CUSIMP")	
	PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55
	
	For nItem:= 1 To Len(aCompos[nCompos,5])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)			
			PcoPrtCol({20,370,1850,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,DTOC(AE1->AE1_ULTATU),oPrint,4,2,/*RgbColor*/,,,"AE1_ULTATU")
			nLin+=90
		EndIf
		PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCompos[nCompos,5,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCompos[nCompos,5,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCompos[nCompos,5,nItem,3],oPrint,1,2,,,,"AE2_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCompos[nCompos,5,nItem,4],oPrint,1,2,,,.T.,"AE2_QUANT")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCompos[nCompos,5,nItem,5],oPrint,1,2,,,.T.,"AE2_HRIMPR")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCompos[nCompos,5,nItem,6],oPrint,1,2,,,.T.,"AE2_HRPROD")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aCompos[nCompos,5,nItem,7],oPrint,1,2,,,.T.,"AE2_CUSPRD")
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aCompos[nCompos,5,nItem,8],oPrint,1,2,,,.T.,"AE2_CUSIMP")	
		PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,aCompos[nCompos,5,nItem,9],oPrint,1,2,,,.T.,"AE2_CSTITM")
		nLin+=55
		nSubA	+= aCompos[nCompos,5,nItem,9]
		
//		If AE1->AE1_TIPO == "1" //Unitario
			nTotalA+= PmsTrunca(cTrunca,aCompos[nCompos,5,nItem,9],nDecCst)
//		Else
//			nTotalA+= PmsTrunca(cTrunca,aCompos[nCompos,5,nItem,9]/AE1->AE1_PRODUC,nDecCst)	
//		EndIf
	Next nItem

	nLin+= 5

	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013,oPrint,1,2,/*RgbColor*/) //"( A ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nSubA,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")

	nLin+=55
        	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados da mao de obra. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoPrtCol({20,230,650,760,1000,1250,1500},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MAO DE OBRA",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_CUSTD")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55


	For nItem:= 1 To Len(aCompos[nCompos,6])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)			
			PcoPrtCol({20,370,1850,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,DTOC(AE1->AE1_ULTATU),oPrint,4,2,/*RgbColor*/,,,"AE1_ULTATU")
			nLin+=90
		EndIf

		PcoPrtCol({20,230,650,760,1000,1250,1500},.T.,2)
		
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCompos[nCompos,6,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCompos[nCompos,6,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCompos[nCompos,6,nItem,3],oPrint,1,2,,,,"AE2_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCompos[nCompos,6,nItem,5],oPrint,1,2,,,.T.,"AE2_QUANT")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCompos[nCompos,6,nItem,6],oPrint,1,2,,,.T.,"AE2_CUSTD")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCompos[nCompos,6,nItem,7],oPrint,1,2,,,.T.,"AE2_CSTITM")
		nLin+=55

		nSubB	+= aCompos[nCompos,6,nItem,7]
//		If AE1->AE1_TIPO == "1" //Unitario
			nTotalB+= PmsTrunca(cTrunca,aCompos[nCompos,6,nItem,7],nDecCst)
//		Else
//			nTotalB+= PmsTrunca(cTrunca,aCompos[nCompos,6,nItem,7]/AE1->AE1_PRODUC,nDecCst)	
//		EndIf
	Next nItem

	nLin+= 5

	PcoPrtCol({20,1250,1500},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0015,oPrint,1,2,/*RgbColor*/) //"( B ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nSubB,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")

	nLin+=55

	If AE1->AE1_TIPO == "1" //Unitario
		nTotalD := nTotalA+nTotalB
	Else
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( C ) PRODUCAO DA EQUIPE",oPrint,1,2,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,AE1->AE1_PRODUC,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_PRODUC")
	
		nLin+=55
	        	
		nTotalD := nTotalA+nTotalB
		
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( D ) CUSTO UNITARIO DE EXECUCAO (A + B)",oPrint,1,2,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")
	
		nLin+=55
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados dos materiais.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	PcoPrtCol({20,230,650,760,1000,1250,1500},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MATERIAIS",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_CUSTD")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55

	For nItem:= 1 To Len(aCompos[nCompos,7])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)			
			PcoPrtCol({20,370,1850,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,DTOC(AE1->AE1_ULTATU),oPrint,4,2,/*RgbColor*/,,,"AE1_ULTATU")
			nLin+=90
		EndIf

		PcoPrtCol({20,230,650,760,1000,1250,1500},.T.,2)
		
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCompos[nCompos,7,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCompos[nCompos,7,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCompos[nCompos,7,nItem,3],oPrint,1,2,,,,"AE2_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCompos[nCompos,7,nItem,4],oPrint,1,2,,,.T.,"AE2_QUANT")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCompos[nCompos,7,nItem,5],oPrint,1,2,,,.T.,"AE2_CUSTD")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCompos[nCompos,7,nItem,6],oPrint,1,2,,,.T.,"AE2_CSTITM")
		nLin+=55

		nSubE += aCompos[nCompos,7,nItem,6]
		If AE1->AE1_TIPO == "1" 
			nTotalE+= PmsTrunca(cTrunca,aCompos[nCompos,7,nItem,6],nDecCst)
		Else
			If AE1->AE1_TPPRDE <> "2"
				nTotalE+= PmsTrunca(cTrunca,aCompos[nCompos,7,nItem,6],nDecCst)			
			Else
				nTotalE+= PmsTrunca(cTrunca,aCompos[nCompos,7,nItem,6]/AE1->AE1_PRODUC,nDecCst)	
			EndIf
		EndIf

	Next nItem
         
	nLin+= 5

	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0020,oPrint,1,2,/*RgbColor*/) //"( E ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nSubE,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")

	nLin+= 55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados de transporte   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	PcoPrtCol({20,230,650,760,1000,1250,1500,1750},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"TRANSPORTE",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_DMTX")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_CUSTD")
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55

	For nItem:= 1 To Len(aCompos[nCompos,8])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)			
			PcoPrtCol({20,370,1850,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,DTOC(AE1->AE1_ULTATU),oPrint,4,2,/*RgbColor*/,,,"AE1_ULTATU")
			nLin+=90
		EndIf

		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCompos[nCompos,8,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCompos[nCompos,8,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCompos[nCompos,8,nItem,3],oPrint,1,2,,,,"AE2_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCompos[nCompos,8,nItem,4],oPrint,1,2,,,.T.,"AE2_QUANT")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCompos[nCompos,8,nItem,5],oPrint,1,2,,,.T.,"AE2_DMTX")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCompos[nCompos,8,nItem,6],oPrint,1,2,,,.T.,"AE2_CUSTD")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aCompos[nCompos,8,nItem,7],oPrint,1,2,,,.T.,"AE2_CSTITM")
		nLin+=55

		nTotalF+= aCompos[nCompos,8,nItem,7]
	Next nItem

	nLin+= 5

	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( F ) TOTAL",oPrint,1,2,/*RgbColor*/) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalF,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")

	nLin+= 55

	If AE1->AE1_TIPO == "1" //Unitario
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"CUSTO UNITARIO TOTAL ( A + B + E + F )",oPrint,2,1,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD+nTotalE+nTotalF,oPrint,2,1,/*RgbColor*/,,.T.,"AE1_CUSTO")
	
		nLin+= 55
	Else
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"CUSTO UNITARIO TOTAL ( D + E + F )",oPrint,2,1,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD+nTotalE+nTotalF,oPrint,2,1,/*RgbColor*/,,.T.,"AE1_CUSTO")
	
		nLin+= 55
	EndIf
	
	
	IncRegua()
	nSubA:= 0
	nSubB:= 0
	nSubE:= 0
	nTotalA:= 0
	nTotalB:= 0
	nTotalD:= 0
	nTotalE:= 0
	nTotalF:= 0
	nTotalG:= 0
	nTotalH:= 0	
Next nCompos


Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR017Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os dados das composicoes							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0017Ini(aArray)		                       			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR017Ini(aCompos, cCompOrig)
Local aArea   := GetArea()

Default cCompOrig := Mv_Par01

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("AE1")       
dbSetOrder(1)
ProcRegua(AE1->(RecCount()))
MsSeek(xFilial("AE1")+cCompOrig,.T.)

If (AE1->AE1_FILIAL == xFilial("AE1")) .And. (AE1->AE1_COMPOS >= cCompOrig)
	While !AE1->(Eof()) .And. (AE1->AE1_COMPOS >= cCompOrig) .And. (AE1->AE1_COMPOS <= Mv_Par02)

		// inclui a composição e a subcomposições
		CCR017Aux(@aCompos, AE1->AE1_COMPOS)

		IncProc()

		dbSelectArea("AE1")
		AE1->(dbSkip())
	End
EndIf

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR017Aux  ³ Autor ³ Adriano Ueda          ³ Data ³ 03/08/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Le os dados de uma composição e as subcomposições relaciona-³±±
±±³           das.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0017Aux(aCompos, cComp)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR017Aux(aCompos, cComp) 
	Local aAreaAE1 := AE1->(GetArea())
	Local aAreaAE4 := AE4->(GetArea())

	Local nCompos := 0
	Local nCustd  := 0

	Local cCompos := ""

	dbSelectArea("AE1")
	AE1->(dbSetOrder(1))
	If !AE1->(MsSeek(xFilial("AE1") + cComp))
		Return
	EndIf

	Aadd(aCompos, {AE1->AE1_COMPOS,AE1->AE1_DESCRI,AE1->AE1_UM,AE1->AE1_ULTATU,{},{},{},{},{},{}})
	nCompos:= Len(aCompos)
	
	// verifica os itens da composição
	dbSelectArea("AE2")
	dbSetOrder(1)
	If MsSeek(xFilial("AE2") + AE1->AE1_COMPOS)
		While !Eof() .And. (xFilial("AE2") + AE1->AE1_COMPOS == AE2->AE2_FILIAL + AE2->AE2_COMPOS)
			If !Empty(AE2->AE2_PRODUT)
				dbSelectArea("SB1")
				dbSetOrder(1)
				If MsSeek(xFilial("SB1")+AE2->AE2_PRODUT)

					// calcula o custo standard da composição
					nCustd:= (AE2->AE2_HRPROD * SB1->B1_CUSTD) + (AE2->AE2_HRIMPR * SB1->B1_CUSTIMP)
					Do Case
						Case AllTrim(SB1->B1_GRORGAO) == "A" //Equipamentos
							aAdd(aCompos[nCompos,5],{SB1->B1_COD, SB1->B1_DESC,SB1->B1_UM,AE2->AE2_QUANT,AE2->AE2_HRIMPR,AE2->AE2_HRPROD,SB1->B1_CUSTD,SB1->B1_CUSTIMP,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1",AE1->AE1_PRODUC,1), nDecCst)})
						Case AllTrim(SB1->B1_GRORGAO) == "B" //Mao de Obra
							aAdd(aCompos[nCompos,6],{SB1->B1_COD, SB1->B1_DESC,SB1->B1_UM,0,AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1",AE1->AE1_PRODUC,1), nDecCst)})
						Case AllTrim(SB1->B1_GRORGAO) == "E" //Materiais
							aAdd(aCompos[nCompos,7],{SB1->B1_COD,SB1->B1_DESC,SB1->B1_UM,AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE) ,AE1->AE1_PRODUC,1) , nDecCst)})							
						Case AllTrim(SB1->B1_GRORGAO) == "F" //Transportes
							aAdd(aCompos[nCompos,8],{SB1->B1_COD,SB1->B1_DESC,SB1->B1_UM,AE2->AE2_QUANT,AE2->AE2_DMTX,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd , nDecCst)})
						OtherWise // considera como material
							aAdd(aCompos[nCompos,7],{SB1->B1_COD,PadR(SB1->B1_DESC, 30),SB1->B1_UM,AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE) ,AE1->AE1_PRODUC,1) , nDecCst)})

					EndCase
				EndIf
			Else
				dbSelectArea("AE8")
				dbSetOrder(1)
				If MsSeek(xFilial("AE8")+AE2->AE2_RECURS)

					// calcula o custo standard da composicao
					nCustd:= (AE2->AE2_HRPROD * AE8->AE8_VALOR) + (AE2->AE2_HRIMPR * AE8->AE8_CUSTIM)
					Do Case
						Case AllTrim(AE8->AE8_GRORGA) == "A" //Equipamentos
							aAdd(aCompos[nCompos,5],{AE8->AE8_RECURS, AE8->AE8_DESCRI,"HR",AE2->AE2_QUANT,AE2->AE2_HRPROD,AE2->AE2_HRIMPR,AE8->AE8_VALOR,AE8->AE8_CUSTIM,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1",AE1->AE1_PRODUC,1), nDecCst)})
									
						Case AllTrim(AE8->AE8_GRORGAO) == "B" //Mao de Obra
							aAdd(aCompos[nCompos,6],{AE8->AE8_RECURS, AE8->AE8_DESCRI,"HR",0,AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd / If(AE1->AE1_TIPO!="1",AE1->AE1_PRODUC,1), nDecCst)})

						Case AllTrim(AE8->AE8_GRORGAO) == "E" //Material
							aAdd(aCompos[nCompos,7],{AE8->AE8_RECURS,AE8->AE8_DESCRI,"HR",AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd  / If(AE1->AE1_TIPO!="1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE) ,AE1->AE1_PRODUC,1) , nDecCst)})

						Case AllTrim(AE8->AE8_GRORGAO) == "F" //Transportes
							aAdd(aCompos[nCompos,8],{AE8->AE8_RECURS,AE8->AE8_DESCRI,"HR",AE2->AE2_QUANT,AE2->AE2_DMTX,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd , nDecCst)})

						OtherWise // considera como material
							aAdd(aCompos[nCompos,7],{AE8->AE8_RECURS,AE8->AE8_DESCRI,"HR",AE2->AE2_QUANT,nCustd,PMSTrunca(cTrunca, AE2->AE2_QUANT * nCustd  / If(AE1->AE1_TIPO!="1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE) ,AE1->AE1_PRODUC,1) , nDecCst)})
		
					EndCase
				EndIf
			EndIf
						
			dbSelectArea("AE2")
			dbSkip()
		End
	EndIf
			
	// verifica todas as despesas/Transporte da Compos.
	dbSelectArea("AE3")
	dbSetOrder(1)
	If MsSeek(xFilial("AE3") + AE1->AE1_COMPOS)
		While !Eof() .And. (xFilial("AE3") + AE1->AE1_COMPOS == AE3->AE3_FILIAL + AE3->AE3_COMPOS)
			If !Empty(AE3->AE3_DMT)
				aAdd(aCompos[nCompos,8],{"DSP:"+AE3->AE3_ITEM,AE3->AE3_DESCRI,"HR",AE3->AE3_CONSUM,AE3->AE3_DMT,AE3->AE3_CUSTO,PMSTrunca(cTrunca, AE3->AE3_VALOR , nDecCst)})
			Else
				aAdd(aCompos[nCompos,7],{"DSP:"+AE3->AE3_ITEM,AE3->AE3_DESCRI,"UN",1,AE3->AE3_VALOR,PMSTrunca(cTrunca, AE3->AE3_VALOR , nDecCst)})
			EndIf
				
			dbSelectArea("AE3")
			dbSkip()
		End
	EndIf
			
	aAuxArea	:= AE1->(GetArea())

	// verifica as subcomposicoes
	dbSelectArea("AE4")
	dbSetOrder(1)
	cCompos := xFilial("AE4") + AE1->AE1_COMPOS
	If MsSeek( cCompos )
		While !Eof() .And. (cCompos == AE4->AE4_FILIAL + AE4->AE4_COMPOS)
			AE1->(dbSetOrder(1))
			AE1->(dbSeek(xFilial()+AE4->AE4_SUBCOM))
			nCustoD:= ExecTemplate("CCTAE1CALC",.F.,.F.,{AE4->AE4_SUBCOM ,cTrunca})
			aAdd(aCompos[nCompos,7],{"C:"+AE4->AE4_SUBCOM,AE1->AE1_DESCRI,AE1->AE1_UM,AE4->AE4_QUANT,nCustoD,PMSTrunca(cTrunca, nCustoD*AE4->AE4_QUANT , nDecCst) })							

			// inclui recursivamente as sub-composições			
			
			If Alltrim(Str(mv_par04)) == "1"
				CCR017Aux(@aCompos, AE4->AE4_SUBCOM)
			EndIf
			
			dbSelectArea("AE4")
			dbSkip()
		End
	EndIf

	RestArea(aAuxArea)
	RestArea(aAreaAE4)
	RestArea(aAreaAE1)
Return
