#INCLUDE "CCTR001.CH"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR001   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 21/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha do Fechamento da Obra							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 03/06/05 ³Daniel Sobreira³ Convertido relatório para mod. Grafico     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR001()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

T_CCTSx1Revisa("CCR001","03")

oPrint := PcoPrtIni(STR0003,.F.,2,,@lOk,"CCR001")  //"Fechamento do Preco da Obra"
If lOk
	RptStatus( {|lEnd| CCR001Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR001Imp(lEnd,oPrint)
Local aCustoDi 	:= {}
Local aCustoIn 	:= {}
Local aDespesa 	:= {}
Local cRevisa  	:= ""
Local nI       	:= 0
Local nTotal   	:= 0
Local nDias    	:= 0
Local nValBDI  	:= 0
Local nTotCusDi	:= 0
Local nTotCusIn	:= 0
Local nTotDes  	:= 0
Local lUsaAJT	:=  .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8")+Mv_Par01,.T.)
SetRegua(AF8->(RecCount()))

PcoPrtCol({20,150,1350,1800,2250},.T.,2)
PcoPrtCab(oPrint)
nLin+=150
//STR0025 //"Tipo Custo/Despesa                                          Custo          %Custo"
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Tipo",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Custo/Despesa",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Custo",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"%Custo",oPrint,2,1,RGBConv(230,230,230),,.T.)
nLin+=50

While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Versao do Projeto.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica o cancelamento pelo usuario...                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes aux   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR001Ini(@aCustoDi,@aCustoIn,@aDespesa,cRevisa, AF8->AF8_PROJET, lUsaAJT )},STR0008) //"Verificando valores..."

	If (Len(aCustoDi) > 0) .Or. (Len(aCustoIn) > 0) .Or.(Len(aDespesa) > 0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime as informacoes basicas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PcoPrtLim(nLin)
			nLin := 200
			PcoPrtCol({20,150,1350,1800,2250},.T.,2)
			PcoPrtCab(oPrint)
			nLin+=150
			//STR0025 //"Tipo Custo/Despesa                                          Custo          %Custo"
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Tipo",oPrint,2,1,RGBConv(230,230,230),,)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Custo/Despesa",oPrint,2,1,RGBConv(230,230,230),,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Custo",oPrint,2,1,RGBConv(230,230,230),,.T.)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"%Custo",oPrint,2,1,RGBConv(230,230,230),,.T.)
			nLin+=50
		EndIf	

		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,/*RGBConv(230,230,230)*/,,.T.)
		PcoPrtCol({20,1150,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(2),30,STR0006,oPrint,1,2,/*RGBConv(230,230,230)*/,,.T.)//"INFORMACOES BASICAS"
		nLin+=50

      nDias:= AF8->AF8_FINISH - AF8->AF8_START
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,1,2,,,,) //"Projeto           : "
		nLin+=32
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010 + AllTrim(Str(nDias)) + IIf(nDias > 1,STR0011,STR0012),oPrint,1,2,,,,) //"Prazo de Execucao : "###" dias"###"dia"
		nLin+=32
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0013 + AF8->AF8_EMPREI + " - " + Posicione("SX5",1,xFilial("SX5")+"I2"+AF8->AF8_EMPREI,"X5DESCRI()"),oPrint,1,2,,,,) //"Regime de Contrato: "
		nLin+=32
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0014 + AF8->AF8_CONDPG + " - " + Posicione("SE4",1,xFilial("SE4")+AF8->AF8_CONDPG,"E4_DESCRI"),oPrint,1,2,,,,) //"Prazo de Pagamento: "
		nLin+=100

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o total do custo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aEval(aCustoDi,{|x| nTotCusDi+= x[3]})
		aEval(aCustoIn,{|x| nTotCusIn+= x[3]})
		aEval(aDespesa,{|x| nTotDes+= x[3]})
		nTotal:= nTotCusDi + nTotCusIn + nTotDes
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os valores dos custos diretos por grupo de produtos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,/*RGBConv(230,230,230)*/,,.T.)
		PcoPrtCol({20,1000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0015,oPrint,1,2,/*RGBConv(230,230,230)*/,,)////"CUSTO DIRETO"
		nLin+=50

		PcoPrtCol({20,150,1350,1800,2250},.T.,2)
		For nI:=1 To Len(aCustoDi)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoDi[nI,1] + " - " + AllTrim(aCustoDi[nI,2]),oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoDi[nI,3],oPrint,1,2,,,.T.,"AFA_CUSTD")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoDi[nI,3]/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
			nLin+=32
		Next nI

		nLin+=20
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0026,oPrint,1,2,,,,) //"TOTAL CUSTO DIRETO"
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotCusDi,oPrint,1,2,,,.T.,"AFA_CUSTD")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,nTotCusDi/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
		nLin+=100

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os valores dos custos por grupo de produtos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,/*RGBConv(230,230,230)*/,,.T.)
		PcoPrtCol({20,1000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0024,oPrint,1,2,/*RGBConv(230,230,230)*/,,)////"CUSTO INDIRETO"
		nLin+=50

		PcoPrtCol({20,150,1350,1800,2250},.T.,2)
		For nI:=1 To Len(aCustoIn)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoIn[nI,1] + " - " + AllTrim(aCustoIn[nI,2]),oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoIn[nI,3],oPrint,1,2,,,.T.,"AFA_CUSTD")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoIn[nI,3]/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
			nLin+=32
		Next nI

		nLin+=20
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0027,oPrint,1,2,,,,) //"TOTAL CUSTO INDIRETO"
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotCusIn,oPrint,1,2,,,.T.,"AFA_CUSTD")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,nTotCusIn/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
		nLin+=100

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os valores das despesas.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,/*RGBConv(230,230,230)*/,,.T.)
		PcoPrtCol({20,1000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0018,oPrint,1,2,/*RGBConv(230,230,230)*/,,)////"DESPESAS"
		nLin+=50

		PcoPrtCol({20,150,1350,1800,2250},.T.,2)
		For nI:=1 To Len(aDespesa)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aDespesa[nI,1] + " - " + AllTrim(aDespesa[nI,2]),oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aDespesa[nI,3],oPrint,1,2,,,.T.,"AFA_CUSTD")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aDespesa[nI,3]/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
			nLin+=32
		Next nI

		nLin+=20
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0028,oPrint,1,2,,,,) //"TOTAL DESPESAS"
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotDes,oPrint,1,2,,,.T.,"AFA_CUSTD")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,nTotDes/nTotal * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99%")
		nLin+=100

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os totais.                    			   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,/*RGBConv(230,230,230)*/,,.T.)
		PcoPrtCol({20,1000,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0019,oPrint,1,2,/*RGBConv(230,230,230)*/,,)//"TOTAIS"
		nLin+=50

		PcoPrtCol({20,150,1350,1800,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0020,oPrint,1,2,,,,) //"Custo Total da Obra: "
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal,oPrint,1,2,,,.T.,"AFA_CUSTD")
		nLin+=32
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o Percentual do BDI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0021,oPrint,1,2,,,,) //"BDI APURADO        : "
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AF8->AF8_BDI,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99 + '%'")
		nLin+=32
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o valor do BDI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (AF8->AF8_BDI > 0)
			nValBDI:= (nTotal * AF8->AF8_BDI / 100)
		Else
			nValBDI:= AF8->AF8_VALBDI
		EndIf
		
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0022,oPrint,1,2,,,,) //"VALOR DO BDI       : "
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nValBDI,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99")
		nLin+=32
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o total da obra.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0023,oPrint,1,2,,,,) ////"VENDA TOTAL DA OBRA: "
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal + nValBDI,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE 999999.99")
		nLin+=32

		nTotal  := 0
		aCusto  := {}
		aDespesa:= {}
	EndIf
	
	IncRegua()
	dbSelectArea("AF8")
	dbSkip()
End
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR001Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 21/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo por grupo de produtos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR001Ini(aArray)			                       			  ³±±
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

Static Function CCR001Ini(aCustoDi,aCustoIn,aDespesa,cRevisa,cProjeto,lUsaAJT)
Local aArea    := GetArea()
Local nPos     := 0
Local nQuantAFA:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os custos da tarefa.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + cProjeto + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
			DbSelectArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			If AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
				While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA )

					// Insumos do Projeto
					DbSelectArea( "AJY" )
					AJY->( DbSetOrder( 1 ) )
					If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
						If AJY->AJY_PRODUT >= Mv_Par04 .And. AJY->AJY_PRODUT <= Mv_Par05 .And. AJY->AJY_GRORGA == "A"
					    	aAdd(aTarefas,{AF9->AF9_TAREFA,AF9->AF9_DESCRI,{},{},{},{},{},{},AF9->AF9_BDI,AF9->AF9_VALBDI,{AF9->AF9_TIPO,AF9->AF9_PRODUC},AF9->AF9_TOTAL, AF9->AF9_COMPOS, ""})
					    	nTarefa := Len( aTarefas )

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

								If !Empty(SB1->B1_TPCUSDI)
									dbSelectArea("SX5")
									dbSetOrder(1)
									If MsSeek(xFilial("SX5")+"I4"+SB1->B1_TPCUSDI)
										nPos:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
										If (nPos > 0)
											aCustoDi[nPos,3]+= (AJY->AJY_CUSTD  * nQuantAFA)
										Else                             
											aAdd(aCustoDi,{SX5->X5_CHAVE,X5DESCRI(),AJY->AJY_CUSTD * nQuantAFA})
										EndIf
									EndIf
								ElseIf !Empty(SB1->B1_TPCUSIN)
									dbSelectArea("SX5")
									dbSetOrder(1)
									If MsSeek(xFilial("SX5")+"I3"+SB1->B1_TPCUSIN)
										nPos:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
										If (nPos > 0)
											aCustoIn[nPos,3]+= (AJY->AJY_CUSTD  * nQuantAFA)
										Else                             
											aAdd(aCustoIn,{SX5->X5_CHAVE,X5DESCRI(),AJY->AJY_CUSTD * nQuantAFA})
										EndIf
									EndIf
								EndIf
							EndIf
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

					DbSelectArea("SX5")
					SX5->( DbSetOrder(1) )
					If SX5->( DbSeek( xFilial( "SX5" ) + "FD" ) )
						While SX5->( !Eof() ) .AND. SX5->X5_FILIAL + SX5->X5_TABELA = xFilial( "SX5" ) + "FD"
							If AllTrim( SX5->X5_CHAVE ) == AllTrim( AJV->AJV_TIPOD )
								nPos:= aScan(aDespesa,{|x| x[1] == AJV->AJV_TIPOD})
								If (nPos > 0)
									aDespesa[nPos,3]+= nValorAFB
								Else                             
									aAdd(aDespesa,{AJV->AJV_TIPOD,X5DESCRI(),nValorAFB})
								EndIf
							EndIf
	
							SX5->( DbSkip() )
						End
                    EndIf

					AJV->( DbSkip() )
					IncProc()
				End
			EndIf

			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	ProcRegua(SX5->(RecCount()) + AFA->(RecCount()) + AFB->(RecCount()))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica os custos diretos e indiretos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AFA")
	dbSetOrder(1)
	
	If MsSeek(xFilial("AFA")+AF8->AF8_PROJET+cRevisa)
		While !Eof() .And. (xFilial("AFA")+AF8->AF8_PROJET+cRevisa == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA)
	
			dbSelectArea("SB1")
			dbSetOrder(1)
			If MsSeek(xFilial("SB1")+AFA->AFA_PRODUT)
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade do produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT)
				
				If !Empty(SB1->B1_TPCUSDI)
					dbSelectArea("SX5")
					dbSetOrder(1)
					If MsSeek(xFilial("SX5")+"I4"+SB1->B1_TPCUSDI)
						nPos:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
						If (nPos > 0)
							aCustoDi[nPos,3]+= (AFA->AFA_CUSTD  * nQuantAFA)
						Else                             
							aAdd(aCustoDi,{SX5->X5_CHAVE,X5DESCRI(),AFA->AFA_CUSTD * nQuantAFA})
						EndIf
					EndIf
				ElseIf !Empty(SB1->B1_TPCUSIN)
					dbSelectArea("SX5")
					dbSetOrder(1)
					If MsSeek(xFilial("SX5")+"I3"+SB1->B1_TPCUSIN)
						nPos:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
						If (nPos > 0)
							aCustoIn[nPos,3]+= (AFA->AFA_CUSTD  * nQuantAFA)
						Else                             
							aAdd(aCustoIn,{SX5->X5_CHAVE,X5DESCRI(),AFA->AFA_CUSTD * nQuantAFA})
						EndIf
					EndIf
				EndIf
			EndIf	
			dbSelectArea("AFA")
			dbSkip()
		End
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica as despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX5")
	dbSetOrder(1)
	If MsSeek(xFilial("SX5")+"FD")
		While !Eof() .And. (xFilial("SX5")+"FD" == SX5->X5_FILIAL+SX5->X5_TABELA)
			dbSelectArea("AFB")
			dbSetOrder(1)
	
			If MsSeek(xFilial("AFB")+AF8->AF8_PROJET+cRevisa)
				While !Eof() .And. (xFilial("AFB")+AF8->AF8_PROJET+cRevisa == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA)
	
					If (SubStr(SX5->X5_CHAVE,1,4) == AFB->AFB_TIPOD)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValorAFB:= PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR)
	
						nPos:= aScan(aDespesa,{|x| x[1] == AFB->AFB_TIPOD})
						If (nPos > 0)
							aDespesa[nPos,3]+= nValorAFB
						Else                             
							aAdd(aDespesa,{AFB->AFB_TIPOD,X5DESCRI(),nValorAFB})
						EndIf
						
					EndIf
	
					dbSelectArea("AFB")
					dbSkip()
					IncProc()
				End
			EndIf
	
			dbSelectArea("SX5")
			dbSkip()
			IncProc()
		End
	EndIf
EndIf

RestArea(aArea)
Return