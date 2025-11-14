#INCLUDE "CCTR004.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR004   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 05/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Escala Salarial de Mao de Obra				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador     ³Manutencao efetuada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 08/06/05 ³ Daniel Sobreira ³ Convertido relatorio para mod. Grafico   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR004()
Local aArea		:= GetArea()
Local aOrd		:= {}
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

T_CCTSx1Revisa("CCR004","03")

oPrint := PcoPrtIni(STR0003,.F.,2,,@lOk,"CCR004")  //"Escala Salarial de Mao de Obra"
If lOk
	RptStatus( {|lEnd| CCR004Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)

Return

Static Function CCR004Imp(lEnd,oPrint)
Local cRevisa  	:= ""
Local lPrint	:= .F.
Local nSalario 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")
dbSetOrder(1)

SetRegua(AF8->(RecCount()))

If AF8->( DbSeek( xFilial( "AF8" ) + AllTrim( Mv_Par01 ) ) )
	PcoPrtCol({20,150,1000,1250,1500,1750,2000,2250},.T.,2)
	PcoPrtCab(oPrint)
	nLin+=150
	//STR0006 //"Codigo             Descricao                               Pad.Salarial   Salario Base   Salario Hora   %Encargos  Sal. Encargos"
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230),,)
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Pad.Salarial",oPrint,2,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Salario Base",oPrint,2,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Salario Hora",oPrint,2,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"%Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Sal. Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)

	While AF8->( !Eof() ) .And. (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Versao do Projeto.  			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o projeto usa composicoes unicas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AF8ComAJT( AF8->AF8_PROJET )
			dbSelectArea( "AF9" )
			AF9->( DbSetOrder( 1 ) )
			If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa ) )
				While AF9->( !Eof() ) .AND. AF9->( AF9_FILIAL + AF9_PROJET + AF9_REVISA ) == xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa
					DbSelectArea( "AEL" )
					AEL->( DbSetOrder( 1 ) )
					If AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA )
		
							DbSelectArea( "AJY" )
							AJY->( DbSetOrder( 1 ) )
							If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
								If AJY->AJY_GRORGA <> "B"
									AEL->( DbSkip() )
									Loop
								EndIf

								nCusto		:= ( AEL->AEL_HRIMPR * AJY->AJY_CUSTIM ) + ( AEL->AEL_HRPROD * AJY->AJY_CUSTD )
								nEncargo	:= ( nCusto * GetEncProj( AEL->AEL_PROJET, AEL->AEL_TAREFA ) / 100 )
								nPadSal		:= ( nCusto + nEncargo ) / AF8->AF8_SALBAS
								nSalario	:= nPadSal * AF8->AF8_SALBAS
								If nSalario > 0
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Verifica o cancelamento pelo usuario...                             ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If lEnd
										PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
										Exit
									EndIf
					
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Imprime as informacoes basicas.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If PcoPrtLim(nLin)
										nLin:=80
										PcoPrtCol({20,150,1000,1250,1500,1750,2000,2250},.T.,2)
										PcoPrtCab(oPrint)
										nLin+=150
										//STR0006 //"Codigo             Descricao                               Pad.Salarial   Salario Base   Salario Hora   %Encargos  Sal. Encargos"
										PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230),,)
										PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
										PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Pad.Salarial",oPrint,2,1,RGBConv(230,230,230),,.T.)
										PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Salario Base",oPrint,2,1,RGBConv(230,230,230),,.T.)
										PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Salario Hora",oPrint,2,1,RGBConv(230,230,230),,.T.)
										PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"%Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)
										PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Sal. Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)
										nLin+=50
									EndIf
	
									nLin+=50
									PcoPrtCol({20,2250},.T.,1)
									PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0008 + AF8->AF8_PROJET + "/" + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,1,2,,,,) //"Projeto : "
									nLin+=32
									PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_CLIENT + "/" + AF8->AF8_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF8->AF8_CLIENT+AF8->AF8_LOJA,"A1_NOME"),oPrint,1,2,,,,) //"Cliente :"
									nLin+=32
									PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010 + AF8->AF8_LICITA + " - " + Posicione("AH9",1,xFilial("AH9")+AF8->AF8_LICITA,"AH9_DESCLI"),oPrint,1,2,,,,) //"Edital : "
									nLin+=32
									PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0011+Dtoc(AF8->AF8_START) + STR0012 + Dtoc(AF8->AF8_FINISH),oPrint,1,2,,,,) //"Inicio  : "###"  Fim  : "
									nLin+=100
	
									PcoPrtCol({20,150,1000,1250,1500,1750,2000,2250},.T.,2)
									PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AJY->AJY_PRODUT,oPrint,1,2,,,,)
									PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,PadR(AJY->AJY_DESC, 30),oPrint,1,2)
									PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,Transform(nPadSal,PesqPict("AF8","AF8_SALBAS")),oPrint,1,2,,,.T.)
									PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,Transform(AF8->AF8_SALBAS,PesqPict("AF8","AF8_SALBAS")),oPrint,1,2,,,.T.)
									PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,Transform(nSalario,PesqPict("AF8","AF8_SALBAS")),oPrint,1,2,,,.T.)
									PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,Transform(AF8->AF8_ENCARG,PesqPict("AF8","AF8_ENCARG")),oPrint,1,2,,,.T.)
									PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,Transform(nSalario + (nSalario * AF8->AF8_ENCARG/100),PesqPict("AF8","AF8_ENCARG")),oPrint,1,2,,,.T.)
									nLin+=32
								EndIf
							EndIf
	
			
							AEL->( DbSkip() )
						End
					EndIf

					AF9->( DbSkip() )
					IncProc()
				End
		    EndIf
		Else
			nLin+=50
			PcoPrtCol({20,2250},.T.,1)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0008 + AF8->AF8_PROJET + "/" + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,1,2,,,,) //"Projeto : "
			nLin+=32
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_CLIENT + "/" + AF8->AF8_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF8->AF8_CLIENT+AF8->AF8_LOJA,"A1_NOME"),oPrint,1,2,,,,) //"Cliente :"
			nLin+=32
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010 + AF8->AF8_LICITA + " - " + Posicione("AH9",1,xFilial("AH9")+AF8->AF8_LICITA,"AH9_DESCLI"),oPrint,1,2,,,,) //"Edital : "
			nLin+=32
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0011+Dtoc(AF8->AF8_START) + STR0012 + Dtoc(AF8->AF8_FINISH),oPrint,1,2,,,,) //"Inicio  : "###"  Fim  : "
			nLin+=100

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe o produto no projeto selecionado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("AFA")
			dbSetOrder(2)
			If MsSeek(xFilial("AFA")+AF8->AF8_PROJET+cRevisa)
				While !Eof() .And. (xFilial("AFA")+AF8->AF8_PROJET+cRevisa == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Valida o grupo do produto.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If AllTrim(AFA->AFA_GRORGA) <> "B"
						dbSelectArea("AFA")
						dbSkip()
						Loop        
					Else
					    lPrint:= .T.
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Verifica o cancelamento pelo usuario...                             ³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lEnd
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
						Exit
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Imprime as informacoes basicas.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PcoPrtLim(nLin)
						nLin:=80
						PcoPrtCol({20,150,1000,1250,1500,1750,2000,2250},.T.,2)
						PcoPrtCab(oPrint)
						nLin+=150
						//STR0006 //"Codigo             Descricao                               Pad.Salarial   Salario Base   Salario Hora   %Encargos  Sal. Encargos"
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo",oPrint,2,1,RGBConv(230,230,230),,)
						PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
						PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Pad.Salarial",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Salario Base",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Salario Hora",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"%Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Sal. Encargos",oPrint,2,1,RGBConv(230,230,230),,.T.)
						nLin+=50
					EndIf
	
					nSalario:= (AFA->AFA_PADSAL * AF8->AF8_SALBAS)
	
					PcoPrtCol({20,150,1000,1250,1500,1750,2000,2250},.T.,2)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AFA->AFA_PRODUT,oPrint,1,2,,,,)
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,PadR(Posicione("SB1",1,xFilial("SB1") + AFA->AFA_PRODUT,"B1_DESC"), 30),oPrint,1,2)
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,Transform(AFA->AFA_PADSAL,PesqPict("AFA","AFA_PADSAL")),oPrint,1,2,,,.T.)
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,Transform(AF8->AF8_SALBAS,PesqPict("AF8","AF8_SALBAS")),oPrint,1,2,,,.T.)
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,Transform(nSalario,PesqPict("AF8","AF8_SALBAS")),oPrint,1,2,,,.T.)
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,Transform(AF8->AF8_ENCARG,PesqPict("AF8","AF8_ENCARG")),oPrint,1,2,,,.T.)
					PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,Transform(nSalario + (nSalario * AF8->AF8_ENCARG/100),PesqPict("AF8","AF8_ENCARG")),oPrint,1,2,,,.T.)
					nLin+=32
	
					IncRegua()
					dbSelectArea("AFA")
					dbSkip()
				End
			EndIf
		EndIf

		lPrint:= .F.
		dbSelectArea("AF8")
		dbSkip()
	End
EndIf

Return