#INCLUDE "rwmake.ch"
#INCLUDE "CCTR008.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR008   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Custos Horario de Utilizacao de Equipamentos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 01/06/05 ³Daniel Sobreira³ Convertido relatório para modelo Grafico   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR008()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni(STR0014,,2,,@lOk,"CCR008")  //"Custos Horario de Utilizacao de Equipamentos de Orcamento"
If lOk
	RptStatus( {|lEnd| CCR008Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR008Imp(lEnd,oPrint)
Local aItens	:= {}
Local nItem		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF1")       
dbSetOrder(1)
SetRegua(AF1->(RecCount()))
MsSeek(xFilial("AF1")+Mv_Par01,.T.)

PcoPrtCab(oPrint)
nLin+=150
//STR0015 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,2180,2500},.T.,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Vida Util",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Valor de",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Depreciacao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"             Operacao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"            Custo Horario",oPrint,2,1,RGBConv(230,230,230))
nLin+=32

//STR0016 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|           Juros  Combustivel|"
PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,1980,2180,2350,2500},.T.,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Potencia",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"(em anos)",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Horas/Ano",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Aquisicao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"e Juros",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Manutencao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Material",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Mao de Obra",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Improdutivo",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtivo",oPrint,2,1,RGBConv(230,230,230))

While !Eof() .And. (xFilial("AF1") == AF1->AF1_FILIAL) .And. (AF1->AF1_ORCAME >= Mv_Par01) .And. (AF1->AF1_ORCAME <= Mv_Par02)
	nLin+=50
	PcoPrtCol({20,1300,2500},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013 + AF1->AF1_ORCAME + " - " + AF1->AF1_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/)  //"Orcamento: "
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0010 + AF1->AF1_CLIENT + "/" + AF1->AF1_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF1->AF1_CLIENT+AF1->AF1_LOJA,"A1_NOME"),oPrint,2,1,/*RGBConv(190,190,100)*/) //"Cliente : "
	nLin+=32

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
	   Exit
	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR008Ini(@aItens,AF1->AF1_ORCAME)},STR0008)   //"Verificando valores..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados do orcamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nItem:= 1 To Len(aItens)
		If PcoPrtLim(nLin)	
			PcoPrtCab(oPrint)
			nLin+=150
			//STR0015 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
			PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,2180,2500},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Vida Util",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Valor de",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Depreciacao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"             Operacao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"            Custo Horario",oPrint,2,1,RGBConv(230,230,230))
			nLin+=32

			//STR0016 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|           Juros  Combustivel|"
			PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,1980,2180,2350,2500},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Potencia",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"(em anos)",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Horas/Ano",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Aquisicao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"e Juros",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Manutencao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Material",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Mao de Obra",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Improdutivo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtivo",oPrint,2,1,RGBConv(230,230,230))
			nLin+=50

			PcoPrtCol({20,1300,2500},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013 + AF1->AF1_ORCAME + " - " + AF1->AF1_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/)  //"Orcamento: "
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0010 + AF1->AF1_CLIENT + "/" + AF1->AF1_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF1->AF1_CLIENT+AF1->AF1_LOJA,"A1_NOME"),oPrint,2,1,/*RGBConv(190,190,100)*/) //"Cliente : "
			nLin+=32
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os equipamentos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,1980,2130,2300,2500},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aItens[nItem,1],oPrint,1,2,,,,)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aItens[nItem,2],oPrint,1,2,,,,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aItens[nItem,3],oPrint,1,2,,,,"AE8_POTENC")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aItens[nItem,4],oPrint,1,2,,,.T.,"AE8_VIDAUT")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aItens[nItem,5],oPrint,1,2,,,.T.,"AE8_HORANO")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aItens[nItem,6],oPrint,1,2,,,.T.,"AE8_AQUISI")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aItens[nItem,7],oPrint,1,2,,,.T.,"AE8_DEPREC")
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aItens[nItem,8],oPrint,1,2,,,.T.,"AE8_MANUT")
		PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,aItens[nItem,9],oPrint,1,2,,,.T.,"AE8_MATERI")
		PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,aItens[nItem,10],oPrint,1,2,,,.T.,"AE8_MDO")
		PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,aItens[nItem,11],oPrint,1,2,,,.T.,"AE8_CUSTIM")
		PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,aItens[nItem,12],oPrint,1,2,,,.T.,"B1_CUSTPRD")
		nLin+=32
	Next nItem	

	IncRegua()
	dbSelectArea("AF1")
	dbSkip()
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR008Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo horario dos equipamentos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0008Ini(aArray)		                       			  ³±±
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

Static Function CCR008Ini(aItens,cOrcame)
Local aArea   := GetArea()
Local nPos    := 0

ProcRegua(AF3->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os custos diretos e indiretos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF3")
dbSetOrder(1)

If MsSeek(xFilial("AF3")+cOrcame)
	While !Eof() .And. (xFilial("AF3")+cOrcame == AF3->AF3_FILIAL+AF3->AF3_ORCAME)
		If (AF3->AF3_PRODUT >= Mv_Par03) .And. (AF3->AF3_PRODUT <= Mv_Par04)

			SB1->(dbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1")+AF3->AF3_PRODUT))
	
			If (AllTrim(AF3->AF3_GRORGA) == "A")
				nPos:= aScan(aItens,{|x| x[1] == AF3->AF3_PRODUT})
				If (nPos == 0)
					aAdd(aItens,{AF3->AF3_PRODUT,PadR(SB1->B1_DESC, 30),AF3->AF3_POTENC,AF3->AF3_VIDAUT,AF3->AF3_HORANO,;
										AF3->AF3_AQUISI,AF3->AF3_DEPREC,AF3->AF3_MANUT,AF3->AF3_MATERI,AF3->AF3_MDO,;
										AF3->AF3_CUSIMP,AF3->AF3_CUSPRD,AF3->AF3_JUROS,AF3->AF3_COMBUS})
				EndIf
			EndIf	
		EndIf
		
        dbSelectArea("AF3")
        dbSkip()
	End
EndIf

RestArea(aArea)
Return