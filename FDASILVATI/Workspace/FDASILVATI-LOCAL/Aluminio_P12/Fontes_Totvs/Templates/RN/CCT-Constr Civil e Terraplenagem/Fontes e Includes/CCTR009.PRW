#INCLUDE "CCTR009.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR009   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha Producao das Equipes Mecanicas							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 17/05/05 ³Daniel Sobreira³ Passado relatório para mod. Grafico        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR009()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni(STR0013,.T.,2,,@lOk,"CCR009")  //"Relacao da Producao das Equipes Mecanicas"
If lOk
	RptStatus( {|lEnd| CCR009Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR009Imp(lEnd,oPrint)                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LA8->(RecCount()))

dbSelectArea("LA8")
dbSetOrder(1)
MsSeek(xFilial("LA8")+Mv_Par01,.T.)

//STR0014 //"Codigo       Descricao                     Afastamento  Capacidade     Consumo        Distancia   Espacamento    Espessura      Ft Carga     Ft Convencao   Ft Eficiencia Lg Operacao Lg Superposicao"
PcoPrtCab(oPrint)
nLin+=150
PcoPrtCol({10,150,220,370,580,770,970,1170,1370,1550,1710,1850,2000,2250},.T.,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Afastamento",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Capacidade",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Distancia",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Espacamento",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Espessura",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Ft Carga",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Ft Convencao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Ft Eficacia",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Lg Operacao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Lg Superposicao",oPrint,2,1,RGBConv(230,230,230))
nLin+=32

//STR0015 //"Lg Util         Passadas       Profundidade   Tempo(Carg/Desc) Tempo(Percurso) Tempo(Retorno)  Tempo(Ciclo)   Veloc. Media   Veloc. Retorno Prod.Horaria   Unidades        Produtiva     Improdutiva"
PcoPrtCol({20,150,500,850,1180,1330,1540,1732,1927,2130,2326,2509,2810,3200},,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Larguta Util",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Passadas",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Profundidade",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Carga/Descarga",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Percurso",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Retorno",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Ciclo",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Veloc.Media",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Veloc.Retorno",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Prod.Horaria",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Unidades",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtiva",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Improdutiva",oPrint,2,1,RGBConv(230,230,230))
nLin+=50

If (xFilial("LA8") == LA8->LA8_FILIAL) .And. (LA8->LA8_CODIGO >= Mv_Par01)
	While !Eof() .And. (xFilial("LA8") == LA8->LA8_FILIAL) .And. (LA8->LA8_CODIGO >= Mv_Par01) .And. (LA8->LA8_CODIGO <= Mv_Par02)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PcoPrtLim(nLin) .or. PcoPrtLim(nLin+80)
			nLin:=80
			PcoPrtCab(oPrint)
			nLin+=150
//			STR0014 //"Codigo       Descricao                     Afastamento  Capacidade     Consumo        Distancia   Espacamento    Espessura      Ft Carga     Ft Convencao   Ft Eficiencia Lg Operacao Lg Superposicao"
			PcoPrtCol({10,150,220,370,580,770,970,1170,1370,1550,1710,1850,2000,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Afastamento",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Capacidade",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Distancia",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Espacamento",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Espessura",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Ft Carga",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Ft Convencao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Ft Eficacia",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Lg Operacao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Lg Superposicao",oPrint,2,1,RGBConv(230,230,230))
			nLin+=32

//			STR0015 //"Lg Util         Passadas       Profundidade   Tempo(Carg/Desc) Tempo(Percurso) Tempo(Retorno)  Tempo(Ciclo)   Veloc. Media   Veloc. Retorno Prod.Horaria   Unidades        Produtiva     Improdutiva"
			PcoPrtCol({20,150,500,850,1180,1330,1540,1732,1927,2130,2326,2509,2810,3200},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Larguta Util",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Passadas",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Profundidade",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Carga/Descarga",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Percurso",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Retorno",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Ciclo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Veloc.Media",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Veloc.Retorno",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Prod.Horaria",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Unidades",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtiva",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Improdutiva",oPrint,2,1,RGBConv(230,230,230))
			nLin+=50
   	EndIf

		dbSelectArea("LA9")
		dbSetOrder(1)
		If MsSeek(xFilial("LA9") + LA8->LA8_CODIGO)
			While !Eof() .And. (xFilial("LA9") == LA9->LA9_FILIAL) .And. (LA9->LA9_CODIGO == LA8->LA8_CODIGO)
				If PcoPrtLim(nLin)
//					STR0014 //"Codigo       Descricao                     Afastamento  Capacidade     Consumo        Distancia   Espacamento    Espessura      Ft Carga     Ft Convencao   Ft Eficiencia Lg Operacao Lg Superposicao"
					nLin:=80
					PcoPrtCab(oPrint)
					nLin+=150
					PcoPrtCol({10,150,220,370,580,770,970,1170,1370,1550,1710,1850,2000,2250},.T.,2)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Afastamento",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Capacidade",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Distancia",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Espacamento",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Espessura",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Ft Carga",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Ft Convencao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Ft Eficacia",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Lg Operacao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Lg Superposicao",oPrint,2,1,RGBConv(230,230,230))
					nLin+=32

//					STR0015 //"Lg Util         Passadas       Profundidade   Tempo(Carg/Desc) Tempo(Percurso) Tempo(Retorno)  Tempo(Ciclo)   Veloc. Media   Veloc. Retorno Prod.Horaria   Unidades        Produtiva     Improdutiva"
					PcoPrtCol({20,150,500,850,1180,1330,1540,1732,1927,2130,2326,2509,2810,3200},,2)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Larguta Util",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Passadas",oPrint,4,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Profundidade",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Carga/Descarga",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Percurso",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Retorno",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Ciclo",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Veloc.Media",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Veloc.Retorno",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Prod.Horaria",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Unidades",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtiva",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Improdutiva",oPrint,2,1,RGBConv(230,230,230))
					nLin+=50
				EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lEnd
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,L8->L8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
			   	Exit
				EndIf

				PcoPrtCol({10,1550,1850,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,LA8->LA8_CODIGO+LA8->LA8_DESCRI,oPrint,4,2,/*RgbColor*/,,,"LA8_DESCRI")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,LA8->LA8_UM,oPrint,4,2,/*RgbColor*/,,,"LA8_UM")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,LA8->LA8_PRODUC,oPrint,4,2,/*RgbColor*/,,,"LA8_PRODUC")
				nLin+=50

				PcoPrtCol({10,150,220,370,580,770,970,1170,1370,1550,1710,1850,2000,2150,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,LA9->LA9_PRODUT,oPrint,1,2,,,,"LA9_PRODUT")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,Left(Posicione("SB1",1,xFilial("SB1")+LA9->LA9_PRODUT,"B1_DESC"),30),oPrint,1,2,,,,)
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,LA9->LA9_A,oPrint,1,2,,,,"LA9_A")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,LA9->LA9_B,oPrint,1,2,,,.T.,"LA9_B")
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,LA9->LA9_C,oPrint,1,2,,,.T.,"LA9_C")
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,LA9->LA9_D,oPrint,1,2,,,.T.,"LA9_D")
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,LA9->LA9_E,oPrint,1,2,,,.T.,"LA9_E")
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,LA9->LA9_F,oPrint,1,2,,,.T.,"LA9_F")
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,LA9->LA9_G,oPrint,1,2,,,.T.,"LA9_G")
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,LA9->LA9_H,oPrint,1,2,,,.T.,"LA9_H")
				PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,LA9->LA9_I,oPrint,1,2,,,.T.,"LA9_I")
				PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,LA9->LA9_J,oPrint,1,2,,,.T.,"LA9_J")
				PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),60,LA9->LA9_K,oPrint,1,2,,,.T.,"LA9_K")
				nLin+=55

				PcoPrtCol({20,150,500,850,1180,1330,1540,1732,1927,2130,2326,2509,2810,3101,3200},,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,LA9->LA9_L,oPrint,1,2,,,.T.,"LA9_L")
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,LA9->LA9_M,oPrint,1,2,,,.T.,"LA9_M")
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,LA9->LA9_N,oPrint,1,2,,,.T.,"LA9_N")
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,LA9->LA9_P,oPrint,1,2,,,.T.,"LA9_P")
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,LA9->LA9_Q,oPrint,1,2,,,.T.,"LA9_Q")
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,LA9->LA9_R,oPrint,1,2,,,.T.,"LA9_R")
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,LA9->LA9_S,oPrint,1,2,,,.T.,"LA9_S")
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,LA9->LA9_T,oPrint,1,2,,,.T.,"LA9_T")
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,LA9->LA9_U,oPrint,1,2,,,.T.,"LA9_U")
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,LA9->LA9_PRODUC,oPrint,1,2,,,.T.,"LA9_PRODUC")
				PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,LA9->LA9_QUANT,oPrint,1,2,,,.T.,"LA9_QUANT")
				PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,LA9->LA9_HRPROD,oPrint,1,2,,,.T.,"LA9_HRPROD")
				PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),60,LA9->LA9_HRIMPR,oPrint,1,2,,,.T.,"LA9_HRIMPR  PICTURE '@E 9,999,999.99'")

   			dbSelectArea("LA9")
	    		dbSkip()
	    		If MV_PAR03 == 1 .and. !EOF()
					nLin	:=80
					PcoPrtCab(oPrint)
					nLin	+=150
//					STR0014 //"Codigo       Descricao                     Afastamento  Capacidade     Consumo        Distancia   Espacamento    Espessura      Ft Carga     Ft Convencao   Ft Eficiencia Lg Operacao Lg Superposicao"
					PcoPrtCol({10,150,220,370,580,770,970,1170,1370,1550,1710,1850,2000,2250},.T.,2)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Afastamento",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Capacidade",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Consumo",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Distancia",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Espacamento",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Espessura",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Ft Carga",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Ft Convencao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Ft Eficacia",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Lg Operacao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Lg Superposicao",oPrint,2,1,RGBConv(230,230,230))
					nLin	+=32

//					STR0015 //"Lg Util         Passadas       Profundidade   Tempo(Carg/Desc) Tempo(Percurso) Tempo(Retorno)  Tempo(Ciclo)   Veloc. Media   Veloc. Retorno Prod.Horaria   Unidades        Produtiva     Improdutiva"
					PcoPrtCol({20,150,500,850,1180,1330,1540,1732,1927,2130,2326,2509,2810,3200},,2)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Larguta Util",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Passadas",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Profundidade",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Carga/Descarga",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Percurso",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Retorno",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Ciclo",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Veloc.Media",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Veloc.Retorno",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Prod.Horaria",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Unidades",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtiva",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(13),nLin,PcoPrtTam(13),30,"Improdutiva",oPrint,2,1,RGBConv(230,230,230))
					nLin	+=50
				Else
					nLin	+=80
				EndIf
			End	
		EndIf

		IncRegua()
		dbSelectArea("LA8")
		dbSkip()
	End
EndIf

Return