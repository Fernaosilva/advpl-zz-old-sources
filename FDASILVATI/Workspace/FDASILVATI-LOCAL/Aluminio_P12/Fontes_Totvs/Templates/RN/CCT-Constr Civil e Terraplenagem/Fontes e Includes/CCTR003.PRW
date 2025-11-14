#INCLUDE "CCTR003.CH"
#INCLUDE "rwmake.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁCCTR003   Ё Autor Ё Fabio Rogerio Pereira Ё Data Ё 22/05/02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁPlanilha de Custos Diretos/Indiretos da Tarefa 	   		  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador     ЁManutencao efetuada                       Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё 07/06/05 Ё Daniel Sobreira Ё Convertido relatorio para mod. Grafico   Ё╠╠ 
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Template Function CCTR003()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

AjustaSX1()

T_CCTSx1Revisa("CCR003","03")

oPrint := PcoPrtIni(STR0003,,2,,@lOk,"CCR003")  //"Planilha de Custos"

If lOk
	RptStatus( {|lEnd| CCR003Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR003Imp(lEnd,oPrint)
Local lFirst  := .T.
Local aCustoDi:= {}
Local aCustoIn:= {}
Local nI      := 0
Local nX      := 0
Local nTotal  := 0

//здддддддддддддддддддддддддддд©
//ЁImprime o cabecalho inicial.Ё
//юдддддддддддддддддддддддддддды
//STR0006 //"          Produto         Descricao                                    Quantidade     Unit.Medio     Total"
PcoPrtCab(oPrint)
nLin+=150
PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Produto",oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Unit. Medio",oPrint,2,1,RGBConv(230,230,230),,.T.)
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
nLin+=50

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё SETREGUA -> Indica quantos registros serao processados para a regua Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8")+Mv_Par01,.T.)

SetRegua(AF8->(RecCount()))

If (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01)
	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)
		//зддддддддддддддддддддддддддддддд©
		//ЁVersao do Projeto.  			  Ё
		//юддддддддддддддддддддддддддддддды
		cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

		PcoPrtCol({10,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,1,2,/*RgbColor*/,,,) //"Projeto: "
		nLin+=90

		PcoPrtCol({10,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS DIRETOS"
		nLin+=90

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Verifica o cancelamento pelo usuario...                             Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
	     	Exit
	   EndIf
	
		//зддддддддддддддддддд©
		//ЁCalcula os valores.Ё
		//юддддддддддддддддддды
		aCustoDi:= {}
		aCustoIn:= {}
		Processa({||CCR003Ini(@aCustoDi,@aCustoIn,cRevisa)},STR0008)  //"Verificando valores..."
	
		If (Len(aCustoDi) > 0) .Or. (Len(aCustoIn) > 0)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁImprime os valores dos custos diretos por grupo de produtos.Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nI:= 1 To Len(aCustoDi)
				If PcoPrtLim(nLin)
					nLin:=80
					//STR0006 //"          Produto         Descricao                                    Quantidade     Unit.Medio     Total"
					PcoPrtCab(oPrint)
					nLin+=150
					PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Produto",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade",oPrint,2,1,RGBConv(230,230,230),,.T.)
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Unit. Medio",oPrint,2,1,RGBConv(230,230,230),,.T.)
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
					nLin+=50
    
					PcoPrtCol({10,2250},.T.,1)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI  ,oPrint,1,2,/*RgbColor*/,,,) //"Projeto: "
					nLin+=90
            	
					PcoPrtCol({10,2250},.T.,1)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS DIRETOS"
					nLin+=90
				EndIf

				PcoPrtCol({10,2250},.T.,1)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoDi[nI,1]+ "      " + aCustoDi[nI,2],oPrint,1,2,/*RgbColor*/,,,)
				nLin+=50

				For nX:= 1 To Len(aCustoDi[nI,3])
					If PcoPrtLim(nLin)
						nLin:=80
						//STR0006 //"          Produto         Descricao                                    Quantidade     Unit.Medio     Total"
						PcoPrtCab(oPrint)
						nLin+=150
						PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
						PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Produto",oPrint,2,1,RGBConv(230,230,230)) 
						PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
						PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Unit. Medio",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
						nLin+=50
    
						PcoPrtCol({10,2250},.T.,1)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI  ,oPrint,1,2,/*RgbColor*/,,,) //"Projeto: "
						nLin+=90
            	
						PcoPrtCol({10,2250},.T.,1)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0010,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS DIRETOS"
						nLin+=90
					EndIf

					PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60," ",oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoDi[nI,3,nX,1],oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoDi[nI,3,nX,2],oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoDi[nI,3,nX,3],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_QUANT")
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,(aCustoDi[nI,3,nX,4]/aCustoDi[nI,3,nX,3]),oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCustoDi[nI,3,nX,4],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
					nLin+=50
				Next nX
			Next nI

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁImprime os valores dos custos indiretos por grupo de produtos.Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nLin+=20
			PcoPrtCol({10,2250},.T.,1)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0011,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS INDIRETOS"
			nLin+=90
	
			For nI:= 1 To Len(aCustoIn)
				If PcoPrtLim(nLin)
					nLin:=80
					//STR0006 //"          Produto         Descricao                                    Quantidade     Unit.Medio     Total"
					PcoPrtCab(oPrint)
					nLin+=150
					PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Produto",oPrint,2,1,RGBConv(230,230,230)) 
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade",oPrint,2,1,RGBConv(230,230,230),,.T.)
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Unit. Medio",oPrint,2,1,RGBConv(230,230,230),,.T.)
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
					nLin+=50
   
					PcoPrtCol({10,2250},.T.,1)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI  ,oPrint,1,2,/*RgbColor*/,,,) //"Projeto: "
					nLin+=90

					nLin+=20
					PcoPrtCol({10,2250},.T.,1)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0011,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS INDIRETOS"
					nLin+=90
				EndIf
				
				PcoPrtCol({10,2250},.T.,1)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCustoIn[nI,1]+ "      " + aCustoIn[nI,2],oPrint,1,2,/*RgbColor*/,,,)
				nLin+=50
				
				For nX:= 1 To Len(aCustoIn[nI,3])
					If PcoPrtLim(nLin)
						nLin:=80
						//STR0006 //"          Produto         Descricao                                    Quantidade     Unit.Medio     Total"
						PcoPrtCab(oPrint)
						nLin+=150
						PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"",oPrint,2,1,RGBConv(230,230,230)) 
						PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Produto",oPrint,2,1,RGBConv(230,230,230)) 
						PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"Descricao",oPrint,2,1,RGBConv(230,230,230))
						PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Unit. Medio",oPrint,2,1,RGBConv(230,230,230),,.T.)
						PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
	  					nLin+=50
     
						PcoPrtCol({10,2250},.T.,1)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI  ,oPrint,1,2,/*RgbColor*/,,,) //"Projeto: "
	  					nLin+=90
     
						nLin+=20
						PcoPrtCol({10,2250},.T.,1)
						PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0011,oPrint,4,2,/*RgbColor*/,,,) //"CUSTOS INDIRETOS"
						nLin+=90
					EndIf
					PcoPrtCol({10,150,300,1200,1600,1850,2250},.T.,3)
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60," ",oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aCustoIn[nI,3,nX,1],oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCustoIn[nI,3,nX,2],oPrint,1,2,/*RgbColor*/,,,)
					PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCustoIn[nI,3,nX,3],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_QUANT")
					PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,(aCustoIn[nI,3,nX,4]/aCustoIn[nI,3,nX,3]),oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
					PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCustoIn[nI,3,nX,4],oPrint,1,2,/*RgbColor*/,,.T.,"AFA_CUSTD")
					nLin+=50
				Next nX
			Next nI
		EndIf
		IncRegua()
		dbSelectArea("AF8")
		dbSkip()
	End
EndIf
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁCCR003Ini Ё Autor Ё Fabio Rogerio Pereira Ё Data Ё 21/05/02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRetorna os valores de custo por grupo de produtos			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁCCR003Ini(aArray)		                       			  	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠ 
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function CCR003Ini(aCustoDi,aCustoIn,cRevisa)
Local aArea    := GetArea()
Local nPos     := 0
Local nPosSX5  := 0
Local cGrupo   := ""
Local nQuantAFA:= 0
Local nValorAFB:= 0

ProcRegua(SX5->(RecCount()) + AFA->(RecCount()) + AFB->(RecCount()))

//здддддддддддддддддддддддддддддддддддддддддддд©
//Ёverifica se o projeto usa composicoes aux   Ё
//юдддддддддддддддддддддддддддддддддддддддддддды
If AF8ComAJT( AF8->AF8_PROJET )
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
			DbSelectArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			If AEL->( DbSeek( xFilial( "AEL" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA ) )
				While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AJU_REVISA + AEL_TAREFA )

					DbSelectArea( "AJY" )
					AJY->( DbSetOrder( 1 ) )
					If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
						cGrupo:= AJY->AJY_GRORGA
			
						//здддддддддддддддддддддддддддддддд©
						//ЁVerifica a quantidade da tarefa.Ё                        
						//юдддддддддддддддддддддддддддддддды
						// Obtem a quantidade
						If ExistTemplate( "CCTAFAQUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
							nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
						Else
							nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
						EndIf

						//зддддддддддддддддддддддддддд©
						//ЁVerifica os custos diretos.Ё
						//юддддддддддддддддддддддддддды
						If !Empty( AJY->AJY_TPCUSD ) .And. (Mv_Par06 == 1 .Or. Mv_Par06 == 3)
							dbSelectArea("SX5")
							dbSetOrder(1)
							If MsSeek( xFilial( "SX5" ) + "I4" + AJY->AJY_TPCUSID )
								nPosSX5:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
			
								If (nPosSX5 > 0)
									nPos:= aScan(aCustoDi[nPosSX5][3],{|x| x[1] == AJY->AJY_PRODUT})
									If (nPos > 0)
										aCustoDi[nPosSX5,3,nPos,3]+= nQuantAFA
										aCustoDi[nPosSX5,3,nPos,4]+= (AJY->AJY_CUSTD * nQuantAFA)
									Else
										aAdd(aCustoDi[nPosSX5,3],{AJY->AJY_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AJY->AJY_CUSTD * nQuantAFA})
									EndIf
								Else                             
									aAdd(aCustoDi,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AJY->AJY_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AJY->AJY_CUSTD * nQuantAFA}}})
								EndIf
								
							EndIf
			
						ElseIf !Empty( AJY->AJY_TPCUSI ) .And. (Mv_Par06 == 2 .Or. Mv_Par06 == 3)
							//зддддддддддддддддддддддддддддд©
							//ЁVerifica os custos indiretos.Ё
							//юддддддддддддддддддддддддддддды
							dbSelectArea("SX5")
							dbSetOrder(1)
							If MsSeek( xFilial( "SX5" ) + "I3" + AJY->AJY_TPCUSI )
								nPosSX5:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
			
								If (nPosSX5 > 0)
									nPos:= aScan(aCustoIn[nPosSX5][3],{|x| x[1] == AJY->AJY_TPCUSI })
									If (nPos > 0)
										aCustoIn[nPosSX5,3,nPos,3]+= nQuantAFA
										aCustoIn[nPosSX5,3,nPos,4]+= (AJY->AJY_CUSTD * nQuantAFA)
									Else
										aAdd(aCustoIn[nPosSX5,3],{AJY->AJY_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AJY->AJY_CUSTD * nQuantAFA})
									EndIf
								Else                             
									aAdd(aCustoIn,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AJY->AJY_PRODUT,PadR(AllTrim(SB1->B1_DESC), 30),nQuantAFA,AJY->AJY_CUSTD * nQuantAFA}}})
								EndIf
								
							EndIf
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
	//здддддддддддддддддддддддддддддддддддддд©
	//ЁVerifica os custos diretose indiretos.Ё
	//юдддддддддддддддддддддддддддддддддддддды
	dbSelectArea("AFA")
	dbSetOrder(1)
	If MsSeek(xFilial("AFA") + AF8->AF8_PROJET + cRevisa)
		While !Eof() .And. (xFilial("AFA") + AF8->AF8_PROJET + cRevisa == AFA->AFA_FILIAL + AFA_PROJET + AFA_REVISA) .And.;
			(AFA->AFA_TAREFA >= Mv_Par04) .And. (AFA->AFA_TAREFA <= Mv_Par05)
	
			If Empty(AFA->AFA_RECURS)
			
				// produto
				dbSelectArea("SB1")
				dbSetOrder(1)
				If MsSeek(xFilial("SB1")+AFA->AFA_PRODUT)
		
					//здддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁVerifica se utiliza o custo unitario ou total.Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддды
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT)
					
					//зддддддддддддддддддддддддддд©
					//ЁVerifica os custos diretos.Ё
					//юддддддддддддддддддддддддддды
					If !Empty(SB1->B1_TPCUSDI) .And. (Mv_Par06 == 1 .Or. Mv_Par06 == 3)
						dbSelectArea("SX5")
						dbSetOrder(1)
						If MsSeek(xFilial("SX5")+"I4"+SB1->B1_TPCUSDI)
							nPosSX5:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
		
							If (nPosSX5 > 0)
								nPos:= aScan(aCustoDi[nPosSX5][3],{|x| x[1] == AFA->AFA_PRODUT})					
								If (nPos > 0)
									aCustoDi[nPosSX5,3,nPos,3]+= nQuantAFA
									aCustoDi[nPosSX5,3,nPos,4]+= (AFA->AFA_CUSTD * nQuantAFA)
								Else
									aAdd(aCustoDi[nPosSX5,3],{AFA->AFA_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA})
								EndIf
							Else                             
								aAdd(aCustoDi,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AFA->AFA_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA}}})
							EndIf
							
						EndIf
		
					ElseIf !Empty(SB1->B1_TPCUSIN) .And. (Mv_Par06 == 2 .Or. Mv_Par06 == 3)
						//зддддддддддддддддддддддддддддд©
						//ЁVerifica os custos indiretos.Ё
						//юддддддддддддддддддддддддддддды
						dbSelectArea("SX5")
						dbSetOrder(1)
						If MsSeek(xFilial("SX5")+"I3"+SB1->B1_TPCUSIN)
							nPosSX5:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
		
							If (nPosSX5 > 0)
								nPos:= aScan(aCustoIn[nPosSX5][3],{|x| x[1] == AFA->AFA_PRODUT})					
								If (nPos > 0)
									aCustoIn[nPosSX5,3,nPos,3]+= nQuantAFA
									aCustoIn[nPosSX5,3,nPos,4]+= (AFA->AFA_CUSTD * nQuantAFA)
								Else
									aAdd(aCustoIn[nPosSX5,3],{AFA->AFA_PRODUT,Left(SB1->B1_DESC,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA})
								EndIf
							Else                             
								aAdd(aCustoIn,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AFA->AFA_PRODUT,PadR(AllTrim(SB1->B1_DESC), 30),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA}}})
							EndIf
							
						EndIf
					EndIf
				EndIf	
			Else
	
				// recursos
				dbSelectArea("AE8")
				dbSetOrder(1)
				If MsSeek(xFilial("AE8") + AFA->AFA_RECURS)
		
					//здддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁVerifica se utiliza o custo unitario ou total.Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддды
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET, AFA->AFA_REVISA, AFA->AFA_TAREFA, AFA->AFA_PRODUT, AF9->AF9_QUANT, AFA->AFA_QUANT,,,AFA->AFA_RECURS)
	
					//зддддддддддддддддддддддддддд©
					//ЁVerifica os custos diretos.Ё
					//юддддддддддддддддддддддддддды
					If !Empty(AE8->AE8_TPCUDI) .And. (Mv_Par06 == 1 .Or. Mv_Par06 == 3)
						dbSelectArea("SX5")
						dbSetOrder(1)
						If MsSeek(xFilial("SX5")+"I4"+AE8->AE8_TPCUDI)
							nPosSX5:= aScan(aCustoDi,{|x| x[1] == SX5->X5_CHAVE})
		
							If (nPosSX5 > 0)
								nPos:= aScan(aCustoDi[nPosSX5][3],{|x| x[1] == AFA->AFA_RECURS})
								If (nPos > 0)
									aCustoDi[nPosSX5,3,nPos,3]+= nQuantAFA
									aCustoDi[nPosSX5,3,nPos,4]+= (AFA->AFA_CUSTD * nQuantAFA)
								Else
									aAdd(aCustoDi[nPosSX5,3],{AFA->AFA_RECURS,Left(AE8->AE8_DESCRI,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA})
								EndIf
							Else                             
								aAdd(aCustoDi,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AFA->AFA_RECURS,Left(AE8->AE8_DESCRI,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA}}})
							EndIf
							
						EndIf
		
					ElseIf !Empty(AE8->AE8_TPCUIN) .And. (Mv_Par06 == 2 .Or. Mv_Par06 == 3)
						//зддддддддддддддддддддддддддддд©
						//ЁVerifica os custos indiretos.Ё
						//юддддддддддддддддддддддддддддды
						dbSelectArea("SX5")
						dbSetOrder(1)
						If MsSeek(xFilial("SX5")+"I3"+AE8->AE8_TPCUIN)
							nPosSX5:= aScan(aCustoIn,{|x| x[1] == SX5->X5_CHAVE})
		
							If (nPosSX5 > 0)
								nPos:= aScan(aCustoIn[nPosSX5][3],{|x| x[1] == AFA->AFA_RECURS})					
								If (nPos > 0)
									aCustoIn[nPosSX5,3,nPos,3]+= nQuantAFA
									aCustoIn[nPosSX5,3,nPos,4]+= (AFA->AFA_CUSTD * nQuantAFA)
								Else
									aAdd(aCustoIn[nPosSX5,3],{AFA->AFA_RECURS,Left(AE8->AE8_DESCRI,40),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA})
								EndIf
							Else                             
								aAdd(aCustoIn,{SX5->X5_CHAVE,Left(X5DESCRI(),80),{{AFA->AFA_RECURS,PadR(AllTrim(AE8->AE8_DESCRI), 30),nQuantAFA,AFA->AFA_CUSTD * nQuantAFA}}})
							EndIf
							
						EndIf
					EndIf
				EndIf	
			EndIf
		
	        dbSelectArea("AFA")
	        dbSkip()
			IncProc()
		End
	EndIf
EndIf

For nPos:= 1 To Len(aCustoDi)
	aCustoDi[nPos,3]:= aSort(aCustoDi[nPos,3],,,{|x,y| x[4] > y[4]})
Next nPos

For nPos:= 1 To Len(aCustoIn)
	aCustoIn[nPos,3]:= aSort(aCustoIn[nPos,3],,,{|x,y| x[4] > y[4]})
Next nPos

RestArea(aArea)
Return


/*
	   If ! Empty(M->AFA_RECURS)
			AE8->(dbSetOrder(1))
			AE8->(dbSeek(xFilial()+M->AFA_RECURS))
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
			aCols[n][nPosDescri] := AE8->AE8_DESCRI

			If !Empty(AE8->AE8_PRODUT)
				aCols[n][nPosProd] 		:= AE8->AE8_PRODUT
				aCols[n][nposCustD]		:= RetFldProd(SB1->B1_COD,"B1_CUSTD")
				//aCols[n][nPosDescri]	:= SB1->B1_DESC
			EndIf

			If !Empty(AE8->AE8_VALOR)
				aCols[n][nposCustD]		:= AE8->AE8_VALOR
			EndIf
			If Empty(AE8->AE8_PRODUT) .And. Empty(AE8->AE8_VALOR)
				aCols[n][nPosProd] 		:= CriaVar("AE8_PRODUT")
				aCols[n][nposCustD]		:= CriaVar("B1_CUSTD")
				//aCols[n][nPosDescri]		:= CriaVar("B1_DESC")
			EndIf
		Else
			M->AFA_RECURS           := CriaVar(cCampo)
			aCols[n][nPosRec] 		:= CriaVar(cCampo)
			aCols[n][nPosProd] 		:= CriaVar("AE8_PRODUT")
			aCols[n][nposCustD]		:= CriaVar("B1_CUSTD")
			aCols[n][nPosDescri]		:= CriaVar("B1_DESC")
		EndIf
		
		aCols[n][nPosAloc] 	:= 0
		aCols[n][nPosQt]		:= 0
		aCols[n][nPosDtPrf]	:= M->AF9_START
*/

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAjustaSX1 ╨Autor  ЁClovis Magenta Cunha   ╨ Data Ё  30/01/2009 ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё                                                               ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё cctr003                                                       ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AjustaSX1()
Local aRegs		:= {}                                  
Local nTamCCT  := TamSX3("AF8_REVISA")[1]

aRegs		:= {}
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo   Ordem   Pergunta Portugues    Pergunta Espanhol        Pergunta Ingles    Variavel Tipo Tamanho Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01       Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3   GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp   Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Aadd(aRegs,{"CCR003","03","Versao?","","","mv_ch3","C"   , nTamCCT ,0     ,0     ,"G"  ,""     ,"mv_par03",""    ,""      ,""     ,""        ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""   ,""    ,""  ,""      ,""      ,""     ,""})

ValidPerg(aRegs,"CCR003",.T.)

Return
