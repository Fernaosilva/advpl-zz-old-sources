#INCLUDE "rwmake.ch"
#INCLUDE "CCTR006.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR006   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 06/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Planilha de Custos por Classificacao de Produto do Projeto  ³±±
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
Template Function CCTR006()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Private nLin	:= 80

T_CCTSx1Revisa("CCR006","03")

oPrint := PcoPrtIni(STR0016,.T.,2,,@lOk,"CCR006")  //"Relacao de Produtos do Projeto Por Grupo Orgao"
If lOk
	RptStatus( {|lEnd| CCR006Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return


Static Function CCR006Imp(lEnd,oPrint)
Local cGrOrgao  := ""
Local cRevisa   := ""
Local aItens    := {}
Local nItem     := 0
Local nTotal    := 0
Local nCustoPrd := 0
Local nPerAcum  := 0
Local lUsaAJT	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")       
dbSetOrder(1)
SetRegua(AF8->(RecCount()))
MsSeek(xFilial("AF8")+Mv_Par01,.T.)

PcoPrtCab(oPrint)
nLin+=150
//STR0017 //"                                                                                |                         Custos                           |"
PcoPrtCol({20,1927,2509,3200},,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,""			,oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,Space((35))+"CUSTOS"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,""			,oPrint,2,1,RGBConv(230,230,230))
nLin+=32

//STR0018 //"Codigo           Descricao                                  UM       Quantidade             Produtivo         Improdutivo             Total      %Projeto     %Acumulado"
PcoPrtCol({20,150,1540,1732,1927,2130,2326,2509,2810,3200},,2)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Codigo"			,oPrint,2,1,RGBConv(230,230,230)) 
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM"				,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Quantidade"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Produtivo"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Improdutivo"	,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Total"			,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Projeto"		,oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
nLin+=50

While !Eof() .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Versao do Projeto.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica o cancelamento pelo usuario...                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes unicas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula os valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({||CCR006Ini(@aItens,AF8->AF8_PROJET,cRevisa,@nCustoPrd, lUsaAJT )},STR0008) //"Verificando valores..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os dados do projeto.  ³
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
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Projeto"		,oPrint,2,1,RGBConv(230,230,230))
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
			nLin+=50
		EndIf

		PcoPrtCol({20,1540,3200},,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0019 + AF8->AF8_PROJET + "/" + AF8->AF8_REVISA + " - " + AF8->AF8_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/)   //"Projeto / Revisao : "
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,STR0010 + AF8->AF8_CLIENT + "/" + AF8->AF8_LOJA + " - " + Posicione("SA1",1,xFilial("SA1")+AF8->AF8_CLIENT+AF8->AF8_LOJA,"A1_NOME"),oPrint,2,1,/*RGBConv(190,190,100)*/) //"Cliente : "
		nLin+=32

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os itens.	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nItem:= 1 To Len(aItens)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lEnd
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0006)  //"*** CANCELADO PELO OPERADOR ***"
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
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"% Projeto"		,oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),30,"% Acumulado"	,oPrint,2,1,RGBConv(230,230,230))
				nLin+=50
			EndIf
				
			If (cGrOrgao <> aItens[nItem,1])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso nao seja a primeira vez imprime o total do grupo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cGrOrgao)
					PcoPrtCol({20,2000,2326,2509,3200},,1)
					PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0020	,oPrint,1,2,,,.T.,)	//"TOTAL S/ BDI"
					PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal	,oPrint,1,2,,,.T.,"AFA_CUSTD  PICTURE '@E 99,999,999.99'")
					nLin+=50
					nTotal:= 0
        		EndIf
				PcoPrtCol({20,3200},,1)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0021 + Posicione("SX5",1,xFilial("SX5") + "I1" + aItens[nItem,1],"X5DESCRI()"),oPrint,2,1,,,)   //"GRUPO : "
				nLin+=32
				cGrOrgao:= aItens[nItem,1]
			EndIf
			nPerAcum += aItens[nItem,8]/nCustoPrd * 100
			PcoPrtCol({20,280,1540,1732,1927,2130,2326,2509,2810,3200},,2)
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aItens[nItem,2],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aItens[nItem,3],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aItens[nItem,4],oPrint,1,2,,,,)
			PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aItens[nItem,7],oPrint,1,2,,,.T.,"AFA_QUANT")
			PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aItens[nItem,5],oPrint,1,2,,,.T.,"AFA_CUSPRD")
			PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aItens[nItem,6],oPrint,1,2,,,.T.,"AFA_CUSIMP")
			PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aItens[nItem,8],oPrint,1,2,,,.T.,"AFA_CUSTD")
			PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aItens[nItem,8]/nCustoPrd * 100,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE '@E 9999.99%'")
			PcoPrtCell(PcoPrtPos(9),nLin,PcoPrtTam(9),60,nPerAcum,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE '@E 9999.99%'")
			nLin+=55
			nTotal+= aItens[nItem,8]
		Next nItem	
		
		PcoPrtCol({20,2000,2326,2509,3200},,1)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0020	,oPrint,1,2,,,.T.,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nTotal	,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE '@E 99,999,999.99'")
		nLin+=50
		nTotal   := 0

		PcoPrtCol({20,2000,2326,2509,3200},,1)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,STR0022	,oPrint,1,2,,,.T.,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,nCustoPrd,oPrint,1,2,,,.T.,"AFA_CUSTD PICTURE '@E 99,999,999.99'")
		nLin+=50
	EndIf

	aItens   := {}
	nCustoPrd:= 0
	nPerAcum := 0
	nTotal   := 0
	cGrOrgao := ""		
	
	IncRegua()
	dbSelectArea("AF8")
	dbSkip()
End
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR006Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 06/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo por grupo de produtos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR0006Ini(aArray)		                       			  	  	  ³±±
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

Static Function CCR006Ini(aItens,cProjeto,cRevisa,nCustoPrd, lUsaAJT )
Local aArea    := GetArea()
Local cArquivo := CriaTrab(,.F.)
Local cChave   := "AFA_FILIAL+AFA_PROJET+AFA_REVISA+AFA_GRORGA+AFA_PRODUT"
Local cFor     := ""//"!Empty(AFA_GRORGA)"
Local nIndex   := 0
Local nQuantAFA:= 0
Local nTotalAFA:= 0
Local nDecCst  := TamSX3("AF9_CUSTO")[2]
Local cTrunca  := "1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³realiza o tratamento para projetos que usam composicoes unicas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT
	If AF8->(FieldPos("AF8_TRUNCA")) > 0
		cTrunca := AF8->AF8_TRUNCA
	Else
		cTrunca := "1"
	EndIf              

	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
			DbSelecTArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
			While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
				DbSelectArea( "AJY" )
				AJY->( DbSetOrder( 1 ) )
				If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
					If	(AJY->AJY_PRODUT >= Mv_Par04) .And. (AJY->AJY_PRODUT <= Mv_Par05) .And.;
						(AJY->AJY_GRORGA >= Mv_Par06) .And. (AJY->AJY_GRORGA <= Mv_Par07)

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a quantidade da tarefa.³                        
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistTemplate( "CCTAF3QUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
							nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
						Else
							nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
						EndIf

						nTotalAFA:= PMSTrunca( cTrunca ,nQuantAFA * AJY->AJY_CUSTD,nDecCst,AF9->AF9_QUANT )

						aAdd(aItens,{iIf(empty(AJY->AJY_GRORGA),'E',AJY->AJY_GRORGA),;
									 AJY->AJY_PRODUT,;
									 Left(Posicione("SB1",1,xFilial("SB1")+AJY->AJY_PRODUT,"B1_DESC"),40),;
									 Posicione("SB1",1,xFilial("SB1")+AJY->AJY_PRODUT,"B1_UM"),;
									 AJY->AJY_CUSTD,;
									 AJY->AJY_CUSTIM,;
									 nQuantAFA,;
									 nTotalAFA,;
									 AF9->AF9_TAREFA })
			        EndIf
			
					nCustoPrd+= nTotalAFA
				EndIf

				AEL->( DbSkip() )
			End

			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria indice temporario para pesquisa.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IndRegua("AFA",cArquivo,cChave,,cFor)
	dbSelectArea("AFA")
	nIndex := RetIndex("AFA")
	
	#IFNDEF TOP
		dbSetIndex(cArquivo+OrdBagExt())
	#ENDIF
	
	dbSetOrder(nIndex+1)
	
	SetRegua(AFA->(RecCount()))
	
	If MsSeek(xFilial("AFA") + cProjeto + cRevisa)
	
		dbSelectArea( "AF8" )
		MsSeek(xFilial("AF8") + cProjeto + cRevisa)
		If AF8->(FieldPos("AF8_TRUNCA")) > 0
			cTrunca := AF8->AF8_TRUNCA
		Else
			cTrunca := "1"
		EndIf              
		
		dbSelectArea("AFA")
		While !Eof() .And. (xFilial("AFA") + cProjeto + cRevisa == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA)
			If	(AFA->AFA_PRODUT >= Mv_Par04) .And. (AFA->AFA_PRODUT <= Mv_Par05) .And.;
				(AFA->AFA_GRORGA >= Mv_Par06) .And. (AFA->AFA_GRORGA <= Mv_Par07)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade de produtos da tarefa.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AF9->(dbSetOrder(1))
				AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
					
		        nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT)
	
				nTotalAFA:= PMSTrunca( cTrunca ,nQuantAFA * AFA->AFA_CUSTD ,nDecCst,AF9->AF9_QUANT )
	
				If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
					// produto
					aAdd(aItens,{iIf(empty(AFA->AFA_GRORGA),'E',AFA->AFA_GRORGA),AFA->AFA_PRODUT,Left(Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_DESC"),40),Posicione("SB1",1,xFilial("SB1")+AFA->AFA_PRODUT,"B1_UM"),AFA->AFA_CUSPRD+AFA->AFA_VALENC,AFA->AFA_CUSIMP,nQuantAFA,nTotalAFA,AFA->AFA_TAREFA})
		        Else
					// recurso
					aAdd(aItens,{iIf(empty(AFA->AFA_GRORGA),'E',AFA->AFA_GRORGA),AFA->AFA_RECURS,Left(Posicione("AE8",1,xFilial("AE8")+AFA->AFA_RECURS,"AE8_DESCRI"),40),"HR",AFA->AFA_CUSPRD+AFA->AFA_VALENC,AFA->AFA_CUSIMP,nQuantAFA,nTotalAFA,AFA->AFA_TAREFA})
				
		        Endif
				
			EndIf    
	
			nCustoPrd+= nTotalAFA
	
			IncRegua()
	        dbSelectArea("AFA")
	        dbSkip()
		End
	EndIf
EndIf

aItens:= aSort(aItens,,,{|x,y| x[1]+Transform(x[6],PesqPict("AFA","AFA_CUSTD")) > y[1]+Transform(y[6],PesqPict("AFA","AFA_CUSTD"))})

RestArea(aArea)
Return