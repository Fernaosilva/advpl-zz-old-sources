#INCLUDE "CCTR007.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR007   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Custos Horario de Utilizacao de Equipamentos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 09/06/05 ³Daniel Sobreira³ Convertido relatório para modelo Grafico   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR007()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lUsaAJT	:= .F.
Local lEnd
Private nLin	:= 80

T_CCTSx1Revisa("CCR007","03")

oPrint := PcoPrtIni(STR0003,,2,,@lOk,"CCR007")  //"Relacao dos Custos Horario de Utilizacao de Equipamentos do Projeto"
If lOk
	RptStatus( {|lEnd| CCR007Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR007Imp(lEnd,oPrint)
Local aItens:= {}
Local nItem        := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")       
dbSetOrder(1)
SetRegua(AF8->(RecCount()))
MsSeek(xFilial("AF8")+Mv_Par01,.T.)

PcoPrtCab(oPrint)
nLin+=150
//STR0006 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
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

//STR0007 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|           Juros  Combustivel|"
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

While !Eof() .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Versao do Projeto.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

	nLin+=50
	PcoPrtCol({20,1300,1850,2500},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0010 + AF8->AF8_PROJET + "/" + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/)  //"Projeto/Versao : "
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0011 + AF8->AF8_CLIENT + "/" + AF8->AF8_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF8->AF8_CLIENT+AF8->AF8_LOJA,"A1_NOME"),oPrint,2,1,/*RGBConv(190,190,100)*/) //"Cliente : "
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,STR0012 + DTOC(AF8->AF8_START) + STR0013 + DTOC(AF8->AF8_FINISH),oPrint,2,1,/*RGBConv(190,190,100)*/) //"Inicio         : "###" Fim: "
	nLin+=32

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0008)  //"*** CANCELADO PELO OPERADOR ***"
		Exit
	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes unicas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR007Ini(@aItens,AF8->AF8_PROJET,cRevisa, lUsaAJT )},STR0009) //"Verificando valores..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados do orcamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Len(aItens) > 0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os equipamentos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nItem:= 1 To Len(aItens)
			If PcoPrtLim(nLin)	
				nLin:=80
				PcoPrtCab(oPrint)
				nLin+=150
				//STR0006 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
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

				//STR0007 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|           Juros  Combustivel|"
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
			EndIf
	
			PcoPrtCol({20,150,850,1000,1150,1300,1500,1680,1850,1980,2130,2300,2500},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aItens[nItem,1],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aItens[nItem,2],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aItens[nItem,3],oPrint,1,2,,,,"AFA_POTENC")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aItens[nItem,4],oPrint,1,2,,,.T.,"AFA_VIDAUT")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aItens[nItem,5],oPrint,1,2,,,.T.,"AFA_HORANO")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aItens[nItem,6],oPrint,1,2,,,.T.,"AFA_AQUISI")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aItens[nItem,7],oPrint,1,2,,,.T.,"AFA_DEPREC")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aItens[nItem,8],oPrint,1,2,,,.T.,"AFA_MANUT")
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,aItens[nItem,9],oPrint,1,2,,,.T.,"AFA_MATERI")
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,aItens[nItem,10],oPrint,1,2,,,.T.,"AFA_MDO")
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,aItens[nItem,11],oPrint,1,2,,,.T.,"AFA_CUSIMP")
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,aItens[nItem,12],oPrint,1,2,,,.T.,"AFA_CUSPRD")
			nLin+=32
		Next nItem	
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
±±³Programa  ³CCR007Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo horario dos equipamentos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0007Ini(aArray)		                       			  ³±±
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
Static Function CCR007Ini(aItens,cProjeto,cRevisa, lUsaAJT )
Local aArea   := GetArea()
Local nPos    := 0

If lUsaAJT
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + cProjeto + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
			DbSelecTArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
			While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
				DbSelectArea( "AJY" )
				AJY->( DbSetOrder( 1 ) )
				If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
					If AJY->AJY_PRODUT >= Mv_Par04 .And. AJY->AJY_PRODUT <= Mv_Par05
						DbSelectArea( "SB1" )
						SB1->( DbSetOrder( 1 ) )
						If SB1->( DbSeek( xFilial( "SB1" ) + AJY->AJY_PRODUT ) )
							nPos:= aScan(aItens,{|x| x[1] == AJY->AJY_PRODUT})
							If nPos == 0
								aAdd( aItens,{	AJY->AJY_PRODUT,SB1->B1_DESC,AJY->AJY_POTENC,AJY->AJY_VIDAUT,AJY->AJY_HORANO,;
												AJY->AJY_AQUISI,AJY->AJY_DEPREC,AJY->AJY_MANUT,AJY->AJY_MATERI,AJY->AJY_MDO,;
												AJY->AJY_CUSTIM,AJY->AJY_CUSTD,AJY->AJY_JUROS,AJY->AJY_COMBUS})
							EndIf
						EndIf
			        EndIf
				EndIf

				AEL->( DbSkip() )
			End

			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	ProcRegua(AFA->(RecCount()))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica os custos diretos e indiretos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AFA")
	dbSetOrder(1)
	
	If MsSeek(xFilial("AFA")+cProjeto+cRevisa)
		While !Eof() .And. (xFilial("AFA")+cProjeto+cRevisa == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA)
			If (AFA->AFA_PRODUT >= Mv_Par04) .And. (AFA->AFA_PRODUT <= Mv_Par05)
	
				SB1->(dbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+AFA->AFA_PRODUT))
		
				If (AllTrim(AFA->AFA_GRORGA) == "A")
					nPos:= aScan(aItens,{|x| x[1] == AFA->AFA_PRODUT})
					If (nPos == 0)
						aAdd(aItens,{	AFA->AFA_PRODUT,SB1->B1_DESC,AFA->AFA_POTENC,AFA->AFA_VIDAUT,AFA->AFA_HORANO,;
										AFA->AFA_AQUISI,AFA->AFA_DEPREC,AFA->AFA_MANUT,AFA->AFA_MATERI,AFA->AFA_MDO,;
										AFA->AFA_CUSIMP,AFA->AFA_CUSPRD,AFA->AFA_JUROS,AFA->AFA_COMBUS})
					EndIf
				EndIf	
			EndIf
			dbSelectArea("AFA")
			dbSkip()
		End
	EndIf
EndIf

RestArea(aArea)

Return