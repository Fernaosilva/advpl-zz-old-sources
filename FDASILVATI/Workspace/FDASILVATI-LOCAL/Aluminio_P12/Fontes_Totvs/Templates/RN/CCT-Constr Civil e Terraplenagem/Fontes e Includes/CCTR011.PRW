#INCLUDE "CCTR011.ch"
#INCLUDE "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR011   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 11/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Composicao dos Precos Unitarios do Orcamento    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 16/05/05 ³Daniel Sobreira³ Passado relatório para mod. Grafico        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR011()

Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni("Composicoes - Orcamento",,2,,@lOk,"CCR011")  
If lOk
	RptStatus( {|lEnd| CCTR011Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCTR011Imp(lEnd,oPrint)
Local aTarefas     := {}
Local nItem        := 0
Local nTarefa      := 0    
Local nTotalA      := 0
Local nTotalB      := 0
Local nTotalD      := 0
Local nTotalE      := 0
Local nTotalF      := 0
Local nTotalG      := 0
Local nDecCst  	   := TamSX3("AF2_CUSTO")[2]
Local cTrunca	   :="1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||CCR011Ini(@aTarefas)},STR0006) //"Verificando valores..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os dados do Orcamento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aTarefas))
For nTarefa:= 1 To Len(aTarefas)
	
	If FieldPos("AF1_TRUNCA") > 0
		cTrunca:=AF1->AF1_TRUNCA
	Else
		cTrunca:="1"
	EndIf

	AF2->(dbGoto(aTarefas[nTarefa,1]))	

	dbSelectArea("AF1")
	dbSetOrder(1)
	dbSeek(xFilial()+AF2->AF2_ORCAME)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os custos da tarefas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin := 200
	PcoPrtCab(oPrint)
	PcoPrtCol({20,230,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
	nLin+=55   
	PcoPrtCol({20,370,1750,1900,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM    ,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
	nLin+=90

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
	   Exit
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados de equipamentos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
		nLin+=55   
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
		nLin+=90
	EndIf
	PcoPrtCol({20,230,650,760,1000,1500,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"EQUIPAMENTOS ",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Unidade",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,space(8)+"Quantidade",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,space(15)+"H o r a s   U t i l i z a d a s",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,space(40)+"C u s t o s",oPrint,2,1,RGBConv(230,230,230))
	nLin+=32
	PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,space(9)+"Produtivas",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,space(7)+"Improdutivas",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,space(5)+"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,space(3)+"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,space(3)+"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55

	For nItem:= 1 To Len(aTarefas[nTarefa,3])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
			nLin+=55   
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
			nLin+=90
		

			PcoPrtCol({20,230,650,760,1000,1500,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"EQUIPAMENTOS ",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Unidade",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,space(8)+"Quantidade",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,space(15)+"H o r a s   U t i l i z a d a s",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,space(40)+"C u s t o s",oPrint,2,1,RGBConv(230,230,230))
			nLin+=32
			PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,space(9)+"Produtivas",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,space(7)+"Improdutivas",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,space(5)+"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,space(3)+"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,space(3)+"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
			nLin+=55
		EndIf
		PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,3,nItem,1],oPrint,1,2,,,,"AF3_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,3,nItem,2],oPrint,1,2,,,,"SB1_DESC") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,3,nItem,3],oPrint,1,2,,,,"SB1_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,3,nItem,4],oPrint,1,2,,,.T.,"AF3_QUANT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,3,nItem,6],oPrint,1,2,,,.T.,"AF3_HRPROD")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,3,nItem,5],oPrint,1,2,,,.T.,"AF3_HRIMPR")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,3,nItem,7],oPrint,1,2,,,.T.,"AF3_CUSPRD")
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aTarefas[nTarefa,3,nItem,8],oPrint,1,2,,,.T.,"AF3_CUSIMP")	
		PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,aTarefas[nTarefa,3,nItem,9],oPrint,1,2,,,.T.,"AF3_CUSTD")
		nLin+=55
//		If AE1->AE1_TIPO == "1" //Unitario
			nTotalA+= PmsTrunca(cTrunca,aTarefas[nTarefa,3,nItem,9],nDecCst,AF2->AF2_QUANT)
//		Else
//			nTotalA+= PmsTrunca(cTrunca,aTarefas[nTarefa,3,nItem,9]/AFA->AFA_PRODUC,nDecCst,AF2->AF2_QUANT)	
//		EndIf
	Next nItem
	nLin+= 5
	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0012,oPrint,1,2,/*RgbColor*/) //"( A ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalA,oPrint,1,2,/*RgbColor*/,,.T.,"AF3_CUSTD")
	nLin+=55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados da mao de obra. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MAO DE OBRA",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Encargos",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF3_QUANT")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Salario c/ Encargos",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55
//	@nLin,00  PSAY STR0013 //"MAO DE OBRA                                                          Encargos                 Quantidade                                 Salario c/ Encargos              Custo Horario"

	For nItem:= 1 To Len(aTarefas[nTarefa,4])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
			nLin+=55   
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
			nLin+=90
		

			PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MAO DE OBRA",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Encargos",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF3_QUANT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Salario c/ Encargos",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
			nLin+=55
		EndIf
		PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,4,nItem,1],oPrint,1,2,,,,"AF3_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,4,nItem,2],oPrint,1,2,,,,"AF3_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,4,nItem,3],oPrint,1,2,,,,"AF3_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,4,nItem,4],oPrint,1,2,,,.T.,"AF1_ENCARG")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,4,nItem,5],oPrint,1,2,,,.T.,"AF3_QUANT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,4,nItem,6],oPrint,1,2,,,.T.,"AF3_CUSTD")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,4,nItem,7],oPrint,1,2,,,.T.,"AF3_CUSPRD")
		nLin+=55
//		If AE1->AE1_TIPO == "1" //Unitario
			nTotalB+= PmsTrunca(cTrunca,aTarefas[nTarefa,4,nItem,7],nDecCst,AF2->AF2_QUANT)
//		Else
//			nTotalB+= PmsTrunca(cTrunca,aTarefas[nTarefa,4,nItem,7]/AE1->AE1_PRODUC,nDecCst,AF2->AF2_QUANT)	
//		EndIf
	Next nItem

	nLin+= 5
	PcoPrtCol({20,1250,1500},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0014,oPrint,1,2,/*RgbColor*/) //"( B ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalB,oPrint,1,2,/*RgbColor*/,,.T.,"AF3_CUSTD")
	nLin+=55
  
//	If AE1->AE1_TIPO == "1" //Unitario
	If AF2->AF2_TIPO == "1" //Unitario
		nTotalD := nTotalA+nTotalB
	Else
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( C ) PRODUCAO DA EQUIPE",oPrint,1,2,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,AF2->AF2_PRODUC,oPrint,1,2,/*RgbColor*/,,.T.,"AF2_PRODUC")
		nLin+=55
		nTotalD := nTotalA+nTotalB
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( D ) CUSTO UNITARIO DE EXECUCAO ( A + B )",oPrint,1,2,/*RgbColor*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD,oPrint,1,2,/*RgbColor*/,,.T.,"AF2_CUSTO")
		nLin+=55
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o custo horario total (Custo Equipamentos + Mao de Obra).³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
		nLin+=55   
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
		nLin+=90
	
	EndIf

//	/ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//	//³Imprime os dados da producao e total horario.  ³
//	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	nTotalD := nTotalA + nTotalB
//	nLin+= 5
//	PcoPrtCol({20,2000,2250},.T.,1)
//	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( D ) CUSTO HORARIO TOTAL ( A + B )",oPrint,1,2,/*RgbColor*/)
//	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD,oPrint,1,2,/*RgbColor*/,,.T.,"AF3_CUSTD")
//	nLin+= 55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados dos materiais.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
		nLin+=55   
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
		nLin+=90
	
	EndIf
	PcoPrtCol({20,230,1000,1250,1500,1800,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MATERIAIS",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55
//	@nLin,00  PSAY STR0018 //"MATERIAIS                                                             Unidade                      Custo                                 Consumo                           Custo Horario"
	For nItem:= 1 To Len(aTarefas[nTarefa,5])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
			nLin+=55   
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
			nLin+=90
		

			PcoPrtCol({20,230,1000,1250,1500,1800,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MATERIAIS",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF3_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
			nLin+=55
		EndIf
		PcoPrtCol({20,230,1000,1250,1500,1800,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,5,nItem,1],oPrint,1,2,,,,"AF3_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,5,nItem,2],oPrint,1,2,,,,"AF3_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,5,nItem,3],oPrint,1,2,,,,"AF3_UM") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,5,nItem,4],oPrint,1,2,,,.T.,"AF3_CUSPRD")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,5,nItem,5],oPrint,1,2,,,.T.,"AF3_QUANT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,5,nItem,6],oPrint,1,2,,,.T.,"AF3_CUSTD")
		nLin+=55

		nTotalE+= aTarefas[nTarefa,5,nItem,6]
	Next nItem
	nLin+= 5
	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0019,oPrint,1,2,/*RgbColor*/) //"( E ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalE,oPrint,1,2,/*RgbColor*/,,.T.,"AF3_CUSTD")
	nLin+= 55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados dos transportes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
		nLin+=55   
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
		nLin+=90
	EndIf
	PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"TRANSPORTE",oPrint,2,1,RGBConv(230,230,230)) 
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF4_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMTT")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMTP")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMT")
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_CONSUM")
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_CUSTO")
	PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Unitario",oPrint,2,1,RGBConv(230,230,230),,.T.)
	nLin+=55
//	@nLin,00  PSAY STR0020 //"TRANSPORTE                                               DMT(T)                   DMT(P)                      DMT             Consumo          Custo                     Custo Unitario"

	For nItem:= 1 To Len(aTarefas[nTarefa,6])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
			nLin+=55   
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
			nLin+=90
		

			PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"TRANSPORTE",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AF4_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMTT")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMTP")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_DMT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_CONSUM")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF4_CUSTO")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Unitario",oPrint,2,1,RGBConv(230,230,230),,.T.)
			nLin+=55
		EndIf
		PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,6,nItem,1],oPrint,1,2,,,,"AF4_PRODUT") 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,6,nItem,2],oPrint,1,2,,,,"AF4_DESCRI") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,6,nItem,3],oPrint,1,2,,,.T.,"AF4_DMTT")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,6,nItem,4],oPrint,1,2,,,.T.,"AF4_DMTP")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,6,nItem,5],oPrint,1,2,,,.T.,"AF4_DMT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,6,nItem,6],oPrint,1,2,,,.T.,"AF4_CONSUM")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,6,nItem,7],oPrint,1,2,,,.T.,"AF4_CUSTO")
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aTarefas[nTarefa,6,nItem,8],oPrint,1,2,,,.T.,"AF4_VALOR")
		nLin+=55
		nTotalF+= aTarefas[nTarefa,6,nItem,8]
	Next nItem
	nLin+= 5
	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0021,oPrint,1,2,/*RgbColor*/) 	//"( F ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalF,oPrint,1,2,/*RgbColor*/,,.T.,"AF4_VALOR")
	nLin+= 55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados das despesas.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoPrtCol({20,230,300,2000,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"DESPESAS",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Item",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Valor",oPrint,2,1,RGBConv(230,230,230))
	nLin+=55
//	@nLin,00  PSAY STR0022 //"DESPESAS                                                            Item                Descricao                                                                                Valor"
	For nItem:= 1 To Len(aTarefas[nTarefa,7])
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
			nLin+=55   
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
			nLin+=90
		

			PcoPrtCol({20,230,300,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"DESPESAS",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Item",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Valor",oPrint,2,1,RGBConv(230,230,230))
			nLin+=55
		EndIf
		PcoPrtCol({20,230,300,2000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,7,nItem,3],oPrint,1,2,,,,"AFB_TIPOD")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,7,nItem,1],oPrint,1,2,,,,"AFB_ITEM") 
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,7,nItem,2],oPrint,1,2,,,,"AFB_DESCRI") 
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,7,nItem,5],oPrint,1,2,,,.T.,"AF4_VALOR")
		nLin+=55
		nTotalG+= aTarefas[nTarefa,7,nItem,5]
	Next nItem
	nLin+= 5
	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0023,oPrint,1,2,/*RgbColor*/) //"( G ) TOTAL"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalG,oPrint,1,2,/*RgbColor*/,,.T.,"AF4_VALOR")
	nLin+= 55

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os totais.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF1->AF1_ORCAME,oPrint,4,2,/*RgbColor*/,,,"AF1_ORCAME")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF1->AF1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF1_DESCRI")
		nLin+=55   
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF2->AF2_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AF2_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF2->AF2_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF2->AF2_UM,oPrint,4,2,/*RgbColor*/,,,"AF2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF2->AF2_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF2_TAREFA")
		nLin+=90
	EndIf
	nLin+= 5
	PcoPrtCol({20,2000,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0024,oPrint,1,2,/*RgbColor*/) //"( H ) CUSTO UNITARIO DIRETO ( D + E + F + G )"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,(nTotalD + nTotalE + nTotalF + nTotalG),oPrint,1,2,/*RgbColor*/,,.T.,"AF3_CUSTD")
	nLin+= 55

	nTotalA:= 0
	nTotalB:= 0
	nTotalD:= 0
	nTotalE:= 0
	nTotalF:= 0
	nTotalG:= 0
	
	IncRegua()

	aTarefa:= {}

	dbSelectArea("AF1")
	dbSkip()
Next nTarefa

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR011Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 11/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os dados das tarefas								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0011Ini(aArray)		                       			  ³±±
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

Static Function CCR011Ini(aTarefas)
Local aArea    := GetArea()
Local nTarefa  := 0
Local nQuantAF3:= 0
Local nValorAF4:= 0
Local nDecCst  := TamSX3("AF2_CUSTO")[2]
Local cTrunca  := "1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF1")       
dbSetOrder(1)
ProcRegua(AF1->(RecCount()))
MsSeek(xFilial("AF1")+Mv_Par01,.T.)
While !Eof() .And. (xFilial("AF1") == AF1->AF1_FILIAL) .And. (AF1->AF1_ORCAME >= Mv_Par01) .And. (AF1->AF1_ORCAME <= Mv_Par02)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica os custos da tarefa.		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AF2")
	dbSetOrder(1)
	If MsSeek(xFilial("AF2") + AF1->AF1_ORCAME)
		While !Eof() .And. (xFilial("AF2") + AF1->AF1_ORCAME == AF2->AF2_FILIAL + AF2->AF2_ORCAME)
		   If AF2->AF2_TAREFA >= mv_par03 .And. AF2->AF2_TAREFA <= mv_par04 .And.;
		      AF2->AF2_GRPCOM >= mv_par05 .And. AF2->AF2_GRPCOM <= mv_par06 .And.;
		      AF2->AF2_COMPOS >= mv_par07 .And. AF2->AF2_COMPOS <= mv_par08 
		    	aAdd(aTarefas,{AF2->(Recno()),AF2->AF2_DESCRI,{},{},{},{},{},AF2->AF2_BDI,AF2->AF2_VALBDI,{AF2->AF2_TIPO,AF2->AF2_PRODUC},AF2->AF2_TOTAL})
		    	nTarefa:= Len(aTarefas)
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica todos os produtos da tarefa classificados pelo GRUPO DNER.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AF3")
				dbSetOrder(1)
				If MsSeek(xFilial("AF3") + AF1->AF1_ORCAME + AF2->AF2_TAREFA)

					DbSelectArea("AF1")
					If AF1->(FieldPos("AF1_TRUNCA")) > 0
						DbSetOrder(1)
						If (MSseek(XFILIAL("AF3")+AF3->AF3_ORCAME))
							cTrunca:=AF1->AF1_TRUNCA
						EndIf
					Else
						cTrunca:="1"
					EndIf
				
					While !Eof() .And. (xFilial("AF3") + AF1->AF1_ORCAME + AF2->AF2_TAREFA == AF3->AF3_FILIAL + AF3->AF3_ORCAME + AF3->AF3_TAREFA)
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a quantidade dos produtos.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SB1->(dbSetOrder(1))
						SB1->(MsSeek(xFilial("SB1")+AF3->AF3_PRODUT))
						nQuantAF3:= AF3->AF3_QUANT
						If (AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS)) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0	

							// descricao do produto						
							Do Case
								Case AllTrim(AF3->AF3_GRORGA) == "A" //Equipamentos
									aAdd(aTarefas[nTarefa,3],{AF3->AF3_PRODUT, PadR(SB1->B1_DESC, 30),SB1->B1_UM, nQuantAF3,AF3->AF3_HRPROD,AF3->AF3_HRIMPR,AF3->AF3_CUSPRD,AF3->AF3_CUSIMP,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3/If(AF2->AF2_TIPO=="2",AF2->AF2_PRODUC,1),nDecCst,1)})
									
								Case AllTrim(AF3->AF3_GRORGA) == "B" //Mao de Obra
									aAdd(aTarefas[nTarefa,4],{AF3->AF3_PRODUT, PadR(SB1->B1_DESC, 30),SB1->B1_UM, AF1->AF1_ENCARG,nQuantAF3,AF3->AF3_CUSTD,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3/If(AF2->AF2_TIPO=="2",AF2->AF2_PRODUC,1),nDecCst,1)})
			       			
								Case Empty(AF3->AF3_GRORGA) .Or. AllTrim(AF3->AF3_GRORGA) == "E" //Materiais
									aAdd(aTarefas[nTarefa,5],{AF3->AF3_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM,AF3->AF3_CUSTD,nQuantAF3,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3,nDecCst,1)})
							EndCase
						Else
							// descricao do recurso
							AE8->(dbSetOrder(1))
							AE8->(MsSeek(xFilial("AE8") + AF3->AF3_RECURS))

							Do Case
								Case AllTrim(AF3->AF3_GRORGA) == "A" //Equipamentos
									aAdd(aTarefas[nTarefa,3],{AF3->AF3_RECURS, PadR(AE8->AE8_DESCRI, 30),"HR", nQuantAF3,AF3->AF3_HRPROD,AF3->AF3_HRIMPR,AF3->AF3_CUSPRD,AF3->AF3_CUSIMP,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3/If(AF2->AF2_TIPO=="2",AF2->AF2_PRODUC,1),nDecCst,1)})
								
								Case AllTrim(AF3->AF3_GRORGA) == "B" //Mao de Obra
									aAdd(aTarefas[nTarefa,4],{AF3->AF3_RECURS, PadR(AE8->AE8_DESCRI, 30),"HR", AF1->AF1_ENCARG,nQuantAF3,AF3->AF3_CUSTD,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3/If(AF2->AF2_TIPO=="2",AF2->AF2_PRODUC,1),nDecCst,1)})
	
								Case Empty(AF3->AF3_GRORGA) .Or. AllTrim(AF3->AF3_GRORGA) == "E" //Materiais
									aAdd(aTarefas[nTarefa,5],{AF3->AF3_RECURS, PadR(AE8->AE8_DESCRI, 30), "HR",AF3->AF3_CUSTD,nQuantAF3,PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3,nDecCst,1)})
							EndCase
						EndIf
	
						dbSelectArea("AF3")
						dbSkip()
					End
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica todas as despesas da tarefa.							  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AF4")
				dbSetOrder(1)
				If MsSeek(xFilial("AF4") + AF1->AF1_ORCAME + AF2->AF2_TAREFA)
					While !Eof() .And. (xFilial("AF4") + AF1->AF1_ORCAME + AF2->AF2_TAREFA == AF4->AF4_FILIAL + AF4->AF4_ORCAME + AF4->AF4_TAREFA)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValorAF4:= AF4->AF4_VALOR
	
						If !Empty(AF4->AF4_DMT)
							aAdd(aTarefas[nTarefa,6],{AF4->AF4_ITEM,Left(AF4->AF4_DESCRI,30),AF4->AF4_DMTT,AF4->AF4_DMTP,AF4->AF4_DMT,(AF4->AF4_CONSUM * AF2->AF2_QUANT),AF4->AF4_CUSTO,PmsTrunca(cTrunca,nValorAF4,nDecCst,1)})
						Else
							aAdd(aTarefas[nTarefa,7],{AF4->AF4_ITEM,Left(AF4->AF4_DESCRI,40),AF4->AF4_TIPOD,Posicione("SX5",1,xFilial("SX5")+"FD"+AF4->AF4_TIPOD,"X5DESCRI()"),PmsTrunca(cTrunca,nValorAF4,nDecCst,1)})
						EndIf
						
						dbSelectArea("AF4")
						dbSkip()
					End
				EndIf
	      EndIf
	      dbSelectArea("AF2")
	      dbSkip()
		End
	EndIf
	
	IncProc()
	dbSelectArea("AF1")
	dbSkip()
End

RestArea(aArea)
Return