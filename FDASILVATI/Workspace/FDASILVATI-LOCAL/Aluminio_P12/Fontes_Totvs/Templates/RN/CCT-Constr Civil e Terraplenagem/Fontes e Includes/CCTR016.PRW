#INCLUDE "CCTR016.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR016   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao de Custos Diretos / Indiretos					  		  ³±±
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
Template Function CCTR016()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

oPrint := PcoPrtIni(STR0003,.T.,2,,@lOk,"CCR016")  //"Planilha de Custos Diretos / Indiretos"

If lOk
	RptStatus( {|lEnd| CCR016Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR016Imp(lEnd,oPrint)
Local aCustoDi:= {}
Local aCustoIn:= {}
Local nI      := 0
Local nX      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o cabecalho inicial.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//STR0006 //"          Codigo          Descricao                                  UM  Custo Produtivo   Custo Improdutivo"
PcoPrtCab(oPrint)
nLin+=150
PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Um",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
nLin+=50

PcoPrtCol({10,2250},.T.,1)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0008,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS DIRETOS"
nLin+=90

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||CCR016Ini(@aCustoDi,@aCustoIn)},STR0007) //"Verificando valores..."

If (Len(aCustoDi) > 0) .Or. (Len(aCustoIn) > 0)
	For nI:= 1 To Len(aCustoDi)
		If PcoPrtLim(nLin)
			nLin:=80
			PcoPrtCab(oPrint)
			nLin+=150
			PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Um",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
			nLin+=50
	    EndIf

		PcoPrtCol({10,150,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoDi[nI,1],oPrint,1,2,/*RgbColor*/,,,)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoDi[nI,2],oPrint,1,2,/*RgbColor*/,,,)
		nLin+=50

		For nX:= 1 To Len(aCustoDi[nI,3])
			If PcoPrtLim(nLin)
				nLin:=80
				PcoPrtCab(oPrint)
				nLin+=150
				PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Um",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
				nLin+=50
		   EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os valores dos custos diretos por grupo de produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60," ",oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoDi[nI,3,nX,1],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoDi[nI,3,nX,2],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoDi[nI,3,nX,3],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCustoDi[nI,3,nX,4],oPrint,1,2,/*RgbColor*/,,,"B1_CUSTD")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCustoDi[nI,3,nX,5],oPrint,1,2,/*RgbColor*/,,,"B1_CUSTIMP")
			nLin+=50
		Next nX
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os valores dos custos indiretos por grupo de produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoPrtCol({10,2250},.T.,1)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS INDIRETOS"
	nLin+=90

	For nI:= 1 To Len(aCustoIn)
		If PcoPrtLim(nLin)
			nLin:=80
			PcoPrtCab(oPrint)
			nLin+=150
			PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Um",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
			nLin+=50
		EndIf

		PcoPrtCol({10,150,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoIn[nI,1],oPrint,1,2,/*RgbColor*/,,,)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoIn[nI,2],oPrint,1,2,/*RgbColor*/,,,)
		nLin+=50

		For nX:= 1 To Len(aCustoIn[nI,3])
			If PcoPrtLim(nLin)
				nLin:=80
				PcoPrtCab(oPrint)
				nLin+=150
				PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Codigo",oPrint,2,1,RGBConv(230,230,230)) 
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Um",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Produtivo",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Improdutivo",oPrint,2,1,RGBConv(230,230,230))
				nLin+=50
			EndIf

			PcoPrtCol({10,150,300,770,1370,1850,2250},.T.,3)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60," ",oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoIn[nI,3,nX,1],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoIn[nI,3,nX,2],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoIn[nI,3,nX,3],oPrint,1,2,/*RgbColor*/,,,)
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCustoIn[nI,3,nX,4],oPrint,1,2,/*RgbColor*/,,,"B1_CUSTD")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCustoIn[nI,3,nX,5],oPrint,1,2,/*RgbColor*/,,,"B1_CUSTIMP")
			nLin+=50
		Next nX
	Next nI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR016Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao de Custos Diretos / Indiretos						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR016Ini(aArray)		                       			  	  ³±±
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

Static Function CCR016Ini(aCustoDi,aCustoIn)
Local aArea   := GetArea()
Local nPosSX5 := 0

dbSelectArea("SB1")
dbSetOrder(1)

SetRegua(SB1->(RecCount()))
MsSeek(xFilial("SB1")+Mv_Par01,.T.)
If (xFilial("SB1") == SB1->B1_FILIAL) .And. (SB1->B1_COD >= Mv_Par01)
	While !Eof() .And. (xFilial("SB1") == SB1->B1_FILIAL) .And. (SB1->B1_COD >= Mv_Par01 .And. SB1->B1_COD <= Mv_Par02)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os custos diretos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_TPCUSDI) .And. (Mv_Par03 == 1 .Or. Mv_Par03 == 3) //Custo Direto ou Ambos
			dbSelectArea("SX5")
			dbSetOrder(1)
			If MsSeek(xFilial("SX5")+"I4"+SB1->B1_TPCUSDI)
				nPosSX5:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})

				If (nPosSX5 > 0)
					aAdd(aCustoDi[nPosSX5,3],{SB1->B1_COD, PadR(SB1->B1_DESC, 30),SB1->B1_UM,SB1->B1_CUSTD,SB1->B1_CUSTIMP})
				Else                             
					aAdd(aCustoDi,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{SB1->B1_COD, PadR(SB1->B1_DESC, 30), SB1->B1_UM,SB1->B1_CUSTD,SB1->B1_CUSTIMP}}})
				EndIf
					
			EndIf

		ElseIf !Empty(SB1->B1_TPCUSIN) .And. (Mv_Par03 == 2 .Or. Mv_Par03 == 3) //Custo Indireto ou Ambos

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica os custos indiretos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SX5")
			dbSetOrder(1)
			If MsSeek(xFilial("SX5")+"I3"+SB1->B1_TPCUSIN)
				nPosSX5:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})

				If (nPosSX5 > 0)
					aAdd(aCustoIn[nPosSX5,3],{SB1->B1_COD, PadR(SB1->B1_DESC, 30),SB1->B1_UM,SB1->B1_CUSTD,SB1->B1_CUSTIMP})
				Else                             
					aAdd(aCustoIn,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{SB1->B1_COD, PadR(SB1->B1_DESC, 30),SB1->B1_UM,SB1->B1_CUSTD,SB1->B1_CUSTIMP}}})
				EndIf
					
			EndIf
		EndIf
	
        dbSelectArea("SB1")
        dbSkip()
		IncRegua()
	End
EndIf


// recurso
dbSelectArea("AE8")
dbSetOrder(1)

SetRegua(AE8->(RecCount()))
MsSeek(xFilial("AE8")+Mv_Par04,.T.)  // TODO
If (xFilial("AE8") == AE8->AE8_FILIAL) .And. (AE8->AE8_RECURS >= Mv_Par04)
	While !Eof() .And. (xFilial("AE8") == AE8->AE8_FILIAL) .And. (AE8->AE8_RECURS >= Mv_Par04 .And. AE8->AE8_RECURS <= Mv_Par05)

		If !Empty(AE8->AE8_TPCUDI) .And. (Mv_Par03 == 1 .Or. Mv_Par03 == 3) //Custo Direto ou Ambos
		
			// verifica os custos diretos		
			dbSelectArea("SX5")
			dbSetOrder(1)
			If MsSeek(xFilial("SX5")+"I4"+AE8->AE8_TPCUDI)
				nPosSX5:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
		
				If (nPosSX5 > 0)
					aAdd(aCustoDi[nPosSX5,3],{AE8->AE8_RECURS, PadR(AE8->AE8_DESCRI, 30),"", 0 /*CUSTD */,AE8->AE8_CUSTIM})
				Else                             
					aAdd(aCustoDi,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AE8->AE8_RECURS, PadR(AE8->AE8_DESCRI, 30), "",0 /*CUSTD*/,AE8->AE8_CUSTIM}}})
				EndIf
					
			EndIf
		
		ElseIf !Empty(AE8->AE8_TPCUIN) .And. (Mv_Par03 == 2 .Or. Mv_Par03 == 3) //Custo Indireto ou Ambos
		
			// verifica os custos indiretos
			dbSelectArea("SX5")
			dbSetOrder(1)
			If MsSeek(xFilial("SX5")+"I3"+AE8->AE8_TPCUIN)
				nPosSX5:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
		
				If (nPosSX5 > 0)
					aAdd(aCustoIn[nPosSX5,3],{AE8->AE8_RECURS, PadR(AE8->AE8_DESCRI, 30),"",0 /* CUSTD */,AE8->AE8_CUSTIM})
				Else                             
					aAdd(aCustoIn,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AE8->AE8_RECURS, PadR(AE8->AE8_DESCRI, 30),"", 0 /* CUSTD*/,AE8->AE8_CUSTIM}}})
				EndIf
					
			EndIf
		EndIf
	
		dbSelectArea("AE8")
		dbSkip()
		IncRegua()
	End
EndIf

RestArea(aArea)
Return