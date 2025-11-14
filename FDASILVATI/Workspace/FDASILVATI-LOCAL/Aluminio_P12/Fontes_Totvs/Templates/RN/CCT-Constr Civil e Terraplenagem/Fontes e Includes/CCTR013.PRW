#INCLUDE "CCTR013.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR013   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 05/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Custos Horario de Utilizacao de Equipamentos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 18/05/05 ³Daniel Sobreira³ Passado relatório para mod. Grafico        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR013()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni(STR0003,,2,,@lOk,"CCR013")  //"Relacao dos Custos Horario de Utilizacao de Equipamentos"
If lOk
	RptStatus( {|lEnd| CCR013Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR013Imp(lEnd,oPrint)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
dbSetOrder(1)
SetRegua(SB1->(RecCount())+AE8->(RecCount()))
MsSeek(xFilial("SB1")+Mv_Par01,.T.)

PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1900,2250},.T.,2)
//STR0008 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
PcoPrtCab(oPrint)
nLin+=150
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Vida Util",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Valor de",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Depreciacao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"          O p e r a c a o",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"    C u s t o  H o r a r i o",oPrint,2,1,RGBConv(230,230,230))
nLin+=32

PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1730,1900,2100,2250},.T.,2)
//STR0006 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|         Juros    Combustivel|"
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Potencia"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"(em anos)"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Horas/Ano"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Aquisicao"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"e Juros"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Manutencao"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Material"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Mao de Obra",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Improdutivo",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtivo"	,oPrint,2,1,RGBConv(230,230,230),,.T.)
nLin+=55

If (xFilial("SB1") == SB1->B1_FILIAL) .And. (SB1->B1_COD >= Mv_Par01)
	While !Eof() .And. (xFilial("SB1") == SB1->B1_FILIAL) .And. (SB1->B1_COD >= Mv_Par01 .And. SB1->B1_COD <= Mv_Par02)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
		   Exit
		EndIf

		If (AllTrim(SB1->B1_GRORGAO) == "A")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os dados do orcamento.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				nLin+=150
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				nLin+=90
				
				PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1900,2250},.T.,2)
				//STR0008 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Vida Util",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"   Valor de",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Depreciacao",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"          O p e r a c a o",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"      C u s t o  H o r a r i o",oPrint,2,1,RGBConv(230,230,230))
				nLin+=32

				PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1730,1900,2100,2250},.T.,2)
				//STR0006 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|         Juros    Combustivel|"
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Potencia"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"(em anos)"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Horas/Ano"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"   Aquisicao"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"e Juros"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Manutencao"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Material"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Mao de Obra",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Improdutivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtivo"	,oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1730,1900,2100,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,SB1->B1_COD,oPrint,1,2,,,,"B1_COD")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,Left(SB1->B1_DESC,30),oPrint,1,2,,,,"Left(SB1->B1_DESC,30)")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,SB1->B1_POTENC,oPrint,1,2,,,,"B1_POTENC")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,SB1->B1_VIDAUT,oPrint,1,2,,,,"B1_VIDAUT")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,SB1->B1_HORANO,oPrint,1,2,,,.T.,"B1_HORANO")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,SB1->B1_AQUISI,oPrint,1,2,,,.T.,"B1_AQUISI")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,SB1->B1_DEPREC,oPrint,1,2,,,.T.,"B1_DEPREC")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,SB1->B1_MANUT,oPrint,1,2,,,.T.,"B1_MANUT")
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,SB1->B1_MATERI,oPrint,1,2,,,.T.,"B1_MATERI")
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,SB1->B1_MDO,oPrint,1,2,,,.T.,"B1_MDO")
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,SB1->B1_CUSTIMP,oPrint,1,2,,,.T.,"B1_CUSTIMP")
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,SB1->B1_CUSTD,oPrint,1,2,,,.T.,"B1_CUSTD")
			nLin+=32
		EndIf
		IncRegua()
		dbSelectArea("SB1")
		SB1->(dbSkip())
	End
EndIf	

dbSelectArea("AE8")
dbSetOrder(1)
MsSeek(xFilial("AE8")+Mv_Par03,.T.)
If (xFilial("AE8") == AE8->AE8_FILIAL) .And. (AE8->AE8_RECURS >= Mv_Par03)
	While !Eof() .And. (xFilial("AE8") == AE8->AE8_FILIAL) .And. (AE8->AE8_RECURS >= Mv_Par03 .And. AE8->AE8_RECURS <= Mv_Par04)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
		   Exit
		EndIf

		If (AllTrim(AE8->AE8_GRORGA) == "A")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os dados do orcamento.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If PcoPrtLim(nLin)
				nLin := 200
				PcoPrtCab(oPrint)
				nLin+=150
				PcoPrtCol({20,230,2250},.T.,2)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_PROJET,oPrint,4,2,/*RgbColor*/,,,"AF8_PROJET")
				nLin+=90
				
				PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1900,2250},.T.,2)
				//STR0008 //"                                                          Vida Util                   Valor de      Depreciacao               |           OPERACAO           |         CUSTO HORARIO         |        COEFICIENTES         |"
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Vida Util",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Valor de",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Depreciacao",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30," ",oPrint,2,1,RGBConv(230,230,230),,.T.)
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"          O p e r a c a o",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"      C u s t o  H o r a r i o",oPrint,2,1,RGBConv(230,230,230))
				nLin+=32

				PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1730,1900,2100,2250},.T.,2)
				//STR0006 //"Codigo           Descricao                     Potencia   (em anos)  Horas/Ano        Aquisicao      e Juros        Manutencao|      Material     Mao de Obra|    Improdutivo       Produtivo|         Juros    Combustivel|"
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Potencia"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"(em anos)"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Horas/Ano"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Aquisicao"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"e Juros"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Manutencao"	,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"Material"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),30,"Mao de Obra",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),30,"Improdutivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),30,"Produtivo"	,oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=55
			EndIf
			PcoPrtCol({20,130,550,700,850,1000,1200,1400,1580,1730,1900,2100,2250},.T.,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE8->AE8_RECURS,oPrint,1,2,,,,"AE8->AE8_RECURS")
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,Left(AE8->AE8_DESCRI,30),oPrint,1,2,,,,"AE8->AE8_DESCRI")
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE8->AE8_POTENC,oPrint,1,2,,,,"AE8_POTENC")
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,AE8->AE8_VIDAUT,oPrint,1,2,,,,"AE8_VIDAUT")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,AE8->AE8_HORANO,oPrint,1,2,,,.T.,"AE8_HORANO")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,AE8->AE8_AQUISI,oPrint,1,2,,,.T.,"AE8_AQUISI")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,AE8->AE8_DEPREC,oPrint,1,2,,,.T.,"AE8_DEPREC")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,AE8->AE8_MANUT,oPrint,1,2,,,.T.,"AE8_MANUT")
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,AE8->AE8_MATERI,oPrint,1,2,,,.T.,"AE8_MATERI")
			PcoPrtCell(PcoPrtPos(10),nLin,PcoPrtTam(10),60,AE8->AE8_MDO,oPrint,1,2,,,.T.,"AE8_MDO")
			PcoPrtCell(PcoPrtPos(11),nLin,PcoPrtTam(11),60,AE8->AE8_CUSTIM,oPrint,1,2,,,.T.,"AE8_CUSTIM")
			PcoPrtCell(PcoPrtPos(12),nLin,PcoPrtTam(12),60,AE8->AE8_VALOR,oPrint,1,2,,,.T.,"B1_CUSTD")
			nLin+=32
		EndIf
		IncRegua()
		dbSelectArea("AE8")
		AE8->(dbSkip())
	End
EndIf	

Return