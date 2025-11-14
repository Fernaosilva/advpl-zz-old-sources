#INCLUDE "CCTR005.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR005   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 05/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Custos por Classificacao de Produto		   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 30/05/05 ³Daniel Sobreira³ Passado relatório para mod. Grafico        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR005()

Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni(STR0003,.T.,2,,@lOk,"CCR005")  //"Relacao de Produtos do Orcamento Por Grupo Orgao"
If lOk
	RptStatus( {|lEnd| CCR005Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR005Imp(lEnd,oPrint)
Local cGrOrgao  := ""
Local aItens    := {}
Local nItem     := 0
Local nTotal    := 0
Local nCustoPrd := 0
Local nPerAcum  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF1")
dbSetOrder(1)
dbSeek(xFilial("AF1")+Mv_Par01,.T.)

SetRegua(AF1->(RecCount()))

PcoPrtCab(oPrint)
nLin+=150
//STR0006 //"                                                                                |                  Custos                                 |"
PcoPrtCol({20,1927,2509,3200},,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,""			,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,Space((35))+"CUSTOS"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,""			,oPrint,2,1,RGBConv(230,230,230))
nLin+=32

//STR0007 //"Codigo           Descricao                                  UM       Quantidade            Produtivo        Improdutivo              Total       %Proj.      %Acum."
PcoPrtCol({20,150,1540,1732,1927,2130,2326,2509,2810,3200},,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM"				,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Produtivo"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Improdutivo"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Total"			,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Orcamento"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
nLin+=50

While !Eof() .And. ((xFilial("AF1") == AF1->AF1_FILIAL) .And. ((AF1->AF1_ORCAME >= Mv_Par01) .And. (AF1->AF1_ORCAMEN <= Mv_Par02)))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0008)  //"*** CANCELADO PELO OPERADOR ***"
     	Exit
  	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR005Ini(@aItens,@nCustoPrd)},STR0009)  //"Verificando valores..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados do orcamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Len(aItens) > 0)
		If PcoPrtLim(nLin)
			nLin:=80
			PcoPrtCab(oPrint)
			nLin+=150
			//STR0006 //"                                                                                |                  Custos                                 |"
			PcoPrtCol({20,1927,2509,3200},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,""			,oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,Space((35))+"CUSTOS"	,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,""			,oPrint,2,1,RGBConv(230,230,230))
			nLin+=32

			//STR0007 //"Codigo           Descricao                                  UM       Quantidade            Produtivo        Improdutivo              Total       %Proj.      %Acum."
			PcoPrtCol({20,150,1540,1732,1927,2130,2326,2509,2810,3200},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM"				,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade"	,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Produtivo"		,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Improdutivo"	,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Total"			,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Orcamento"	,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
			nLin+=50
		EndIf

		PcoPrtCol({20,1540,3200},,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0010 + AF1_ORCAME + " - " + AF1->AF1_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/) 
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0011 + AF1->AF1_CLIENT + "/" + AF1->AF1_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF1->AF1_CLIENT+AF1->AF1_LOJA,"A1_NOME"),oPrint,2,1,/*RGBConv(190,190,100)*/)
		nLin+=32

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os itens.	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nItem:= 1 To Len(aItens)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lEnd
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0008)  //"*** CANCELADO PELO OPERADOR ***"
		    	Exit
			EndIf
	
			If PcoPrtLim(nLin)
				nLin:=80
				PcoPrtCab(oPrint)
				nLin+=150
				//STR0006 //"                                                                                |                  Custos                                 |"
				PcoPrtCol({20,1927,2509,3200},,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,""			,oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,Space((35))+"CUSTOS"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,""			,oPrint,2,1,RGBConv(230,230,230))
				nLin+=32

				//STR0007 //"Codigo           Descricao                                  UM       Quantidade            Produtivo        Improdutivo              Total       %Proj.      %Acum."
				PcoPrtCol({20,150,1540,1732,1927,2130,2326,2509,2810,3200},,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM"				,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Produtivo"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Improdutivo"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Total"			,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Orcamento"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
				nLin+=50
			EndIf
	
			If (cGrOrgao <> aItens[nItem,1])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso nao seja a primeira vez imprime o total do grupo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cGrOrgao)
					PcoPrtCol({20,2000,2326,2509,3200},,1)
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0012	,oPrint,1,2,,,.T.,)
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal	,oPrint,1,2,,,.T.,"AF3_CUSTD  PICTURE '@E 99,999,999.99'")
					nLin+=50
					nTotal   := 0
        		EndIf
				PcoPrtCol({20,3200},,1)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0013 + Posicione("SX5",1,xFilial("SX5") + "I1" + aItens[nItem,1],"X5DESCRI()"),oPrint,2,1,/*RGBConv(230,230,230)*/)    //"GRUPO : "
				nLin+=32
				cGrOrgao:= aItens[nItem,1]
			EndIf

			nPerAcum += aItens[nItem,8]/nCustoPrd * 100

			PcoPrtCol({20,150,1540,1732,1927,2130,2326,2509,2810,3200},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aItens[nItem,2],oPrint,1,2,,,,"AF3_PRODUT")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aItens[nItem,3],oPrint,1,2,,,,"AF2_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aItens[nItem,4],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aItens[nItem,7],oPrint,1,2,,,.T.,"AF3_QUANT")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aItens[nItem,5],oPrint,1,2,,,.T.,"AF3_CUSPRD")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aItens[nItem,6],oPrint,1,2,,,.T.,"AF3_CUSIMP")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aItens[nItem,8],oPrint,1,2,,,.T.,"AF3_CUSTD")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aItens[nItem,8]/nCustoPrd * 100,oPrint,1,2,,,.T.,"AF3_CUSTD PICTURE '@E 9999.99%'")
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,nPerAcum,oPrint,1,2,,,.T.,"AF3_CUSTD  PICTURE '@E 9999.99%'")
			nLin+=55

			nTotal+= aItens[nItem,8]
		Next nItem	

		PcoPrtCol({20,2000,2326,2509,3200},,1)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0012	,oPrint,1,2,,,.T.,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal	,oPrint,1,2,,,.T.,"AF3_CUSTD  PICTURE '@E 99,999,999.99'")
		nLin+=50
		nTotal   := 0

		PcoPrtCol({20,2000,2326,2509,3200},,1)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0014	,oPrint,1,2,,,.T.,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nCustoPrd,oPrint,1,2,,,.T.,"AF3_CUSTD  PICTURE '@E 99,999,999.99'")
		nLin+=50
	EndIf

	aItens   := {}
	nTotal   := 0
	nPerAcum := 0
	nCustoPrd:= 0 
	cGrOrgao := ""		
	
	IncRegua()
	dbSelectArea("AF1")
	dbSkip()
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR005Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 05/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ1ÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo por grupo de produtos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0005Ini(aArray)		                       			  ³±±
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

Static Function CCR005Ini(aItens,nCustoPrd)
Local aArea    := GetArea()
Local cArquivo := CriaTrab(,.F.)
Local cChave   := "AF3_FILIAL+AF3_ORCAME+AF3_GRORGA+AF3_PRODUT"
Local cFor     := "" //"!Empty(AF3_GRORGA)"
Local nIndex   := 0
Local nQuantAF3:= 0
Local nTotalAF3:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria indice temporario para pesquisa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("AF3",cArquivo,cChave,,cFor)
dbSelectArea("AF3")
nIndex := RetIndex("AF3")

#IFNDEF TOP
	dbSetIndex(cArquivo+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)

SetRegua(AF3->(RecCount()))

If MsSeek(xFilial("AF3")+AF1->AF1_ORCAME)

	If AF1->(FieldPos("AF1_TRUNCA")) > 0
		cTrunca := AF1->AF1_TRUNCA
	Else
		cTrunca := "1"
	EndIf              
		
	While !Eof() .And. (xFilial("AF3")+AF1->AF1_ORCAME == AF3->AF3_FILIAL+AF3->AF3_ORCAME)
	
		If	(AF3->AF3_PRODUT >= Mv_Par03) .And. (AF3->AF3_PRODUT <= Mv_Par04) .And.;
			(AF3->AF3_GRORGA >= Mv_Par05) .And. (AF3->AF3_GRORGA <= Mv_Par06)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a quantidade de produtos da tarefa.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AF2->(dbSetOrder(1))
			AF2->(MsSeek(xFilial("AF2") + AF3->AF3_ORCAME + AF3->AF3_TAREFA))
	        nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT)
	
			nTotalAF3:= nQuantAF3 * AF3->AF3_CUSTD
	                                                               
			If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
				// produto
				aAdd(aItens,{iIf(empty(AF3->AF3_GRORGA),'E',AF3->AF3_GRORGA),AF3->AF3_PRODUT,Left(Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_DESC"),40),Posicione("SB1",1,xFilial("SB1")+AF3->AF3_PRODUT,"B1_UM"),AF3->AF3_CUSPRD+AF3->AF3_VALENC,AF3->AF3_CUSIMP,nQuantAF3,nTotalAF3,AF3->AF3_TAREFA})
	        Else
				// recurso
				aAdd(aItens,{iIf(empty(AF3->AF3_GRORGA),'E',AF3->AF3_GRORGA),AF3_RECURS,SUBSTR(Posicione("AE8",1,xFilial("AE8") + AF3->AF3_RECURS,"AE8_DESCRI"), 1, 40),"HR",AF3->AF3_CUSPRD+AF3->AF3_VALENC,AF3->AF3_CUSIMP,nQuantAF3,nTotalAF3,AF3->AF3_TAREFA})
				
	        Endif
			
		EndIf    
	
		nCustoPrd+= nTotalAF3
		IncRegua()
	    dbSelectArea("AF3")
	    dbSkip()
	End

EndIf

aItens:= aSort(aItens,,,{|x,y| x[1]+Transform(x[8],PesqPict("AF3","AF3_CUSTD")) > y[1]+Transform(y[8],PesqPict("AF3","AF3_CUSTD"))})

RestArea(aArea)
Return