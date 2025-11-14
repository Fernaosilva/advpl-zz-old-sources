#include "cctr010.ch"
#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR010   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Composicao dos Precos Unitarios do Projeto	  ³±±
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
Template Function CCTR010()

Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

T_CCTSx1Revisa("CCR010","03")

oPrint := PcoPrtIni("Relacao de Composicoes de Precos Unitarios - Projetos" ,,2,,@lOk,"CCR010") 
If lOk
	RptStatus( {|lEnd| CCTR010Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCTR010Imp(lEnd,oPrint)
Local aTarefas     	:= {}
Local nItem        	:= 0
Local nTarefa      	:= 0    
Local nTotalA      	:= 0
Local nTotalB      	:= 0
Local nTotalC      	:= 0
Local nTotalE      	:= 0
Local nTotalF      	:= 0
Local nTotalG      	:= 0
Local nDecCst      	:= TamSX3("AF9_CUSTO")[2]
Local cTrunca      	:= ""
Local lUsaAJT		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")       
dbSetOrder(1)
SetRegua(AF8->(RecCount()))
MsSeek(xFilial("AF8")+Mv_Par01,.T.)
While !Eof() .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)

	If FieldPos("AF8_TRUNCA") > 0
		cTrunca := AF8->AF8_TRUNCA
	Else
		cTrunca := "1"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Versao do Projeto.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes unicas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR010Ini(@aTarefas,AF8->AF8_PROJET,cRevisa, lUsaAJT )},STR0007) //"Verificando valores..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados do Orcamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(Len(aTarefas))
	For nTarefa:= 1 To Len(aTarefas)
		nLin := 200
		PcoPrtCab(oPrint)
		PcoPrtCol({20,230,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
		nLin+=55
		
		PcoPrtCol({20,370,1750,1900,2250},.T.,2)
		Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_COMPOS")
		Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
		nLin+=90

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
		   Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados de equipamentos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,230,650,760,1000,1500,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"EQUIPAMENTOS",oPrint,2,1,RGBConv(230,230,230)) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Unidade",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"        Quantidade",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"               H o r a s   U t i l i z a d a s",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"                                         C u s t o s",oPrint,2,1,RGBConv(230,230,230))
		nLin+=32

		PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"         Produtivas",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"       Improdutivas",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"     Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"   Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"   Custo Total ",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=55

		For nItem:= 1 To Len(aTarefas[nTarefa,3])
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55       
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_UM")
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS ,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI ,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM     ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA ,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90

				PcoPrtCol({20,230,650,760,1000,1500,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"EQUIPAMENTOS",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Unidade",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"        Quantidade",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"               H o r a s   U t i l i z a d a s",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"                                         C u s t o s",oPrint,2,1,RGBConv(230,230,230))
				nLin+=32
				PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30," ",oPrint,6,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"         Produtivas",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"       Improdutivas",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"     Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"   Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"   Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,3,nItem,1],oPrint,1,2,,,,"AFA_PROJET") 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,3,nItem,2],oPrint,1,2,,,,"AFA_DESCRI") 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,3,nItem,3],oPrint,1,2,,,,"AFA_UM") 
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,3,nItem,4],oPrint,1,2,,,.T.,"AFA_QUANT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,3,nItem,6],oPrint,1,2,,,.T.,"AFA_HRPROD")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,3,nItem,5],oPrint,1,2,,,.T.,"AFA_HRIMPR")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,3,nItem,7],oPrint,1,2,,,.T.,"AFA_CUSPRD")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aTarefas[nTarefa,3,nItem,8],oPrint,1,2,,,.T.,"AFA_CUSIMP")	
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,aTarefas[nTarefa,3,nItem,9],oPrint,1,2,,,.T.,"AFA_CUSTD")
			nLin+=55
//			If AE1->AE1_TIPO == "1" //Unitario
				nTotalA+= PmsTrunca(cTrunca,aTarefas[nTarefa,3,nItem,9],nDecCst)
//			Else
//				nTotalA+= PmsTrunca(cTrunca,aTarefas[nTarefa,3,nItem,9]/AFA->AFA_PRODUC,nDecCst)	
//			EndIf
		Next nItem

		nLin+= 5
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0012,oPrint,1,2,/*RgbColor*/) //"( A ) TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalA,oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
		nLin+=55

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados da mao de obra. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013,oPrint,2,1,RGBConv(230,230,230))  //"MAO DE OBRA"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF8_ENCARG")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Salario c/ Encargos",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=55

		For nItem:= 1 To Len(aTarefas[nTarefa,4])
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_COMPOS")
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90

				PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013,oPrint,2,1,RGBConv(230,230,230))  //"MAO DE OBRA"
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AF8_ENCARG")
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AE2_QUANT")
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Salario c/ Encargos",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			
			PcoPrtCol({20,230,650,760,1000,1250,1800,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,4,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,4,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,4,nItem,3],oPrint,1,2,,,,"AE2_UM") 
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,4,nItem,4],oPrint,1,2,,,.T.,"AF8_ENCARG")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,4,nItem,5],oPrint,1,2,,,.T.,"AE2_QUANT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,4,nItem,6],oPrint,1,2,,,.T.,"AE2_CUSTD")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,4,nItem,7],oPrint,1,2,,,.T.,"AE2_CSTITM")
			nLin+=55

//			If AE1->AE1_TIPO == "1" //Unitario
				nTotalB+= PmsTrunca(cTrunca,aTarefas[nTarefa,4,nItem,7],nDecCst)
//			Else
//				nTotalB+= PmsTrunca(cTrunca,aTarefas[nTarefa,4,nItem,7]/AE1->AE1_PRODUC,nDecCst)	
//			EndIf
		Next nItem
	
		nLin+= 5
		PcoPrtCol({20,1250,1500},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0014,oPrint,1,2,/*RgbColor*/) //"( B ) TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalB,oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
		nLin+=55
  
		If AE1->AE1_TIPO == "1" //Unitario
			nTotalD := nTotalA+nTotalB
		Else
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( C ) PRODUCAO DA EQUIPE",oPrint,1,2,/*RgbColor*/) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,AE1->AE1_PRODUC,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_PRODUC")
			nLin+=55
			nTotalD := nTotalA+nTotalB
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( D ) CUSTO UNITARIO DE EXECUCAO ( A + B )",oPrint,1,2,/*RgbColor*/) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")
			nLin+=55
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o custo horario total (Custo Equipamentos + Mao de Obra).³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20,230,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
			nLin+=55       
			
			PcoPrtCol({20,370,1750,1900,2250},.T.,2)
			Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_COMPOS")
			Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
			nLin+=90
		EndIf

//		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//		//³Imprime os dados da producao e total horario.  ³
//		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		nTotalD := nTotalA + nTotalB
//		nLin+= 5
//		PcoPrtCol({20,2000,2250},.T.,1)
//		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"( D ) CUSTO HORARIO TOTAL ( A + B )",oPrint,1,2,/*RgbColor*/)
//		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalD,oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
//		nLin+= 55

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados dos materiais.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		PcoPrtCol({20,230,900,1150,1400,1600,1800,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MATERIAIS",oPrint,2,1,RGBConv(230,230,230)) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Cons. Unit.",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Cons. Total",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=55
//		@nLin,00  PSAY STR0018 //"MATERIAIS                                                             Unidade                      Custo                                 Consumo                           Custo Horario"
		For nItem:= 1 To Len(aTarefas[nTarefa,6])
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_COMPOS")
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90

				PcoPrtCol({20,230,900,1150,1400,1600,1800,2250},.T.,2)
//				PcoPrtCol({20,230,1000,1250,1500,1800,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"MATERIAIS",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Cons. Unit.",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Cons. Total",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Custo Horario",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
//			PcoPrtCol({20,230,1000,1250,1500,1800,2250},.T.,2)
			PcoPrtCol({20,230,900,1150,1400,1600,1800,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,6,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,6,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,6,nItem,3],oPrint,1,2,,,,"AE2_UM") 
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,6,nItem,4],oPrint,1,2,,,.T.,"AE2_CUSTD")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,6,nItem,5],oPrint,1,2,,,.T.,"AE2_QUANT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,6,nItem,6],oPrint,1,2,,,.T.,"AE2_QUANT")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,6,nItem,7],oPrint,1,2,,,.T.,"AE2_CSTITM")
			nLin+=55
			nTotalE+= aTarefas[nTarefa,6,nItem,7]
		Next nItem
         
		nLin+= 5
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0019,oPrint,1,2,/*RgbColor*/) //"( E ) TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalE,oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
		nLin+= 55
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados dos transportes.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"TRANSPORTE",oPrint,2,1,RGBConv(230,230,230)) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AFB_DMTT")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_DMTP")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_DMT")
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_CONSUM")
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_CUSTO")
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Unitario",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=55
//		@nLin,00  PSAY STR0020 //"TRANSPORTE                                               DMT(T)                   DMT(P)                      DMT             Consumo          Custo                     Custo Unitario"
		For nItem:= 1 To Len(aTarefas[nTarefa,7])
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_UM")				
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90

				PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"TRANSPORTE",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE2_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AFB_DMTT")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_DMTP")
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_DMT")
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_CONSUM")
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,,oPrint,6,1,RGBConv(230,230,230),,.T.,"AFB_CUSTO")
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Unitario",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			PcoPrtCol({20,230,650,760,1000,1250,1500,1750,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,7,nItem,1],oPrint,1,2,,,,"AE2_PRODUT") 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,7,nItem,2],oPrint,1,2,,,,"AE2_DESCRI") 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,7,nItem,3],oPrint,1,2,,,.T.,"AFB_DMTT")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,7,nItem,4],oPrint,1,2,,,.T.,"AFB_DMTP")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aTarefas[nTarefa,7,nItem,5],oPrint,1,2,,,.T.,"AFB_DMT")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aTarefas[nTarefa,7,nItem,6],oPrint,1,2,,,.T.,"AFB_CONSUM")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aTarefas[nTarefa,7,nItem,7],oPrint,1,2,,,.T.,"AFB_CUSTO")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aTarefas[nTarefa,7,nItem,8],oPrint,1,2,,,.T.,"AFB_VALOR")
			nLin+=55
			nTotalF+= aTarefas[nTarefa,7,nItem,8]
		Next nItem
		nLin+= 5
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0021,oPrint,1,2,/*RgbColor*/) 	//"( F ) TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalF,oPrint,1,2,/*RgbColor*/,,.T.,"AFB_VALOR")
		nLin+= 55

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados das despesas.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,230,300,1500,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"DESPESAS",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Item",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Valor",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=55
//		@nLin,00  PSAY STR0022 //"DESPESAS                                                            Item                Descricao                                                                                Valor"
		For nItem:= 1 To Len(aTarefas[nTarefa,8])
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_UM")
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90

				PcoPrtCol({20,230,300,1500,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"DESPESAS",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Item",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Valor",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			PcoPrtCol({20,230,300,1500,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aTarefas[nTarefa,8,nItem,3],oPrint,1,2,,,,"AFB_TIPOD")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aTarefas[nTarefa,8,nItem,1],oPrint,1,2,,,,"AFB_ITEM") 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aTarefas[nTarefa,8,nItem,2],oPrint,1,2,,,,"AFB_DESCRI") 
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aTarefas[nTarefa,8,nItem,5],oPrint,1,2,,,.T.,"AFB_VALOR")
			nLin+=55
			nTotalG+= aTarefas[nTarefa,8,nItem,5]
		Next nItem

		nLin+= 5
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0023,oPrint,1,2,/*RgbColor*/) //"( G ) TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,nTotalG,oPrint,1,2,/*RgbColor*/,,.T.,"AFB_VALOR")
		nLin+= 55

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os totais.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PcoPrtLim(nLin)
		nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AF8->AF8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AF8_DESCRI")
				nLin+=55
				
				PcoPrtCol({20,370,1750,1900,2250},.T.,2)
				Posicione("AE1", 1, xFilial("AE1") + aTarefas[nTarefa, 13], "AE1_UM")
				Posicione("AF9", 1, xFilial("AF9") + AF8->AF8_PROJET+cRevisa+aTarefas[nTarefa,1], "AF9_TAREFA")
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,4,2,/*RgbColor*/,,,"AE1_COMPOS")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,4,2,/*RgbColor*/,,,"AE1_DESCRI")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM    ,oPrint,4,2,/*RgbColor*/,,,"AE1_UM")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AF9->AF9_TAREFA,oPrint,4,2,/*RgbColor*/,,,"AF9_TAREFA")
				nLin+=90
		EndIf
	
		nLin+= 5
		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0024,oPrint,1,2,/*RgbColor*/) //"( H ) CUSTO UNITARIO DIRETO ( D + E + F + G )"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,(nTotalD + nTotalE + nTotalF + nTotalG),oPrint,1,2,/*RgbColor*/,,.T.,"AFB_VALOR")
		nLin+= 55

		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0025 + " ( " + AllTrim(Transform(aTarefas[nTarefa,9],PesqPict("AF9","AF9_BDI"))) + " %)",oPrint,1,2,/*RgbColor*/) //"BDI"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,aTarefas[nTarefa,10],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
		nLin+= 55

		PcoPrtCol({20,2000,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0026,oPrint,1,2,/*RgbColor*/) //"PRECO TOTAL"
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,aTarefas[nTarefa,12],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
		nLin+= 55

		nTotalA:= 0
		nTotalB:= 0
		nTotalC:= 0
		nTotalD:= 0
		nTotalE:= 0
		nTotalF:= 0
		nTotalG:= 0
		
		IncRegua()
	Next nTarefa
	
	aTarefa:= {}
	
        dbSelectArea("AF8")
	dbSkip()
End

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR010Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os dados das tarefas								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0010Ini(aArray)		                       			  ³±±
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

Static Function CCR010Ini(aTarefas,cProjeto,cRevisa,lUsaAJT)
Local aArea    := GetArea()
Local nTarefa  := 0
Local nQuantAFA:= 0
Local nValorAFB:= 0
Local nDecCst  := TamSX3("AF9_CUSTO")[2]
Local cTrunca	:="1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os custos da tarefa.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + cProjeto + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA

			If	AF9->AF9_TAREFA >= mv_par04 .And. AF9->AF9_TAREFA <= mv_par05 .And. ;
				AF9->AF9_GRPCOM >= mv_par06 .And. AF9->AF9_GRPCOM <= mv_par07 .And. ;
				AF9->AF9_COMPOS >= mv_par08 .And. AF9->AF9_COMPOS <= mv_par09 

				DbSelectArea( "AEL" )
				AEL->( DbSetOrder( 1 ) )
				If AEL->( DbSeek( xFilial( "AEL" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA ) )
					While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA )
	
						DbSelectArea( "AJY" )
						AJY->( DbSetOrder( 1 ) )
						If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
					    	aAdd(aTarefas,{ AF9->AF9_TAREFA, AF9->AF9_DESCRI,{},{},{},{},{},{}, AF9->AF9_BDI, AF9->AF9_VALBDI, { AF9->AF9_TIPO, AF9->AF9_PRODUC }, AF9->AF9_TOTAL, AF9->AF9_COMPUN, ""})
					    	nTarefa:= Len(aTarefas)
	
							DbSelectArea( "SB1" )
							SB1->( DbSetOrder( 1 ) )
							If SB1->( DbSeek( xFilial( "SB1" ) + AJY->AJY_PRODUT ) )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica a quantidade da tarefa.³                        
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								// Obtem a quantidade
								If ExistTemplate( "CCTAF3QUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
									nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
								Else
									nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
								EndIf
	
								Do Case
									Case AllTrim(SB1->B1_GRORGAO) == "A" //Equipamentos
										aAdd(aTarefas[nTarefa,3],{AJY->AJY_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM, nQuantAFA,AEL->AEL_HRPROD,AEL->AEL_HRIMPR,AJY->AJY_CUSTD,AJY->AJY_CUSTIM,PmsTrunca(cTrunca,AJY->AJY_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
										
									Case AllTrim(SB1->B1_GRORGAO) == "B" //Mao de Obra
										aAdd(aTarefas[nTarefa,4],{AJY->AJY_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM, AF8->AF8_ENCARG,nQuantAFA,AJY->AJY_CUSTD,PmsTrunca(cTrunca,AJY->AJY_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
			
									Case Empty(SB1->B1_GRORGAO) .Or. AllTrim(SB1->B1_GRORGAO) == "E" //Materiais
										aAdd(aTarefas[nTarefa,6],{AJY->AJY_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM,AJY->AJY_CUSTD,AJU->AJU_QUANT,nQuantAFA,PmsTrunca(cTrunca,AJY->AJY_CUSTD * nQuantAFA,nDecCst)})
								EndCase
							EndIf


                        EndIf
                        
                        AEL->( DbSkip() )
      				End
      			EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as despesas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea( "AJV" )
				AJV->( DbSetOrder( 2 ) )
				If AJV->( DbSeek( xFilial( "AJV" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_COMPUN ) )
					While AJV->( !Eof() ) .And. ( xFilial( "AJV" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) == AJV->( AJV_FILIAL + AJV_PROJET + AJV_REVISA + AJV_COMPUN ) )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistTemplate("CCTAFBVLR") .And. (GetMV("MV_PMSCCT") == "2")
							nValorAFB := ExecTemplate("CCTAFBVLR",.F.,.F.,{AF9->AF9_QUANT,AJV->AJV_VALOR,.F.})
						Else
							nValorAFB := IIf( GetMV("MV_PMSCUST") == "1", AJV->AJV_VALOR, AF9->AF9_QUANT * AJV->AJV_VALOR )
						EndIf
	
						If !Empty(AJV->AJV_DMTT) .OR. !Empty(AJV->AJV_DMTP)
							aAdd(aTarefas[nTarefa,7],{AJV->AJV_ITEM,Left(AJV->AJV_DESCRI,30),AJV->AJV_DMTT,AJV->AJV_DMTP,AJV->AJV_DMTT+AJV->AJV_DMTP,(AJV->AJV_CONSUM * AF9->AF9_QUANT),AJV->AJV_CUSTO,nValorAFB})
						Else
							aAdd(aTarefas[nTarefa,8],{AJV->AJV_ITEM,Left(AJV->AJV_DESCRI,40),AJV->AJV_TIPOD,Posicione("SX5",1,xFilial("SX5")+"FD"+AJV->AJV_TIPOD,"X5DESCRI()"),nValorAFB})
						EndIf
				
						AJV->( DbSkip() )
						IncProc()
					End
				EndIf
			EndIf

			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	dbSelectArea("AF9")
	dbSetOrder(1)
	If MsSeek(xFilial("AF9") + cProjeto + cRevisa)
		While !Eof() .And. (xFilial("AF9") + cProjeto + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA)
		   If AF9->AF9_TAREFA >= mv_par04 .And. AF9->AF9_TAREFA <= mv_par05 .And. ;
		   	AF9->AF9_GRPCOM >= mv_par06 .And. AF9->AF9_GRPCOM <= mv_par07 .And. ;
		   	AF9->AF9_COMPOS >= mv_par08 .And. AF9->AF9_COMPOS <= mv_par09 
		   	
		    	aAdd(aTarefas,{AF9->AF9_TAREFA,AF9->AF9_DESCRI,{},{},{},{},{},{},AF9->AF9_BDI,AF9->AF9_VALBDI,{AF9->AF9_TIPO,AF9->AF9_PRODUC},AF9->AF9_TOTAL, AF9->AF9_COMPOS, ""})
		    	nTarefa:= Len(aTarefas)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica todos os produtos da tarefa classificados pelo GRUPO DNER.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AFA")
				dbSetOrder(1)
				If MsSeek(xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA)
				
					DbSelectArea("AF8")
					If AF8->(FieldPos("AF8_TRUNCA")) > 0
						DbSetOrder(1)
						If (MSseek(XFILIAL("AF8")+AFA->AFA_PROJET))
							cTrunca:=AF8->AF8_TRUNCA
						EndIf
					Else
						cTrunca:="1"
					EndIf
	
					dbSelectArea("AFA")
					While !Eof() .And. (xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA)
		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a quantidade dos produtos.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SB1->(dbSetOrder(1))
						SB1->(MsSeek(xFilial("SB1")+AFA->AFA_PRODUT))
						nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT, , , ,.F.)
	 					//nQuantAFA := AFA->AFA_QUANT
		
						If (AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS)) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0	
							Do Case
								Case AllTrim(SB1->B1_GRORGAO) == "A" //Equipamentos
									aAdd(aTarefas[nTarefa,3],{AFA->AFA_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM, nQuantAFA,AFA->AFA_HRPROD,AFA->AFA_HRIMPR,AFA->AFA_CUSPRD,AFA->AFA_CUSIMP,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
									
								Case AllTrim(SB1->B1_GRORGAO) == "B" //Mao de Obra
									aAdd(aTarefas[nTarefa,4],{AFA->AFA_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM, AF8->AF8_ENCARG,nQuantAFA,AFA->AFA_CUSTD,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
		
								Case Empty(SB1->B1_GRORGAO) .Or. AllTrim(SB1->B1_GRORGAO) == "E" //Materiais
									aAdd(aTarefas[nTarefa,6],{AFA->AFA_PRODUT, PadR(SB1->B1_DESC, 30), SB1->B1_UM,AFA->AFA_CUSTD,AFA->AFA_QUANT,nQuantAFA,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA,nDecCst)})
		
							EndCase
						Else
							dbSelectArea("AE8")
							dbSetOrder(1)
							If MsSeek(xFilial("AE8")+AFA->AFA_RECURS)
								Do Case
									Case AllTrim(AE8->AE8_GRORGA) == "A" //Equipamentos
										aAdd(aTarefas[nTarefa,3],{AFA->AFA_RECURS, PadR(AE8->AE8_DESCRI, 30), "HR",nQuantAFA,AFA->AFA_HRPROD,AFA->AFA_HRIMPR,AFA->AFA_CUSPRD,AFA->AFA_CUSIMP,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
										
									Case AllTrim(AE8->AE8_GRORGA) == "B" //Mao de Obra
										aAdd(aTarefas[nTarefa,4],{AFA->AFA_RECURS, PadR(AE8->AE8_DESCRI, 30), "HR",AF8->AF8_ENCARG,nQuantAFA,AFA->AFA_CUSTD,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA/iIf(AF9->AF9_TIPO == "2",AF9->AF9_PRODUC,1),nDecCst)})
			
									Case Empty(AE8->AE8_GRORGA) .Or. AllTrim(SB1->B1_GRORGAO) == "E" //Materiais
										aAdd(aTarefas[nTarefa,6],{AFA->AFA_RECURS, PadR(AE8->AE8_DESCRI, 30), "HR",AFA->AFA_CUSTD,AFA->AFA_QUANT,nQuantAFA,PmsTrunca(cTrunca,AFA->AFA_CUSTD * nQuantAFA,nDecCst)})
			
								EndCase
							EndIf
						EndIf
						
						dbSelectArea("AFA")
						dbSkip()
					End
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica todas as despesas da tarefa.							  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AFB")
				dbSetOrder(1)
				If MsSeek(xFilial("AFB") + cProjeto + cRevisa + AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFB") + cProjeto + cRevisa + AF9->AF9_TAREFA == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValorAFB:= PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR)
						//nValorAFB := AFB->AFB_VALOR
		
						If !Empty(AFB->AFB_DMT)
							aAdd(aTarefas[nTarefa,7],{AFB->AFB_ITEM,Left(AFB->AFB_DESCRI,30),AFB->AFB_DMTT,AFB->AFB_DMTP,AFB->AFB_DMT,(AFB->AFB_CONSUM * AF9->AF9_QUANT),AFB->AFB_CUSTO,nValorAFB})
						Else
							aAdd(aTarefas[nTarefa,8],{AFB->AFB_ITEM,Left(AFB->AFB_DESCRI,40),AFB->AFB_TIPOD,Posicione("SX5",1,xFilial("SX5")+"FD"+AFB->AFB_TIPOD,"X5DESCRI()"),nValorAFB})
						EndIf
						
						dbSelectArea("AFB")
						dbSkip()
					End
				EndIf
	      EndIf
	      dbSelectArea("AF9")
	      dbSkip()
	      
		End
	EndIf
EndIf

RestArea(aArea)
Return
