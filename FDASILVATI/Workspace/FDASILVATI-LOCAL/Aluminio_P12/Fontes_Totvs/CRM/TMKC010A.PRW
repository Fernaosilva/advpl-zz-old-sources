#INCLUDE "TMKC010A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "PRCONST.CH"
#INCLUDE "TMKDEF.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE cPerg "TMKC10"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn01  ºAutor  ³Armando M. Tessaroli   º Data ³  12/06/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Consulta Perfil do Contato   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³--Revisao do fonte:Sintaxe,Documentacao,e Logicaº±±
±±ºHanna C.  |30/03/07|9.12  ³Bops 118469 - Alterado o nome dos Bitmaps   	  ³±±
±±º        	 ³        |      ³definidos pela Engenharia para o Protheus 10	  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn01(oExplorer, nPanel, aEmpCont)
Local aArea    := GetArea()                                             // Salva a area atual
Local oGraphic															// Objeto do definicao do grafico
Local nSerie	:= 0													// Numero de series que contera o grafico
Local aSerie   	:= {}													// Valores dos itens que farao parte da serie
Local nBottom  	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)	// Posicao inicial ABAIXO
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)		// Posicao inicial DIREITA	
Local nI 		:= 0 													// Contador Auxiliar
Local nAuxLen	:= 0													// Contador Auxiliar para o FOR	

Pergunte(cPerg,.F.)	// Posiciona nos parametros de usuario

If Empty(Mv_Par01)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O departamento de tecnologia alterou a classe de grafico do   ³
	//³remote, em funcao disso limitou tb a quantidade de graficos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TKC010SD(oExplorer, nPanel, {	STR0001,; //"Falta definir o parametro para o tipo de grafico deste painel de informacoes."
									STR0002,; //"Os Tipos de Graficos disponiveis sao:"
									STR0003,; //"	01) GRP_LINE		Codigo GRF01"
									STR0004,; //"	02) GRP_AREA		Codigo GRF02"
									STR0005,; //"	03) GRP_POINT		Codigo GRF03"
									STR0006,; //"	04) GRP_BAR			Codigo GRF04"
									STR0012,; //"	10) GRP_PIE			Codigo GRF10"
									})
	Return(Nil)
Endif

If FindFunction("TK010isPerfil") .AND. TK010isPerfil()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie para criar varias series   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := Val( Mv_Par01 )
	
	Aadd(aSerie, {nSerie, 0, STR0018, 65280} )			// CLR_HGREEN 	//"Atendimentos"
	Aadd(aSerie, {nSerie, 0, STR0019, 16711680} )		// CLR_HBLUE 	//"Telemarketing"
	Aadd(aSerie, {nSerie, 0, STR0020, 16711935} )		// CLR_HMAGENTA //"Televendas"
	Aadd(aSerie, {nSerie, 0, STR0021, 12632256} )		// CLR_HGRAY 	//"Telecobrança"
	Aadd(aSerie, {nSerie, 0, STR0022, 65535} )			// CLR_YELLOW 	//"Encerrados"
	Aadd(aSerie, {nSerie, 0, STR0023, 255} )			// CLR_HRED 	//"Pendentes"
	
	aSerie := TKC010VP01(aSerie, aEmpCont)				// Carrega as series com os valores
	
	TkC010Grap(@oGraphic,02,02,nRight,(nBottom * .80),oExplorer:GetPanel(nPanel),aSerie)	
Else
	@ 02,02 MSGRAPHIC oGraphic SIZE nRight,(nBottom * .80) OF oExplorer:GetPanel(nPanel)
	oGraphic:SetMargins( 5, 5, 5, 5 )
	oGraphic:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphic:SetTitle( "" , "" , CLR_BLACK , A_LEFTJUST , GRP_TITLE )
	oGraphic:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_VALUES, GRP_FOOT )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie para criar varias series   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := oGraphic:CreateSerie( Val( Mv_Par01 ) )
	
	Aadd(aSerie, {nSerie, 0, STR0018, 65280} )			// CLR_HGREEN 	//"Atendimentos"
	Aadd(aSerie, {nSerie, 0, STR0019, 16711680} )		// CLR_HBLUE 	//"Telemarketing"
	Aadd(aSerie, {nSerie, 0, STR0020, 16711935} )		// CLR_HMAGENTA //"Televendas"
	Aadd(aSerie, {nSerie, 0, STR0021, 12632256} )		// CLR_HGRAY 	//"Telecobrança"
	Aadd(aSerie, {nSerie, 0, STR0022, 65535} )			// CLR_YELLOW 	//"Encerrados"
	Aadd(aSerie, {nSerie, 0, STR0023, 255} )			// CLR_HRED 	//"Pendentes"
	
	aSerie := TKC010VP01(aSerie, aEmpCont)				// Carrega as series com os valores
	
	nLenAux := LEN(aSerie)
	For nI := 1 TO nLenAux
		oGraphic:Add(aSerie[nI][1], aSerie[nI][2], aSerie[nI][3], aSerie[nI][4])
	Next nI
EndIf

@ (nBottom * .83),02 TO nBottom,nRight+3 LABEL "" OF oExplorer:GetPanel(nPanel) PIXEL

@ (nBottom * .85),08 BitMap oBmp1 ResName "checked" OF oExplorer:GetPanel(nPanel) Size 10,10 NoBorder When .F. Pixel
//"Os dados apurados para os demostrativos sao baseados apenas no contato e na empresa selecionados"
TSay():New((nBottom * .85),21,{|| STR0024 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) 

@ (nBottom * .90),08 BitMap oBmp1 ResName "checked" OF oExplorer:GetPanel(nPanel) Size 10,10 NoBorder When .F. Pixel
//"Encerramento para televendas, foi considerado os pedidos com notas fiscais emitidas"
TSay():New((nBottom * .90),21,{|| STR0025 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) 

@ (nBottom * .95),08 BitMap oBmp1 ResName "checked" OF oExplorer:GetPanel(nPanel) Size 10,10 NoBorder When .F. Pixel
//"Encerramento para telecobrança, foi considerada a data de retorno ao contato, quando não informada"
TSay():New((nBottom * .95),21,{|| STR0026 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE)

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn02  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Contato, que contem os da- º±±
±±º          ³dos cadastrais do contato escolhido.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TKC010Pn02(oExplorer, nPanel, aEmpCont)

Local aArea		:= GetArea()											// Salva a area atual
Local nTop		:= 02													// Posicao inicial TOP	
Local nLeft		:= 02													// Posicao inicial ESQUERDA
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)	// Posicao inicial ABAIXO
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)		// Posicao inicial DIREITA
Local aCoord	:= {}													// Array com as posicoes de tela	

Aadd(aCoord, { nTop, nLeft, nBottom, nRight } )
MsMGet():New("SU5",RecNo(),2,,,,,aCoord[1],,3,,,,oExplorer:GetPanel(nPanel),,,,,,.T.)

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn03  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Telemarketing              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn03(oExplorer, nPanel, aEmpCont)

Local aArea    	:= GetArea()                                            // Salva a area atual
Local oGraphic															// Objeto do definicao do grafico
Local nSerie															// Numero de series que contera o grafico
Local aSerie   	:= {}													// Valores dos itens que farao parte da serie
Local nLeft    	:= 02													// Posicao inicial ESQUERDA
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)	// Posicao inicial ABAIXO	
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)		// Posicao inicial DIREITA	
Local aCabeca  	:= {}													
Local oLB01Pn003                                                    	// Painel 
Local nI 		:= 0 													// Contador auxiliar
Local nLenAux	:= 0 													// Contador auxiliar para o FOR

aCabeca := TKCListBox("SUC", aEmpCont, nPanel,,P_UNDEF)
If len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, { STR0027,; 	//"Para que as informacoes deste folder sejam mostradas, sao utilizadas as tabelas:"
								  "",;
								  STR0028,;	 	//"	01} SUC - Cabecalho do atendimento Telemarketing"
								  STR0029  }) 	//"	02) SUD - Itens do atendimento de Telemarketing"
	Return(Nil)
Endif

Pergunte(cPerg,.F.)	// Posiciona nos parametros de usuario

If Empty(Mv_Par02)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O departamento de tecnologia alterou a classe de grafico do   ³
	//³remote, em funcao disso limitou tb a quantidade de graficos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TKC010SD(oExplorer, nPanel, {	STR0001,; //"Falta definir o parametro para o tipo de grafico deste painel de informacoes."
									STR0002,; //"Os Tipos de Graficos disponiveis sao:"
									STR0003,; //"	01) GRP_LINE		Codigo GRF01"
									STR0004,; //"	02) GRP_AREA		Codigo GRF02"
									STR0005,; //"	03) GRP_POINT		Codigo GRF03"
									STR0006,; //"	04) GRP_BAR			Codigo GRF04"
									STR0012,; //"	10) GRP_PIE			Codigo GRF10"
									})
	Return(Nil)
Endif

If FindFunction("TK010isPerfil") .AND. TK010isPerfil()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie³
	//³para criar varias series.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := Val( Mv_Par02 )
	
	Aadd(aSerie, {nSerie, 0, STR0030, 65280} )		// CLR_HGREEN 	//"Atendimento"
	Aadd(aSerie, {nSerie, 0, STR0031, 16711680} )	// CLR_HBLUE 	//"Planejado"
	Aadd(aSerie, {nSerie, 0, STR0032, 16711935} )	// CLR_HMAGENTA //"Encerrado"
	Aadd(aSerie, {nSerie, 0, STR0033, 12632256} )	// CLR_HGRAY 	//"Pendente"
	Aadd(aSerie, {nSerie, 0, STR0034, 65535} )		// CLR_YELLOW 	//"Ativo"
	Aadd(aSerie, {nSerie, 0, STR0035, 255} )		// CLR_HRED 	//"Receptivo"
	Aadd(aSerie, {nSerie, 0, STR0036, 16777215} )	// CLR_WHITE 	//"Follow Up"
	
	aSerie := TKC010VP03(aSerie, aEmpCont)			// Carrega os valores para as series
	
	TkC010Grap(@oGraphic,02,02,nRight,(nBottom * .60),oExplorer:GetPanel(nPanel),aSerie)
Else
	@ 02,02 MSGRAPHIC oGraphic SIZE nRight,(nBottom * .60) OF oExplorer:GetPanel(nPanel)
	oGraphic:SetMargins( 5, 5, 5, 5 )
	oGraphic:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphic:SetTitle( "" , "" , CLR_BLACK , A_LEFTJUST , GRP_TITLE )
	oGraphic:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_VALUES, GRP_FOOT )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie³
	//³para criar varias series.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := oGraphic:CreateSerie( Val( Mv_Par02 ) )
	
	Aadd(aSerie, {nSerie, 0, STR0030, 65280} )		// CLR_HGREEN 	//"Atendimento"
	Aadd(aSerie, {nSerie, 0, STR0031, 16711680} )	// CLR_HBLUE 	//"Planejado"
	Aadd(aSerie, {nSerie, 0, STR0032, 16711935} )	// CLR_HMAGENTA //"Encerrado"
	Aadd(aSerie, {nSerie, 0, STR0033, 12632256} )	// CLR_HGRAY 	//"Pendente"
	Aadd(aSerie, {nSerie, 0, STR0034, 65535} )		// CLR_YELLOW 	//"Ativo"
	Aadd(aSerie, {nSerie, 0, STR0035, 255} )		// CLR_HRED 	//"Receptivo"
	Aadd(aSerie, {nSerie, 0, STR0036, 16777215} )	// CLR_WHITE 	//"Follow Up"
	
	aSerie := TKC010VP03(aSerie, aEmpCont)			// Carrega os valores para as series
	
	nLenAux := LEN(aSerie)
	For nI := 1 TO nLenAux
		oGraphic:Add(aSerie[nI][1], aSerie[nI][2], aSerie[nI][3], aSerie[nI][4])
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho dos Atendimentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nBottom*.63), nLeft	ListBox oLB01Pn003 Fields;
	Header	STR0119,;// 10 - Filial
			STR0038,; // 01 - Codigo 
			STR0039,; // 02 - Data 
			STR0040,; // 03 - Operador 
			STR0041,; // 04 - Midia 
			STR0042,; // 05 - Operacao 
			STR0043,; // 06 - Status 
			STR0044,; // 07 - Tipo 
			STR0045,; // 08 - Campanha 
			STR0046;  // 09 - Retorno 
	Size nRight,nBottom/2.8 NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB01Pn003:SetArray(aCabeca)
oLB01Pn003:bLine:={||{	aCabeca[oLB01Pn003:nAt,10],;
						aCabeca[oLB01Pn003:nAt,1],;
						aCabeca[oLB01Pn003:nAt,2],;
						aCabeca[oLB01Pn003:nAt,3],;
						aCabeca[oLB01Pn003:nAt,4],;
						aCabeca[oLB01Pn003:nAt,5],;
						aCabeca[oLB01Pn003:nAt,6],;
						aCabeca[oLB01Pn003:nAt,7],;
						aCabeca[oLB01Pn003:nAt,8],;
						aCabeca[oLB01Pn003:nAt,9]  }}
oLB01Pn003:nAt := 1
oLB01Pn003:Default()

If Type("aDados") == "A"
	aDados[1]:=aCabeca
EndIf

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010PnTMK ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo dos paineis de telemarketing que sao os º±±
±±º          ³de numero:                                                    º±±
±±º          ³ 04-Encerramentos                                             º±±
±±º          ³ 05-Ativos                                                    º±±
±±º          ³ 06-Receptivos												º±±
±±º          ³ 07-Follow Up                                                 º±±
±±º          ³ 08-Pendencias											    º±±
±±º          ³ 09-Chamado Tecnico											º±±
±±º          ³ 10-Atendimentos											    º±±
±±º          ³ 44-Atendimento do field service.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K ³18/11/03³710   ³ Revisao da funcao bops 68111               	º±±
±±ºCleber M. ³17/01/07³115805³-Adequacao para montagem do aCols e aHeader 	º±±
±±º          ³        ³9.12  ³pela FillGetDados (Walk-thru)               	º±±
±±º          ³        ³      ³                                            	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010PnTMK(oExplorer, nPanel, aEmpCont, cPanel)

Local aArea    	:= GetArea()                                            // Salva a area atual 
Local nTop      := 05													// Coordenadas da tela
Local nLeft     := 05													
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local oLB01TMK															// Listbox do Cabecalho - SUC
Local aCabeca   := {}													// Array com os registros do SUC - Cabecalho do atendimento
Local oGetDados															// Getdados dos itens (SUD)	
Local nPosHeader														// Contador auxilar
Local oObs																// Observacao do MEMO
Local cObs      := ""													// String com a descricao do MEMO		
Local oEncMemo															// Observacao do ENCERRAMENTO - MEMO		
Local cEncMemo  := ""													// String com a descricao do ENCERRAMENTO
Local oCancMemo															// Observacao do CANCELAMENTO - MEMO		
Local cCancMemo := ""													// String com a descricao do CANCELAMENTO	
Local cFilAtu	:= cFilAnt												// Filial atual do sistema
Local lSUDExc	:= (X2ModAcess("SUD") == "E")							// Indica se o SUD esta como exclusivo

Default cPanel := "" // Para release 11.7 o controle sera pelo nome do panel

aCabeca := TKCListBox("SUC", aEmpCont, nPanel,,cPanel)
If len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informacoes deste folder sejam mostradas, sao utilizadas as tabelas:"
									"",;
									STR0028,; //"	01} SUC - Cabeçalho do atendimento telemarketing"
									STR0029,; //"	02) SUD - Itens do atendimento de telemarketing"
									STR0114;  //"	03) AB1 - Chamado tecnico"
								 })
	Return(Nil)
Else
	nPosHeader := Ascan(aAllHeader, {|x| x[1] == "SUD"})
	If nPosHeader > 0
		aHeader := aClone(aAllHeader[nPosHeader][2])
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a montagem do aHeader e aCols pela FillGetDados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSUDExc .AND. cFilAnt <> aCabeca[1][10]
			cFilAnt := aCabeca[1][10]
		EndIf
		TkMontaItens( "SUD", aCabeca[1][1], "M" )
		cFilAnt := cFilAtu
		Aadd(aAllHeader, {"SUD", aHeader})
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nTop, nLeft 	ListBox oLB01TMK Fields;
Header	STR0119,;// 01 - Filial
		STR0038,; // 02 - Codigo 
		STR0039,; // 03 - Data 
		STR0040,; // 04 - Operador 
		STR0041,; // 05 - Midia 
		STR0042,; // 06 - Operacao 
		STR0043,; // 07 - Status 
		STR0044,; // 08 - Tipo 
		STR0045,; // 09 - Campanha 
		STR0046;  // 10 - Retorno 
		SIZE nRight,(nBottom*.3) NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB01TMK:Cargo := "TELEMARKETING"
oLB01TMK:SetArray(aCabeca)
oLB01TMK:bLine:={||{	aCabeca[oLB01TMK:nAt,10],;
						aCabeca[oLB01TMK:nAt,1],;
						aCabeca[oLB01TMK:nAt,2],;
						aCabeca[oLB01TMK:nAt,3],;
						aCabeca[oLB01TMK:nAt,4],;
						aCabeca[oLB01TMK:nAt,5],;
						aCabeca[oLB01TMK:nAt,6],;
						aCabeca[oLB01TMK:nAt,7],;
						aCabeca[oLB01TMK:nAt,8],;
						aCabeca[oLB01TMK:nAt,9]}}

oLB01TMK:Default()
oLB01TMK:bChange := {||	If( (lSUDExc .AND. cFilAnt <> aCabeca[1][10]), (cFilAnt := Eval(oLB01TMK:bLine)[1]), .T.),;
						nPosHeader := Ascan(aAllHeader, {|x| x[1] == "SUD"}),;
						aHeader := IIF(nPosHeader==0,{},aClone(aAllHeader[Ascan(aAllHeader, {|x| x[1] == "SUD"})][2])),;
						TkC10CargaTmk(	oGetDados	,Eval(oLB01TMK:bLine)[2]	,@cObs		,;
										oObs		,@cEncMemo					,oEncMemo	,;
										@cCancMemo  ,oCancMemo),;
						cFilAnt := cFilAtu	}
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um browser tipo MSGetDados Read Only dos itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetDados := MSGetDados():New((nBottom*.35),nLeft,(nBottom*.64),nRight+5,2,"","","",.T.,,,.F.,,,,,,oExplorer:GetPanel(nPanel))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mostra campos memo existentes para o atendimento selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nBottom * .66),nLeft SAY STR0047 OF oExplorer:GetPanel(nPanel) COLOR CLR_HBLUE ,CLR_WHITE PIXEL  //"Observacoes"
@ (nBottom * .695),nLeft GET oObs VAR cObs MEMO SIZE nRight*.3,nBottom/3.25 READONLY OF oExplorer:GetPanel(nPanel) PIXEL

@ (nBottom * .66),nRight*.36 SAY STR0048 OF oExplorer:GetPanel(nPanel) COLOR CLR_HBLUE,CLR_WHITE PIXEL //"Motivos"
@ (nBottom * .695),nRight*.36 GET oEncMemo VAR cEncMemo MEMO SIZE nRight*.3,nBottom/3.25 READONLY  OF oExplorer:GetPanel(nPanel) PIXEL

@ (nBottom * .66),nRight*.69 SAY STR0049 OF oExplorer:GetPanel(nPanel) COLOR CLR_HBLUE,CLR_WHITE PIXEL  //"Cancelamento"
@ (nBottom * .695),nRight*.69 GET oCancMemo VAR cCancMemo MEMO SIZE nRight*.3,nBottom/3.25 READONLY  OF oExplorer:GetPanel(nPanel) PIXEL

Eval(oLB01TMK:bChange) 
oLB01TMK:Refresh()

RestArea(aArea)

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn11  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Conhecimento               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±ºCleber M. ³17/01/07³115805³-Adequacao para montagem do aCols e aHeader 	º±±
±±º          ³        ³9.12  ³pela FillGetDados (Walk-thru)               	º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn11(oExplorer, nPanel, aEmpCont)

Local aArea    	:= GetArea()                                            // Salva a area atual
Local nTop      := 05													// Coordenadas da tela
Local nLeft     := 05
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local oLB01Pn11															// Listbox do Cabecalho - ACB
Local aCabeca    := {}													// Array com os registros do ACB - Cabecalho do banco de conhecimento
Local oGetDados                                                         // MsGetdados com os itens do banco de conhecimento ACC

DEFINE Cursor cMao HAND		// Muda o cursor quando posicionar o objeto no browser para abri-lo com duplo click

aCabeca := TKCListBox("ACB", aEmpCont, nPanel)
If len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
									"",;
									STR0050,; //"	01} ACB - Cabeçalho do banco de conhecimentos"
									STR0051,; //"	02) ACC - Itens do banco de conhecimentos"
									STR0115;  //"	03) AC9 - Relacionamento do contato com o objeto de conhecimento"
									})
	Return(Nil)
Else

	nPosHeader := Ascan(aAllHeader, {|x| x[1] == "ACC"})
	If nPosHeader > 0
		aHeader := aClone(aAllHeader[nPosHeader][2])
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a montagem do aHeader e aCols pela FillGetDados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TkMontaItens( "ACC", aCabeca[1][1], "" )
		Aadd(aAllHeader, {"ACC", aHeader})
	Endif
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nTop, nLeft 	ListBox oLB01Pn11 Fields;
	Header	STR0038,; // 01 - Codigo
			STR0052,; // 02 - Objeto
			STR0053;  // 03 - Desccricao
	SIZE nRight,(nBottom*.5) NoScroll Of oExplorer:GetPanel(nPanel) PIXEL;
	ON DblClick( MsDocView( Eval(oLB01Pn11:bLine)[2]) )

oLB01Pn11:SetArray(aCabeca)
oLB01Pn11:bLine:={||{	aCabeca[oLB01Pn11:nAt,1],;
						aCabeca[oLB01Pn11:nAt,2],;
						aCabeca[oLB01Pn11:nAt,3];
						}}
oLB01Pn11:oCursor := cMao
oLB01Pn11:nAt := 1
oLB01Pn11:Default()

oLB01Pn11:bChange := {||nPosHeader := Ascan(aAllHeader, {|x| x[1] == "ACC"}),;
											aHeader := If(nPosHeader==0,{},aClone(aAllHeader[Ascan(aAllHeader, {|x| x[1] == "ACC"})][2])),;
											TkMontaItens( "ACC", Eval(oLB01Pn11:bLine)[1], "" ),;
											oGetDados:oBrowse:Refresh()	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um browser tipo MSGetDados Read Only dos itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetDados := MSGetDados():New((nBottom*.55),nLeft,(nBottom),nRight+5,2,"","","",.T.,,,.F.,,,,,,oExplorer:GetPanel(nPanel))

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn12  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Análise Banco de conhecimenº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn12(oExplorer, nPanel, aEmpCont)

Local aArea    	 := GetArea()                                           // Salva a area atual
Local nTop       := 05													// Coordenadas da tela

Local nBottom	 := Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	 := Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)

Local aResultado := {}
Local aListBox   := {}
Local aOrdem     := { STR0054, STR0055 } 								//"Ocorrencias","Descricao"

Local cKeyWord   := Space( 100 )
Local cDescri    := Space( 40 )
Local cResultado := ""
Local cOrdem     := ""
Local cObjeto    := Space( 200 )

Local lExata     := .F.
Local lKeyWord   := .F.

Local oListBox
Local oBut1
Local oBut2
Local oPesqExata
Local oOrdem

@  0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oExplorer:GetPanel(nPanel) SIZE nRight/6, nBottom+10 NOBORDER WHEN .F. PIXEL ADJUST

TSay():New(nTop, nRight*.1,{|| STR0057 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_HBLUE,CLR_WHITE) //"LOCALIZAR E VISUALIZAR CONHECIMENTO"

@ nBottom*.07, nRight*.1 TO nBottom, nRight LABEL "" OF oExplorer:GetPanel(nPanel) PIXEL

TSay():New(nBottom*.17, nRight*.18,{|| STR0052 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) //"Objeto"
@ nBottom*.17, nRight*.33 MSGET oGetPesq3 VAR cObjeto PICTURE "@!" SIZE 80, 10 VALID .T. OF oExplorer:GetPanel(nPanel) PIXEL

TSay():New(nBottom*.24, nRight*.18,{|| STR0055 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) //"Descricao"
@ nBottom*.24, nRight*.33 MSGET oGetPesq2 VAR cDescri PICTURE "@!" SIZE 80, 10 VALID .T. OF oExplorer:GetPanel(nPanel) PIXEL

TSay():New(nBottom*.31, nRight*.18,{|| STR0058 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) //"Palavras chave"
@ nBottom*.31, nRight*.33 MSGET oGetPesq1 VAR cKeyWord PICTURE "@!" SIZE 80, 10 VALID .T. OF oExplorer:GetPanel(nPanel) PIXEL

TSay():New(nBottom*.38, nRight*.18,{|| STR0059 },oExplorer:GetPanel(nPanel),,,,,,.T.,CLR_BLACK,CLR_WHITE) //"Ordenar por"
@ nBottom*.38, nRight*.33	COMBOBOX oOrdem VAR cOrdem ITEMS aOrdem SIZE 80,10 OF oExplorer:GetPanel(nPanel) PIXEL;
		ON CHANGE Ft340Show( @oListBox, @aResultado, oOrdem, @lKeyWord )

@ nBottom*.45, nRight*.33 LISTBOX oListBox VAR cResultado ITEMS aListBox PIXEL SIZE nRight*.58, nBottom*.37 OF oExplorer:GetPanel(nPanel) MULTI

@ nBottom*.85, nRight*.33 CHECKBOX oPesqExata VAR lExata SIZE 60,8 PIXEL OF oExplorer:GetPanel(nPanel) PROMPT STR0060 //"Pesquisa Exata"

DEFINE SBUTTON oBut1 FROM nBottom*.85, nRight*.72 TYPE 15 ENABLE ONSTOP STR0061 OF oExplorer:GetPanel(nPanel); //"Pesquisar"
ACTION FT340LocLz(	@oListBox	,cKeyWord, cDescri	,cObjeto,;
					@aResultado	,lExata  , oOrdem	,@lKeyWord)

DEFINE SBUTTON oBut2 FROM nBottom*.85, nRight*.82 TYPE 14 ENABLE ONSTOP STR0062 OF oExplorer:GetPanel(nPanel); //"Abrir"
ACTION (ACB->( DbSetOrder(1) ),ACB->( DbGoto(aResultado[oListBox:nAt][2])),MsDocView(ACB->ACB_OBJETO)) WHEN !Empty(cResultado)

RestArea(aArea)

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC01Camp   ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Campanha                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC01Camp(oExplorer, nPanel, aEmpCont, cPanel)

Local aArea    	:= GetArea()                                                // Salva a area atual
Local nTop      := 05														// Coordenadas da tela
Local nLeft     := 05
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local oLB01Camp																// Listbox do Cabecalho - ACI
Local aCabeca   := {}														// Array com os registros do ACI - Cabecalho da campanha
Local oGraphic
Local nSerie
Local aSerie    := {}
Local nI 		:= 0 

Default cPanel := "" //Para Release 11.7 o controle será por nome do painel.

aCabeca := TKCListBox("ACI", aEmpCont, nPanel,,cPanel)

If len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
									"",;
									STR0063,; //"	01} ACI - Movimentos de campanhas"
									STR0116; //"	02} SUO - Cadastro de campanhas"
									})
	Return(Nil)
Endif

Pergunte(cPerg,.F.)	// posiciona nas perguntas

If Empty(Mv_Par03)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O departamento de tecnologia alterou a classe de grafico do   ³
	//³remote, em funcao disso limitou tb a quantidade de graficos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TKC010SD(oExplorer, nPanel, {	STR0001,; //"Falta definir o parametro para o tipo de gráfico deste painel de informacoes."
									STR0002,; //"Os Tipos de Graficos disponiveis sao:"
									STR0003,; //"	01) GRP_LINE		Codigo GRF01"
									STR0004,; //"	02) GRP_AREA		Codigo GRF02"
									STR0005,; //"	03) GRP_POINT		Codigo GRF03"
									STR0006,; //"	04) GRP_BAR			Codigo GRF04"
									STR0012,; //"	10) GRP_PIE			Codigo GRF10"
								})
	Return(Nil)
Endif

If FindFunction("TK010isPerfil") .AND. TK010isPerfil()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie³
	//³para criar varias series.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := Val( Mv_Par03 )
	
	Aadd(aSerie, {nSerie, 0, STR0045, 65280} )		// CLR_HGREEN 	//"Campanha"
	Aadd(aSerie, {nSerie, 0, STR0064, 16711680} )	// CLR_HBLUE 	//"Participou"
	Aadd(aSerie, {nSerie, 0, STR0019, 16711935} )	// CLR_HMAGENTA //"Telemarketing"
	Aadd(aSerie, {nSerie, 0, STR0020, 65535} )		// CLR_YELLOW 	//"Televendas"
	Aadd(aSerie, {nSerie, 0, STR0021, 16777215} )	// CLR_WHITE 	//"Telecobrança"
	
	aSerie := TKC01DadosCamp(aSerie, aEmpCont, nPanel, cPanel)		// Busca os valores para cada serie
	
	TkC010Grap(@oGraphic,05,05,nRight,(nBottom * .5),oExplorer:GetPanel(nPanel),aSerie)
	
Else
	@ nTop,nLeft MSGRAPHIC oGraphic SIZE nRight,(nBottom * .5) OF oExplorer:GetPanel(nPanel)
	oGraphic:SetMargins( 5, 5, 5, 5 )
	oGraphic:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphic:SetTitle( "" , "" , CLR_BLACK , A_LEFTJUST , GRP_TITLE )
	oGraphic:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_VALUES, GRP_FOOT )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie³
	//³para criar varias series.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := oGraphic:CreateSerie( Val( Mv_Par03 ) )
	
	Aadd(aSerie, {nSerie, 0, STR0045, 65280} )		// CLR_HGREEN 	//"Campanha"
	Aadd(aSerie, {nSerie, 0, STR0064, 16711680} )	// CLR_HBLUE 	//"Participou"
	Aadd(aSerie, {nSerie, 0, STR0019, 16711935} )	// CLR_HMAGENTA //"Telemarketing"
	Aadd(aSerie, {nSerie, 0, STR0020, 65535} )		// CLR_YELLOW 	//"Televendas"
	Aadd(aSerie, {nSerie, 0, STR0021, 16777215} )	// CLR_WHITE 	//"Telecobrança"
	
	aSerie := TKC01DadosCamp(aSerie, aEmpCont, nPanel, cPanel)		// Busca os valores para cada serie
	
	For nI := 1 TO LEN(aSerie)
		oGraphic:Add(aSerie[nI][1], aSerie[nI][2], aSerie[nI][3], aSerie[nI][4])
	Next nI
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nBottom*.55),nLeft	ListBox oLB01Camp Fields;
	Header	STR0045,; // 01 - Campanha 
			STR0065,; // 02 - Descricao
			STR0066,; // 03 - Objetivo
			STR0067,; // 04 - Inicio
			STR0068,; // 05 - Fim
			STR0044,; // 06 - Tipo
			STR0030,; // 07 - Atendimento
			STR0069,; // 08 - Publico
			STR0065,; // 09 - Descricao
			STR0070,; // 10 - Responsavel
			STR0071,; // 11 - Coordenador
			STR0072,; // 12 - Departamento
			STR0073,; // 13 - Meta Camp.
			STR0074,; // 14 - Meta Oper.
			STR0075,; // 15 - Custo
			STR0076,; // 16 - ROI
			STR0077,; // 17 - % ROI
			STR0078,; // 18 - Leads Prev.
			STR0079,; // 19 - % Sucesso
			STR0080;  // 20 - % Fracasso
	Size nRight,(nBottom*.5) NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB01Camp:Cargo := "CAMPANHAS"
oLB01Camp:SetArray(aCabeca)
oLB01Camp:bLine:={||{	aCabeca[oLB01Camp:nAt,1],;
						aCabeca[oLB01Camp:nAt,2],;
						aCabeca[oLB01Camp:nAt,3],;
						aCabeca[oLB01Camp:nAt,4],;
						aCabeca[oLB01Camp:nAt,5],;
						aCabeca[oLB01Camp:nAt,6],;
						aCabeca[oLB01Camp:nAt,7],;
						aCabeca[oLB01Camp:nAt,8],;
						aCabeca[oLB01Camp:nAt,9],;
						aCabeca[oLB01Camp:nAt,10],;
						aCabeca[oLB01Camp:nAt,11],;
						aCabeca[oLB01Camp:nAt,12],;
						aCabeca[oLB01Camp:nAt,13],;
						aCabeca[oLB01Camp:nAt,14],;
						aCabeca[oLB01Camp:nAt,15],;
						aCabeca[oLB01Camp:nAt,16],;
						aCabeca[oLB01Camp:nAt,17],;
						aCabeca[oLB01Camp:nAt,18],;
						aCabeca[oLB01Camp:nAt,19],;
						aCabeca[oLB01Camp:nAt,20];
						}}
oLB01Camp:nAt := 1
oLB01Camp:Default()

If Type("aDados") == "A"
	aDados[2] := aCabeca
EndIf

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC02Camp   ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Detalhado de campanha      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC02Camp(oExplorer, nPanel, aEmpCont)

Local aArea    	:= GetArea()											// Salva a area atual				
Local nTop      := 05													// Coordenadas da tela
Local nLeft     := 05
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local oLB01Camp															// Browser da campanha - ACI
Local aCamp     := {}													// Dados da campanhas - ACI
Local oLB02Camp															// Browser do script - SUZ
Local aCabeca   := {}													// Scripts da capanha - SUZ

aCamp := TKCListBox("ACI", aEmpCont, nPanel)
If len(aCamp) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
									"",;
									STR0063,; //"	01} ACI - Movimentos de campanhas"
									STR0081,; //"	02} SUZ - Script da campanha"
									STR0117; //"	03} SUW - Relacionamento de Script com a Campanha"
									})
	Return(Nil)
Endif

aCabeca := TKCListBox("SUZ", aEmpCont, nPanel, {aCamp[1][1]} )
If len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
									"",;
									STR0063,; //"	01} ACI - Movimentos de campanhas"
									STR0081,; //"	02} SUZ - Script da campanha"
									STR0117; //"	03} SUW - Relacionamento de Script com a Campanha"
									})
	Return(Nil)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox da Campanha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nTop,nLeft	ListBox oLB01Camp Fields;
	Header	STR0045,; // 01 - Campanha 
			STR0065,; // 02 - Descricao 
			STR0066,; // 03 - Objetivo 
			STR0067,; // 04 - Inicio 
			STR0068,; // 05 - Fim 
			STR0044,; // 06 - Tipo 
			STR0030,; // 07 - Atendimento 
			STR0069,; // 08 - Public "
			STR0065,; // 09 - Descricao 
			STR0070,; // 10 - Responsavel 
			STR0071,; // 11 - Coordenador 
			STR0072,; // 12 - Departamento 
			STR0073,; // 13 - Meta Camp. 
			STR0074,; // 14 - Meta Oper. 
			STR0075,; // 15 - Custo 
			STR0076,; // 16 - ROI 
			STR0077,; // 17 - % ROI  
			STR0078,; // 18 - Leads Prev. 
			STR0079,; // 19 - % Sucesso 
			STR0080;  // 20 - % Fracasso 
	Size nRight,(nBottom*.5) NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB01Camp:SetArray(aCamp)
oLB01Camp:bLine:={||{	aCamp[oLB01Camp:nAt,1],;
						aCamp[oLB01Camp:nAt,2],;
						aCamp[oLB01Camp:nAt,3],;
						aCamp[oLB01Camp:nAt,4],;
						aCamp[oLB01Camp:nAt,5],;
						aCamp[oLB01Camp:nAt,6],;
						aCamp[oLB01Camp:nAt,7],;
						aCamp[oLB01Camp:nAt,8],;
						aCamp[oLB01Camp:nAt,9],;
						aCamp[oLB01Camp:nAt,10],;
						aCamp[oLB01Camp:nAt,11],;
						aCamp[oLB01Camp:nAt,12],;
						aCamp[oLB01Camp:nAt,13],;
						aCamp[oLB01Camp:nAt,14],;
						aCamp[oLB01Camp:nAt,15],;
						aCamp[oLB01Camp:nAt,16],;
						aCamp[oLB01Camp:nAt,17],;
						aCamp[oLB01Camp:nAt,18],;
						aCamp[oLB01Camp:nAt,19],;
						aCamp[oLB01Camp:nAt,20];
						}}
oLB01Camp:nAt := 1
oLB01Camp:Default()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Script ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nBottom*.55),nLeft	ListBox oLB02Camp Fields;
	Header	STR0082,; // 01 - Script 
			STR0065,; // 02 - Descricao 
			STR0083,; // 03 - Tempo 
			STR0044,; // 04 - Tipo  
			STR0084,; // 05 - Formato 
			STR0085,; // 06 - ArmResp 
			STR0086,; // 07 - ScorMin 
			STR0087,; // 08 - ProcMin 
			STR0088,; // 09 - ScorMax 
			STR0089;  // 10 - ProcMax 
	Size nRight,(nBottom*.5) NoScroll Of oExplorer:GetPanel(nPanel) Pixel
	
oLB02Camp:SetArray(aCabeca)
oLB02Camp:bLine:={||{	aCabeca[oLB02Camp:nAt,1],;
						aCabeca[oLB02Camp:nAt,2],;
						aCabeca[oLB02Camp:nAt,3],;
						aCabeca[oLB02Camp:nAt,4],;
						aCabeca[oLB02Camp:nAt,5],;
						aCabeca[oLB02Camp:nAt,6],;
						aCabeca[oLB02Camp:nAt,7],;
						aCabeca[oLB02Camp:nAt,8],;
						aCabeca[oLB02Camp:nAt,9],;
						aCabeca[oLB02Camp:nAt,10];
						}}
oLB02Camp:nAt := 1
oLB02Camp:Default()

oLB01Camp:bChange := {||	aCabeca := TKCListBox("SUZ", aEmpCont, nPanel, {Eval(oLB01Camp:bLine)[1]}),;
oLB02Camp:SetArray(aCabeca),;
oLB02Camp:bLine:={||{	aCabeca[oLB02Camp:nAt,1],;
						aCabeca[oLB02Camp:nAt,2],;
						aCabeca[oLB02Camp:nAt,3],;
						aCabeca[oLB02Camp:nAt,4],;
						aCabeca[oLB02Camp:nAt,5],;
						aCabeca[oLB02Camp:nAt,6],;
						aCabeca[oLB02Camp:nAt,7],;
						aCabeca[oLB02Camp:nAt,8],;
						aCabeca[oLB02Camp:nAt,9],;
						aCabeca[oLB02Camp:nAt,10]}},;
						oLB02Camp:nAt := 1,;
						oLB02Camp:Refresh();
						}

oLB02Camp:Default()
RestArea(aArea)

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC03Camp   ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Análise Scripts de campanhaº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TKC03Camp(oExplorer, nPanel, aEmpCont)

Local aArea    	:= GetArea()                                                // Salva a area atual
Local nTop      := 05														// Coordenadas da tela
Local nLeft     := 05
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local oLB01Camp																// Browser da campanha
Local aCamp      := {}														// Campanhas
Local oLB02Camp																// Browser do script
Local aCabeca    := {}														// Scripts da capanha
Local oTreeScript                                                           // TREE

aCamp := TKCListBox("ACI", aEmpCont, nPanel)
If len(aCamp) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
	"",;
	STR0063,; //"	01} ACI - Movimentos de campanhas"
	STR0081,; //"	02} SUZ - Script da campanha"
	STR0117,; //"	03} SUW - Relacionamento de Script com a Campanha"
	STR0118; //"	04} SUP - Itens do script dinamico"
	})
	Return(Nil)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox da Campanha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nTop,nLeft	ListBox oLB01Camp Fields;
	Header	STR0045,; // 01 - Campanha
			STR0065,; // 02 - Descricao
			STR0066,; // 03 - Objetivo
			STR0067,; // 04 - Inicio
			STR0068,; // 05 - Fim
			STR0044,; // 06 - Tipo
			STR0030,; // 07 - Atendimento
			STR0069,; // 08 - Publico
			STR0065,; // 09 - Descricao
			STR0070,; // 10 - Responsavel 
			STR0071,; // 11 - Coordenador 
			STR0072,; // 12 - Departamento 
			STR0073,; // 13 - Meta Camp. 
			STR0074,; // 14 - Meta Oper. 
			STR0075,; // 15 - Custo 
			STR0076,; // 16 - ROI 
			STR0077,; // 17 - % ROI 
			STR0078,; // 18 - Leads Prev. 
			STR0079,; // 19 - % Sucesso 
			STR0080;  // 20 - % Fracasso 
	Size nRight,(nBottom*.25) NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB01Camp:SetArray(aCamp)
oLB01Camp:bLine:={||{	aCamp[oLB01Camp:nAt,1],;
						aCamp[oLB01Camp:nAt,2],;
						aCamp[oLB01Camp:nAt,3],;
						aCamp[oLB01Camp:nAt,4],;
						aCamp[oLB01Camp:nAt,5],;
						aCamp[oLB01Camp:nAt,6],;
						aCamp[oLB01Camp:nAt,7],;
						aCamp[oLB01Camp:nAt,8],;
						aCamp[oLB01Camp:nAt,9],;
						aCamp[oLB01Camp:nAt,10],;
						aCamp[oLB01Camp:nAt,11],;
						aCamp[oLB01Camp:nAt,12],;
						aCamp[oLB01Camp:nAt,13],;
						aCamp[oLB01Camp:nAt,14],;
						aCamp[oLB01Camp:nAt,15],;
						aCamp[oLB01Camp:nAt,16],;
						aCamp[oLB01Camp:nAt,17],;
						aCamp[oLB01Camp:nAt,18],;
						aCamp[oLB01Camp:nAt,19],;
						aCamp[oLB01Camp:nAt,20];
						}}
oLB01Camp:nAt := 1
oLB01Camp:Default()

oLB01Camp:bChange := {||	aCabeca := TKCListBox("SUZ", aEmpCont, nPanel, {Eval(oLB01Camp:bLine)[1]}),;
oLB02Camp:SetArray(aCabeca),;
oLB02Camp:bLine:={||{	aCabeca[oLB02Camp:nAt,1],;
						aCabeca[oLB02Camp:nAt,2],;
						aCabeca[oLB02Camp:nAt,3],;
						aCabeca[oLB02Camp:nAt,4],;
						aCabeca[oLB02Camp:nAt,5],;
						aCabeca[oLB02Camp:nAt,6],;
						aCabeca[oLB02Camp:nAt,7],;
						aCabeca[oLB02Camp:nAt,8],;
						aCabeca[oLB02Camp:nAt,9],;
						aCabeca[oLB02Camp:nAt,10]}},;
						oLB02Camp:nAt := 1,;
						oLB02Camp:Refresh();
						}

oLB02Camp:Default()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Script ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nBottom*.3),nLeft	ListBox oLB02Camp Fields;
	Header	STR0082,; // 01 - Script 
			STR0065,; // 02 - Descricao
			STR0083,; // 03 - Tempo
			STR0044,; // 04 - Tipo
			STR0084,; // 05 - Formato
			STR0085,; // 06 - ArmResp 
			STR0086,; // 07 - ScorMin 
			STR0087,; // 08 - ProcMin 
			STR0088,; // 09 - ScorMax 
			STR0089;  // 10 - ProcMax 
	Size nRight,(nBottom*.25) NoScroll Of oExplorer:GetPanel(nPanel) Pixel

oLB02Camp:SetArray(aCabeca)
oLB02Camp:bLine:={||{	aCabeca[oLB02Camp:nAt,1],;
						aCabeca[oLB02Camp:nAt,2],;
						aCabeca[oLB02Camp:nAt,3],;
						aCabeca[oLB02Camp:nAt,4],;
						aCabeca[oLB02Camp:nAt,5],;
						aCabeca[oLB02Camp:nAt,6],;
						aCabeca[oLB02Camp:nAt,7],;
						aCabeca[oLB02Camp:nAt,8],;
						aCabeca[oLB02Camp:nAt,9],;
						aCabeca[oLB02Camp:nAt,10];
						}}
oLB02Camp:nAt := 1
oLB02Camp:Default()
oLB02Camp:bChange := {||	TKC010Brow( "SUP", "S", Eval(oLB02Camp:bLine)[1], oTreeScript ),;
							oTreeScript:Refresh()	}

oTreeScript := DbTree():New((nBottom*.6),nLeft,nBottom,nRight+5, oExplorer:GetPanel(nPanel),,,.T.)

RestArea(aArea)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn14  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Empresa que contem os dadosº±±
±±º          ³cadastrais da empresa anteriormente selecionada.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±º          ³        ³      ³                                              º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn14(oExplorer, nPanel, aEmpCont)

Local aArea    	:= GetArea()                                            // Salva a area atual 
Local nTop     	:= 02													// Coordenadas da tela
Local nLeft    	:= 02
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local aCoord   	:= {}													// Coordenadas da criacao do enchoice MSMGET

Aadd(aCoord, { nTop, nLeft, nBottom, nRight } )
DbSelectArea(aEmpCont[9][3])
MsMGet():New(aEmpCont[9][3],RecNo(),2,,,,,aCoord[1],,3,,,,oExplorer:GetPanel(nPanel),,,,,,.T.)

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC010Pn15  ºAutor  ³Armando M. Tessaroliº Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta todo o conteudo do painel de Televendas                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Perfil do Contato                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcelo K.³16/11/04³8.11  ³-Revisao do fonte:Sintaxe,Documentacao,Logica º±±
±±ºCleber M. ³17/01/07³115805³-Adequacao para montagem do aCols e aHeader 	º±±
±±º          ³        ³9.12  ³pela FillGetDados (Walk-thru)               	º±±
±±º          ³        ³      ³                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TKC010Pn15(oExplorer, nPanel, aEmpCont)

Local aArea		:= GetArea()                                            // Salva a area atual
Local nTop      := 0													// Coordenadas da tela
Local nLeft     := 0
Local nBottom	:= Int((oExplorer:aPanel[nPanel]:nHeight * .95) / 2)
Local nRight	:= Int((oExplorer:aPanel[nPanel]:nWidth * .98) / 2)
Local aCoord    := {}													// Array com as coordenadas
Local oLB01Pn17															// Listbox do Cabecalho - SUA	
Local aCabeca   := {}													// Array com os registros do SUA - Cabecalho do atendimento de televendas
Local oGraphic															// Grafico dessa consulta
Local nSerie															// Serie do grafico
Local aSerie    := {}													// Array com as series
Local oFolder															// Folder	
Local nRec      := SUA->(RecNo())										// Flag com o recno do SUA
Local oEnchoice															// Enchoice com o SUA
Local oGetDados															// Getdados com o SUB (itens do atendimento televendas)		
Local nPosHeader														// Contador do aheader
Local oMercadoria														// Objeto GET Total da mercadoria
Local nMercadoria:= 0													// Total da mercadoria
Local oAcrescimo        												// Objeto GET Total do acrescimo
Local nAcrescimo:= 0	                                                // Variavel com o Total do acrescimo 
Local oDespesa															// Objeto GET Total da despesa
Local nDespesa  := 0													// Variavel com o Total da despesa
Local oDesconto															// Objeto GET Total do desconto	
Local nDesconto := 0                                                    // Variavel com o Total do desconto                    
Local oFrete															// Objeto GET Total do frete
Local nFrete    := 0                                                    // Variavel com o Total do frete                 
Local oTotal															// Objeto GET Total do atendimento
Local nTotal    := 0													// Variavel com o Total do atendimento
Local nI 		:= 0 													// Objeto GET Contador auxilar
Local cFilAtu	:= cFilAnt												// Filial atual do sistema
Local lSUAExc	:= (X2ModAcess("SUA") == "E")							// Indica se o SUD esta como exclusivo

aCabeca := TKCListBox("SUA", aEmpCont, nPanel)

If Len(aCabeca) == 0
	TKC010SD(oExplorer, nPanel, {	STR0027,; //"Para que as informações deste folder sejam mostradas, são utilizadas as tabelas:"
	"",;
	STR0090,; //"	01} SUA - Cabeçalho do atendimento televendas"
	STR0091; //"	02) SUB - Produtos do atendimento do televendas"
	})
	Return(Nil)
Else
	nPosHeader := Ascan(aAllHeader, {|x| x[1] == "SUB"})
	If nPosHeader > 0
		aHeader := aClone(aAllHeader[nPosHeader][2])
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a montagem do aHeader e aCols pela FillGetDados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSUAExc .AND. cFilAnt <> aCabeca[1][14]
			cFilAnt := aCabeca[1][14]
		EndIf
		TkMontaItens( "SUB", aCabeca[1][1], "V" )
		cFilAnt := cFilAtu	
		Aadd(aAllHeader, {"SUB", aHeader})
	EndIf
	
EndIf

Pergunte(cPerg,.F.)	// posiciona no grupo de perguntas

If Empty(Mv_Par04)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O departamento de tecnologia alterou a classe de grafico do   ³
	//³remote, em funcao disso limitou tb a quantidade de graficos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TKC010SD(oExplorer, nPanel, {	STR0001,; // Falta definir o parametro para o tipo de grafico deste painel de informacoes."
									STR0002,; // Os Tipos de Gráficos disponiveis sao:"
									STR0003,; //  	01) GRP_LINE		Codigo GRF01"
									STR0004,; //  	02) GRP_AREA		Codigo GRF02"
									STR0005,; //  	03) GRP_POINT		Codigo GRF03"
									STR0006,; //  	04) GRP_BAR			Codigo GRF04"
									STR0012,; //  	10) GRP_PIE			Codigo GRF10"
									})
	Return(Nil)
Endif

oFolder := TFolder():New(nTop,nLeft,{STR0092,STR0093},{},oExplorer:GetPanel(nPanel),,,,.T.,.F.,nRight,nBottom) //"Sintetico"###"Venda"

If FindFunction("TK010isPerfil") .AND. TK010isPerfil()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie para criar varias series ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := Val( Mv_Par04 )
	
	Aadd(aSerie, {nSerie, 0, STR0020, 12632256} )	// CLR_HGRAY 	// Televendas 
	Aadd(aSerie, {nSerie, 0, STR0094, 16711680} )	// CLR_HBLUE 	// Orcamento 
	Aadd(aSerie, {nSerie, 0, STR0095, 16711935} )	// CLR_HMAGENTA // Faturado 
	Aadd(aSerie, {nSerie, 0, STR0030, 65280} )	// CLR_HGREEN 	// Atendimento 
	Aadd(aSerie, {nSerie, 0, STR0096, 65535} )	// CLR_YELLOW 	// Cancelado  
	Aadd(aSerie, {nSerie, 0, STR0097, 255} )		// CLR_RED 		// SigaLoja 
	Aadd(aSerie, {nSerie, 0, STR0098, 16777215} )	// CLR_WHITE 	// Bonus 
	
	aSerie := TKC010VP17(aSerie, aEmpCont)			// Carrega os valores nas series criadas para o grafico
	
	TkC010Grap(@oGraphic,05,05,nRight-10,(nBottom * .5)-10,oFolder:aDialogs[1],aSerie)
Else
	@ nTop+5,nLeft+5 MSGRAPHIC oGraphic SIZE nRight-10,(nBottom * .5)-5 OF oFolder:aDialogs[1]
	oGraphic:SetMargins( 5, 5, 5, 5 )
	oGraphic:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphic:SetTitle( "" , "" , CLR_BLACK , A_LEFTJUST , GRP_TITLE )
	oGraphic:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_VALUES, GRP_FOOT )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Substituir este set pela variavel nSerie ao adicionar o aSerie para criar varias series ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSerie := oGraphic:CreateSerie( Val( Mv_Par04 ) )
	
	Aadd(aSerie, {nSerie, 0, STR0020, 12632256} )	// CLR_HGRAY 	// Televendas 
	Aadd(aSerie, {nSerie, 0, STR0094, 16711680} )	// CLR_HBLUE 	// Orcamento 
	Aadd(aSerie, {nSerie, 0, STR0095, 16711935} )	// CLR_HMAGENTA // Faturado 
	Aadd(aSerie, {nSerie, 0, STR0030, 65280} )		// CLR_HGREEN 	// Atendimento 
	Aadd(aSerie, {nSerie, 0, STR0096, 65535} )		// CLR_YELLOW 	// Cancelado  
	Aadd(aSerie, {nSerie, 0, STR0097, 255} )		// CLR_RED 		// SigaLoja 
	Aadd(aSerie, {nSerie, 0, STR0098, 16777215} )	// CLR_WHITE 	// Bonus 
	
	aSerie := TKC010VP17(aSerie, aEmpCont)			// Carrega os valores nas series criadas para o grafico
	
	For nI := 1 TO LEN(aSerie)
		oGraphic:Add(aSerie[nI][1], aSerie[nI][2], aSerie[nI][3], aSerie[nI][4])
	Next nI	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ (nBottom*.52),nLeft+5	ListBox oLB01Pn17 Fields;
	Header	STR0119,;// 01 - Filial
			STR0038,; // 02 - Codigo 
			STR0040,; // 03 - Operador 
			STR0099,; // 04 - Tabela 
			STR0042,; // 05 - Operacao 
			STR0041,; // 06 - Midia 
			STR0100,; // 07 - Vendedor 
			STR0101,; // 08 - Emissao 
			STR0045,; // 09 - Campanha 
			STR0102,; // 10 - Ocorrencia 
			STR0103,; // 11 - Cond. Pagamento 
			STR0104,; // 12 - Form. Pagamento 
			STR0043,; // 13 - Status 
			STR0105;  // 14 - Transportadora 
	Size nRight-10,(nBottom*.5)-25 NoScroll Of oFolder:aDialogs[1] Pixel

oLB01Pn17:Cargo := "TELEVENDAS"
oLB01Pn17:SetArray(aCabeca)
oLB01Pn17:bLine:={||{	aCabeca[oLB01Pn17:nAt,14],;
						aCabeca[oLB01Pn17:nAt,1],;
						aCabeca[oLB01Pn17:nAt,2],;
						aCabeca[oLB01Pn17:nAt,3],;
						aCabeca[oLB01Pn17:nAt,4],;
						aCabeca[oLB01Pn17:nAt,5],;
						aCabeca[oLB01Pn17:nAt,6],;
						aCabeca[oLB01Pn17:nAt,7],;
						aCabeca[oLB01Pn17:nAt,8],;
						aCabeca[oLB01Pn17:nAt,9],;
						aCabeca[oLB01Pn17:nAt,10],;
						aCabeca[oLB01Pn17:nAt,11],;
						aCabeca[oLB01Pn17:nAt,12],;
						aCabeca[oLB01Pn17:nAt,13]}}
oLB01Pn17:nAt := 1
oLB01Pn17:Default()

oLB01Pn17:bChange := {||	If((lSUAExc .AND. cFilAnt <> Eval(oLB01Pn17:bLine)[1]),(cFilAnt := Eval(oLB01Pn17:bLine)[1]),.T.),;
							nRec := TKC010Brow( "SUA", "E", Eval(oLB01Pn17:bLine)[2] ),;
							oEnchoice:Refresh(),;
							SUA->(DbGoTo(nRec)),;
							nMercadoria:= SUA->UA_VALMERC,;
							oMercadoria:Refresh(),;
							nAcrescimo:= SUA->UA_ACRECND,;
							oAcrescimo:Refresh(),;
							nDespesa:= SUA->UA_DESPESA,;
							oDespesa:Refresh(),;
							nDesconto:= SUA->UA_DESCONT,;
							oDesconto:Refresh(),;
							nFrete:= SUA->UA_FRETE,;
							oFrete:Refresh(),;
							nTotal:= SUA->UA_VLRLIQ,;
							oTotal:Refresh(),;
							nPosHeader := Ascan(aAllHeader, {|x| x[1] == "SUB"}),;
							aHeader := If(nPosHeader==0,{},aClone(aAllHeader[Ascan(aAllHeader, {|x| x[1] == "SUB"})][2])),;
							TkMontaItens( "SUB", Eval(oLB01Pn17:bLine)[2], "V" ),;
							oGetDados:oBrowse:Refresh(),;
							cFilAnt := cFilAtu	}
						
If Type("aDados") == "A"
	aDados[3] := aCabeca
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um Enchoice tipo MsMGet Read Only do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCoord, { nTop+5, nLeft+5, nBottom*.355, nRight-5 } )

If lSUAExc .AND. cFilAnt <> aCabeca[1][14]
	cFilAnt := aCabeca[1][14]
EndIf

nRec := TKC010Brow( "SUA", "E", aCabeca[1][1] )
oEnchoice := MsMGet():New("SUA",nRec,2,,,,,aCoord[1],,3,,,,oFolder:aDialogs[2],,,,,,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um browser tipo MSGetDados Read Only dos itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetDados := MSGetDados():New((nBottom*.37),nLeft+5,(nBottom*.65),nRight-6,2,"","","",.T.,,,.F.,,,,,,oFolder:aDialogs[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria dois folders com os inpostos e valores totais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFdImp := TFolder():New(nBottom*.66,nLeft+5,{STR0106,STR0107},{},oFolder:aDialogs[2],,,,.T.,.F.,nRight-10,nBottom*.26) //"Totais"###"Impostos"

@ nBottom*.018,nRight*.0123 SAY STR0108 OF oFdImp:aDialogs[1] PIXEL SIZE 55,9 //"Valor Mercadoria"
@ nBottom*.018,nRight*.16 MSGET oMercadoria VAR nMercadoria Picture PesqPict("SUA","UA_VALMERC") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9

@ nBottom*.068,nRight*.0123 SAY STR0109 OF oFdImp:aDialogs[1] PIXEL SIZE 58,9 //"Acrescimo"
@ nBottom*.068,nRight*.16 MSGET oAcrescimo VAR nAcrescimo Picture PesqPict("SUA","UA_ACRECND") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9

@ nBottom*.118,nRight*.0123 SAY STR0110 OF oFdImp:aDialogs[1] PIXEL SIZE 50,9 //"Despesas"
@ nBottom*.118,nRight*.16 MSGET oDespesa VAR nDespesa Picture PesqPict("SUA","UA_DESPESA") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9

@ nBottom*.018,nRight*.5123 SAY STR0111 OF oFdImp:aDialogs[1] PIXEL SIZE 49,9 //"Descontos"
@ nBottom*.018,nRight*.66 MSGET oDesconto VAR nDesconto Picture PesqPict("SUA","UA_DESCONT") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9

@ nBottom*.068,nRight*.5123 SAY STR0112 OF oFdImp:aDialogs[1] PIXEL SIZE 45,9 //"Valor do Frete"
@ nBottom*.068,nRight*.66 MSGET oFrete VAR nFrete Picture PesqPict("SUA","UA_FRETE") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9

@ nBottom*.118,nRight*.5123 SAY STR0113 OF oFdImp:aDialogs[1] PIXEL SIZE 58,9 COLOR CLR_RED //"Total do Pedido"
@ nBottom*.118,nRight*.66 MSGET oTotal VAR nTotal Picture PesqPict("SUA","UA_VLRLIQ") OF oFdImp:aDialogs[1] PIXEL When .F. SIZE 70 ,9 COLOR CLR_RED

MaFisRodape(1,oFdImp:aDialogs[2],,{nBottom*.018,nRight*.0123,nRight-20,nBottom*.15},,.F.)

cFilAnt := cFilAtu

Eval(oLB01Pn17:bChange)
oEnchoice:Refresh()
RestArea(aArea)

Return(Nil)


/*                                                          
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³TkCargaTmk   ³ Autor ³ Luis Marcelo Kotaki ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega os items gravados de cada ligacao selecionada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³Perfil do Contato													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TkC10CargaTmk(	oGetHist	,cCodLig	,cObsMemo	,;
						oObsMemo	,cEnceMemo	,oEnceMemo	,;
						cCancMemo	,oCancMemo)

Local aFirst[1][Len(aHeader)+1]		// Inicializa o array do aHeader
Local aArea 	:= GetArea()		// Salva a area atual

aCols := aClone(aFirst)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o acols com os itens da ligacao selecionada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TkMontaItens("SUD",cCodLig,"M")

oGetHist:oBrowse:Refresh()

DbSelectarea("SUC")
DbSetorder(1)
If DbSeek(xFilial("SUC")+cCodLig)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrego a observa‡„o da liga‡„o 							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cObsMemo:= ""
	cObsMemo:= MSMM(SUC->UC_CODOBS,TamSx3("UC_OBS")[1])
	oObsMemo:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o motivo do encerramento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cEnceMemo:= ""
	cEnceMemo:= MSMM(SUC->UC_CODMOT,TamSx3("UC_OBSMOT")[1])
	oEnceMemo:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o motivo do cancelamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCancMemo:= ""
	cCancMemo:= MSMM(SUC->UC_CODCANC,TamSx3("UC_OBSCANC")[1])
	oCancMemo:Refresh()
Endif	

RestArea(aArea)

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10ScrDm

Consulta Scripts Dinâmicos.

@sample 	Tkc10ScrDm(oDlg)

@param		ExpO1 Objeto do tipo Janela. 

@return	ExpL Verdadeiro 

@author	Anderson Silva
@since		03/07/2013
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tkc10ScrDm(oDlg,cEntidade,cChave,cCodCont)

Local oFWLayer     	:= Nil												// Layer da tela
Local oBrowse		:= Nil												// Browse da lista de scripts executados
Local aScripts		:= Tkc10RtScr(cEntidade,cChave,cCodCont)			// Array dos scripts executados
Local aSize			:= {}												// Array com as dimensoes da tela
Local oDlgIdScr		:= Nil												// Dialog do grid de scripts executados
Local oDlgIdScrR	:= Nil												// Dialog das perguntas e respostas do script executado
Local oDlgIdGraf	:= Nil												// Dialog do gráfico de score
Local oColumns	   	:= Nil												// Colunas do grid de scripts executados
Local oTSEditor		:= Nil												// Objeto editor de texto das perguntas e resposta do script
Local aSerie 		:= {}												// Array com as series do grafico
Local oGraphic 		:= Nil												// Objeto grafico
Local oPnlSair		:= Nil												// Panel do botão sair
Local oBtnSair		:= Nil												// Botão sair
Local nX			:= 0												// Variavel de incremento 

Default oDlg 			:= Nil	
Default cEntidade		:= ""
Default cChave			:= ""
Default cCodCont		:= ""

/*Instancia a dialog dentro do define*/
If oDlg == Nil
	aSize := FWGetDialogSize( oMainWnd ) 
	DEFINE DIALOG oDlg TITLE STR0120 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL // "Scripts de Atendimento"
EndIf

oFWLayer := FWLayer():New()
oFWLayer:Init(oDlg,.F.)

/*Cria o grid dos Scripts Executados*/
oFWLayer:AddLine("LINETOP",50,.T.)
oFWLayer:AddCollumn("SCRIPTS",100,.T.,"LINETOP")
oDlgIdScr := oFWLayer:getColPanel("SCRIPTS","LINETOP")

DEFINE FWFORMBROWSE oBrowse DATA ARRAY ARRAY aScripts DESCRIPTION STR0121 LINE BEGIN 1 CHANGE {|| IIF(ValType(oTSEditor) == "O",oTSEditor:Load(aScripts[oBrowse:At()][16]),Nil) }OF oDlgIdScr // "Scripts Dinâmicos"

	/*Adiciona colunas da tabela dos indicadores de conversao*/
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][1] }") TITLE STR0122 SIZE 6	OF oBrowse  	// "Cod.Script"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][2] }") TITLE STR0123 SIZE 30	OF oBrowse   	// "Descrição"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][3] }") TITLE STR0124 SIZE 8 	OF oBrowse     // "Dt.Exec"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][4] }") TITLE STR0125 SIZE 5 	OF oBrowse 	// "Score"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][5]}")  TITLE STR0126 SIZE 6 	OF oBrowse 	// "Cod.Camp"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][6]}")  TITLE STR0127 SIZE 30	OF oBrowse		// "Descrição"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][7]}")  TITLE STR0128 SIZE 6 	OF oBrowse		// "Cod.Atend"
	ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][9]}")  TITLE STR0129 SIZE 10	OF oBrowse  	// "Tipo Atend"
	
	If Empty(cCodCont) .AND. ( !Empty(cEntidade) .AND. !Empty(cChave) )
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][10]}")  TITLE STR0130 SIZE 6  OF oBrowse	//	"Contato"
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][11]}")  TITLE STR0131 SIZE 10 OF oBrowse	// "Nome"
	EndIf
	
	If !Empty(cCodCont) .AND. ( Empty(cEntidade) .AND. Empty(cChave) )
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][12]}")  TITLE STR0132 SIZE 6 OF oBrowse			// "Entidade"
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][13]}")  TITLE STR0133 SIZE 6 OF oBrowse			// "Cod. Entidade"
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][14]}")  TITLE STR0134 SIZE 6 OF oBrowse			// "Loja"
		ADD COLUMN oColumns DATA &("{ || aScripts[oBrowse:At()][15]}")  TITLE STR0135 SIZE 6 OF oBrowse			// "Nome Entidade" 
	EndIf
	
	oBrowse:AddButton(STR0136,{|| IIF(!Empty(aScripts[oBrowse:At()][7]),Tkc10VAtd(aScripts[oBrowse:At()][7],aScripts[oBrowse:At()][8]),Nil) },,,,.F.,2) // "Atendimento"
	oBrowse:AddButton(STR0137,{|| IIF(!Empty(aScripts[oBrowse:At()][5]),Tkc10VCamp(aScripts[oBrowse:At()][5]),Nil) },,,,.F.,2) 	 						 // "Campanha"
	
	If Empty(cCodCont) .AND. ( !Empty(cEntidade) .AND. !Empty(cChave) )
		oBrowse:AddButton(STR0130,{|| IIF(!Empty(aScripts[oBrowse:At()][5]),Tkc10VCont(aScripts[oBrowse:At()][10]),Nil)},,,,.F.,2)	// "Contato"
	EndIf
	
ACTIVATE FWFORMBROWSE oBrowse

/*Cria dialog perguntas e respostas*/
oFWLayer:AddLine("LINECENTER",46,.T.)
oFWLayer:AddCollumn("SCR_PERXRES",50,.F.,"LINECENTER")
oFWLayer:AddWindow("SCR_PERXRES","oDlgIdSrcR",STR0138,100,.F.,.F.,,"LINECENTER")	// "Perguntas x Respostas"
oDlgIdSrcR := oFWLayer:getWinPanel("SCR_PERXRES","oDlgIdSrcR" ,"LINECENTER" )

oTSEditor := TSimpleEditor():New(0,0,oDlgIdSrcR,0,0,/*cText*/,.F.)
oTSEditor:Align := CONTROL_ALIGN_ALLCLIENT		
oTSEditor:Load(aScripts[oBrowse:At()][16]) //Carrega o script na criação do componente.

oFwLayer:SetColSplit("SCR_PERXRES",CONTROL_ALIGN_RIGHT,"LINECENTER",{|| IIF(ValType(oGraphic)=="O",(FreeObj(oGraphic),;
TkC010Grap(@oGraphic,0,0,(oDlgIdGraf:nRight/2),(oDlgIdGraf:nBottom/2)-15,oDlgIdGraf,aSerie)),Nil)})

/*Cria dialog gráfico*/
oFWLayer:AddCollumn("GRAFICO",51,.F.,"LINECENTER")
oFWLayer:AddWindow("GRAFICO","oDlgIdGraf",STR0125,100,.F.,.F.,,"LINECENTER")	// "Score"
oDlgIdGraf := oFWLayer:getWinPanel("GRAFICO","oDlgIdGraf" ,"LINECENTER" )

/*Adiciona as series do grafico*/
For nX:=1 to Len(aScripts)
	Aadd(aSerie, {Val(MV_PAR03), aScripts[nX,4], Capital(aScripts[nX,2])  } ) 
Next	

/*Função para gerar grafico*/		
TkC010Grap(@oGraphic,0,0,(oDlgIdGraf:nRight/2),(oDlgIdGraf:nBottom/2)-15,oDlgIdGraf,aSerie)
	
If Valtype(oDlg) == "O" .AND. oDlg:ClassName() == "TDIALOG" 
	/*Reservado para botao sair*/
	oFWLayer:AddLine("LINEBOTTOM",4,.T.)
	oFWLayer:AddCollumn("SAIRTKC010",100,.T.,"LINEBOTTOM")
	oPnlSair := oFWLayer:GetColPanel("SAIRTKC010","LINEBOTTOM")
	@001,(oPnlSair:nWidth/2)-43 BUTTON oBtnSair PROMPT STR0139 SIZE 040, 012 OF oPnlSair ACTION oDlg:End() PIXEL //"Sair"
	
	ACTIVATE DIALOG oDlg CENTERED
EndIf

Return( .T. )

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10RtScr

Monta array dos scripts executados.

@sample		Tkc10RtScr()

@param			cEntidade	- Código da entidade
				cChave		- Codigo da entidade + codigo da loja
				cCodCont	- Código do contato						

@return		Array dos scrits executados

@author		Aline Kokumai
@since			03/07/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Static Function Tkc10RtScr(cEntidade,cChave,cCodCont)  

Local cQuery		:= ""														//Query dos scrits executados
Local cAlias		:= GetNextAlias()											//Alias atual
Local aScripts		:= {}														//Array dos scrits executados
Local nTotScr		:= 0														//Total do score
Local aCampos		:=	{{"SA1","A1_COD","A1_LOJA","A1_NOME"},; 				//Array auxiliar para bucar dados (posicione)
						 {"ACH","ACH_CODIGO","ACH_LOJA","ACH_RAZAO"},;
						 {"SUS","US_COD","US_LOJA","US_NOME"}}
Local nPosEnt		:= 0														//Auxiliar para posicionar no array aCampos
Local cCodEnt		:= ""														//Codigo da entidade para buscar dados (posicione)
Local cLojaEnt		:= ""														//Loja da entidade para buscar dados (posicione)
Local lEntidade   	:= .F.														//Logica para condicao de busca contato ou empresa 

Default cEntidade	:= ""
Default cChave		:= ""
Default cCodCont	:= ""

#IFDEF TOP 

	/*Executa query para buscar scripts executados*/
	cQuery :=	"SELECT SUZ.UZ_CODSCRI SCRIPT "
	cQuery +=	"	  ,SUZ.UZ_DESC DESCSCR "		
	cQuery +=	"	  ,ACI.ACI_DATA DTEXEC "
	cQuery +=	"	  ,(SELECT SUM(SUK.UK_SCORE) FROM "+RetSqlName("SUK")+ " SUK WHERE SUK.UK_FILIAL='"+xFilial("SUK")+"' AND SUK.UK_CODIGO=ACI.ACI_CODIGO AND SUK.D_E_L_E_T_ <> '*' ) SCORE "
	cQuery +=	"	  ,SUO.UO_CODCAMP	 CODCAMP "
	cQuery +=	"	  ,SUO.UO_DESC	 DESCAMP "
	cQuery +=	"	  ,ACI.ACI_ATEND	 ATDTMK "
	cQuery +=	"	  ,ACI.ACI_CODCON	 CODCONT "
	cQuery +=	"	  ,SU5.U5_CONTAT	 NOMCONT "
	cQuery +=	"	  ,ACI.ACI_ENTIDA	 ENTIDA "
	cQuery +=	"	  ,ACI.ACI_CHAVE	 CHAVE " 
	cQuery +=	"	  ,ACI.ACI_ROTINA	 ROTINA "
	cQuery +=	"	  ,ACI.ACI_CODIGO	 CODIGO " 
	cQuery +=	"FROM "+RetSqlName("ACI")+" ACI "			
	cQuery +=	"INNER JOIN "+ RetSqlName("SUZ")+" SUZ ON SUZ.UZ_FILIAL='"+xFilial("SUZ")+"' AND SUZ.UZ_CODSCRI=ACI.ACI_CODSCR AND SUZ.D_E_L_E_T_ <> '*' "
	cQuery +=	"INNER JOIN "+ RetSqlName("SUO")+" SUO ON SUO.UO_FILIAL='"+xFilial("SUO")+"' AND SUO.UO_CODCAMP=ACI.ACI_CODCAM AND SUO.D_E_L_E_T_ <> '*' "
	cQuery +=	"INNER JOIN "+ RetSqlName("SU5")+" SU5 ON SU5.U5_FILIAL='"+xFilial("SU5")+"' AND SU5.U5_CODCONT=ACI.ACI_CODCON AND SU5.D_E_L_E_T_ <> '*' "
	cQuery +=	"WHERE ACI.ACI_FILIAL='"+xFilial("ACI")+"' AND ACI.D_E_L_E_T_<>'*'"
	
	If !Empty(cEntidade) .AND. !Empty(cChave) .OR. !Empty(cCodCont)
		
		/*Adiciona colunas do contato caso seja o perfil do cliente*/
		If !Empty(cEntidade) .AND. !Empty(cChave)
			cQuery +=  "AND ACI.ACI_ENTIDA='"+ cEntidade +"' "
			cQuery +=  "AND ACI.ACI_CHAVE='"+  cChave +"' "
		EndIf
		
		If !Empty(cCodCont)
			cQuery +=  "AND ACI.ACI_CODCON='"+cCodCont+"' "
		EndIf
	Else
		/*Força retorno do vazio.*/
		cQuery += "AND 1 > 2"
	EndIf	

	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
		/*Alimenta array com resultado da query*/
		While (cAlias)->(!Eof())
			nPosEnt 	:= aScan(aCampos,{|x| x[1]==(cAlias)->ENTIDA}) //Retorna a linha do aCampos

			If nPosEnt > 0

				cCodEnt 	:= SubStr((cAlias)->CHAVE,1,TamSX3(aCampos[nPosEnt,2])[1])											//Codigo da entidade
				cLojaEnt 	:= SubStr((cAlias)->CHAVE,TamSX3(aCampos[nPosEnt,2])[1]+1,TamSX3(aCampos[nPosEnt,3])[1])		//Loja da entidade
								
				AAdd(aScripts, {(cAlias)->SCRIPT																				,; //Codigo do script
								 AllTrim((cAlias)->DESCSCR)													 					,; //Descrição do script
								 Stod((cAlias)->DTEXEC)																			,; //Data da execução
								 (cAlias)->SCORE																					,; //Score
								 (cAlias)->CODCAMP																				,; //Código da campanha
								 (cAlias)->DESCAMP																				,; //Descrição da campanha
								 (cAlias)->ATDTMK																					,; //Código do atendimento
								 (cAlias)->ROTINA																					,; //Codigo da rotina (1=tlmkt,2=televenda,3=telecobranca,4=teleatendimento)
								 IIF((cAlias)->ROTINA	=="1",STR0140,IIF((cAlias)->ROTINA=="2",STR0141,IIF((cAlias)->ROTINA=="3",STR0142,STR0143))),; //Descrição da rotina ("Telemarketing",televenda,telecobranca,teleatendimento)	
								 (cAlias)->CODCONT																				,; //Código do contato
								 AllTrim((cAlias)->NOMCONT)																		,; //Nome do contato						 						 
								 IIF((cAlias)->ENTIDA=="SA1",STR0144,IIF((cAlias)->ENTIDA=="SUS",STR0145,STR0146))				,; //Descrição da entidade "Cliente"#"Prospect"#"Suspect"
								 cCodEnt 																							,; //Codigo da entidade
								 cLojaEnt																							,; //Loja da entidade
								 Posicione(aCampos[nPosEnt,1],1,xFilial(aCampos[nPosEnt,1])+cCodEnt+cLojaEnt,aCampos[nPosEnt,4])	,; //Nome da entidade
								 Tkc10MScr((cAlias)->CODIGO) }) 																			   //Script de perguntas e respostas
				(cAlias)->(DbSkip()) 
				
			EndIf
			
		EndDo
		
#ELSE //DBF
		
	DbSelectArea("ACI") //Campanhas Executadas
	DbSetOrder(1)
	
	/*Seta condição de acordo com os parametros informados*/
	If !Empty(cEntidade) .AND. !Empty(cChave) .OR. !Empty(cCodCont)
		
		If !Empty(cEntidade) .AND. !Empty(cChave)
			cCondicao := "ACI->ACI_ENTIDA+AllTrim(ACI->ACI_CHAVE) == '"+(cEntidade+cChave)+"'" //Perfil do cliente
			lEntidade := .T.
		EndIf
		
		If !Empty(cCodCont)
			If lEntidade
				cCondicao += " .AND. ACI->ACI_CODCON == '"+(cCodCont)+"'" //Perfil do contato
			Else
				cCondicao += " ACI->ACI_CODCON == '"+(cCodCont)+"'" //Perfil do contato de todas entidades relacionadas
			EndIf	
		EndIf		
		 
	EndIf		 
		
	If ACI->(DbSeek(xFilial("ACI"))) 
		
		While ACI->(!Eof() .AND. ACI->ACI_FILIAL == xFilial("ACI")) 		
			
			If &(cCondicao) 
			
				If(SUK->(dbSeek(xFilial("SUK")+ACI->ACI_CODIGO)))
								
					While SUK->(!Eof() .AND. SUK->UK_CODIGO==ACI->ACI_CODIGO)
						nTotScr+=SUK->UK_SCORE
						SUK->(DbSkip())												
					EndDo
						
					nPosEnt 	:= aScan(aCampos,{|x| x[1]==ACI->ACI_ENTIDA}) //Retorna a linha do aCampos
					
					If nPosEnt > 0
					
						cCodEnt 	:= SubStr(ACI->ACI_CHAVE,1,TamSX3(aCampos[nPosEnt,2])[1])
						cLojaEnt 	:= SubStr(ACI->ACI_CHAVE,TamSX3(aCampos[nPosEnt,2])[1]+1,TamSX3(aCampos[nPosEnt,3])[1])
						 				
						AAdd(aScripts,	{	ACI->ACI_CODSCR																,;//Codigo do script
												Posicione("SUZ",1,xFilial("SUZ")+AllTrim(ACI->ACI_CODSCR),"UZ_DESC")	,;//Descrição do script
												ACI->ACI_DATA																	,;//Data da execução
												nTotScr																		,;//Score
												ACI->ACI_CODCAM																,;//Código da campanha
												Posicione("SUO",1,xFilial("SUO")+AllTrim(ACI->ACI_CODCAM),"UO_DESC")	,;//Descrição da campanha
												ACI->ACI_ATEND																,;//Código do atendimento
												ACI->ACI_ROTINA																,;//Código da rotina (1=tlmkt,2=televenda,3=telecobranca,4=teleatendimento)
												IIF(ACI->ACI_ROTINA=="1",STR0140,IIF(ACI->ACI_ROTINA=="2",STR0141,IIF(ACI->ACI_ROTINA=="3",STR0142,STR0143))),; //Descrição da rotina ("Telemarketing",televenda,telecobranca,teleatendimento)
												ACI->ACI_CODCON																,;//Código do contato
												Posicione("SU5",1,xFilial("SU5")+ACI->ACI_CODCON,"U5_CONTAT")			,;//Nome do contato	
												IIF(ACI->ACI_ENTIDA=="SA1",STR0144,IIF(ACI->ACI_ENTIDA=="SUS",STR0145,STR0146)),;//Descrição da entidade
												cCodEnt																		,;//Codigo da entidade
												cLojaEnt																		,;//Loja da entidade
												Posicione(aCampos[nPosEnt,1],1,xFilial(aCampos[nPosEnt,1])+cCodEnt+cLojaEnt,aCampos[nPosEnt,4]),;//Nome da entidade
												Tkc10MScr(ACI->ACI_CODIGO) })												 //Script de perguntas e respostas																	
					EndIf	
				EndIf
			EndIf
		ACI->(DbSkip())
		EndDo
	EndIf

#ENDIF
	
	/*Alimenta primeira posicao do array com valores vazios*/
	If Len(aScripts) == 0
		aAdd(aScripts,{"","",cTod("//"),0,"","","","","","","","","","","",""})
	EndIf

Return aScripts

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10MScr

Monta texto em html com as perguntas e respostas do script executado na campanha

@sample		Tkc10MScr(cCodExec)

@param			cCodExec: Código de execução da campanha						

@return		html das perguntas e respostas

@author		Aline Kokumai
@since			03/07/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Function Tkc10MScr(cCodExec)

Local cQuery		:= ""					//Query das respostas do script executado
Local cAlias		:= GetNextAlias()		//Alias atual
Local aRespostas	:= {}					//Array perguntasXrepostas
Local nScore		:= 0					//Totalizador do score
local cFlagPerg		:= ""					//Flag indicador da pergunta inserida no texto de retorno
Local cTexto		:= ""					//Texto de retorno das perguntas e respostas
Local aPerg			:= {}					//Array contendo o tipo e descricao da pergunta
Local aResp			:= {}					//Array contendo a descricao da resposta
Local cResposta		:= ""					//Texto com a descricao da resposta
Local nX			:= 0					//Variavel de incremento

				


#IFDEF TOP
/*Executa query para buscar perguntas e resposta do script executado*/
cQuery :=  "SELECT SUK.UK_CODIGO ExecucaoCampanha "+;
			"	 , SUP.UP_TIPOOBJ Tipo "+;
			"	 , SUP.UP_DESC Pergunta "+;
			"	 , CASE "+;
			"			WHEN SUP.UP_TIPOOBJ='3' THEN 'Tkc10ScRep' "+;
			"			ELSE SUP1.UP_DESC "+;
			"		END Resposta"+;
			"	 , SUK.UK_COMPRES Complemento "+;
			"	 , SUP1.UP_SCORE Score "+;
			"	 , ACI.ACI_DATA DataExecucao "+;
			"	 , SUK.UK_CODPERG CODPERG "+;
			"	 , SUK.UK_CODRESP CODRESP "+; 	 
			"FROM "+ RetSqlName("SUK")+" SUK "+; 
			"INNER JOIN "+ RetSqlName("ACI")+" ACI ON ACI.ACI_FILIAL='"+xFilial("ACI")+"' AND ACI.ACI_CODIGO=SUK.UK_CODIGO AND ACI.D_E_L_E_T_ <> '*' "+;
			"LEFT JOIN  "+ RetSqlName("SUP")+" SUP ON SUP.UP_FILIAL='"+xFilial("SUP")+"' AND ACI.ACI_CODSCR=SUP.UP_CODCAMP AND UK_CODPERG=SUP.UP_CARGO AND SUP.D_E_L_E_T_<> '*' "+;
			"LEFT JOIN  "+ RetSqlName("SUP")+" SUP1 ON SUP1.UP_FILIAL='"+xFilial("SUP")+"' AND ACI.ACI_CODSCR=SUP1.UP_CODCAMP AND UK_CODRESP=SUP1.UP_CARGO AND SUP1.D_E_L_E_T_<> '*' "+;
			"WHERE SUK.UK_FILIAL='"+xFilial("SUK")+"' "+;
			"	AND SUK.UK_CODIGO='"+cCodExec+"' "+;
			"	AND SUK.D_E_L_E_T_<>'*' "+;
			"GROUP BY SUK.UK_CODIGO "+;
			"		,SUP.UP_TIPOOBJ "+;
			"		,SUP.UP_DESC "+;
			"		,UK_CODMEMO "+;
			"		,SUP1.UP_DESC "+;
			"		,SUK.UK_COMPRES "+;
			"		,SUP1.UP_SCORE "+;
			"		,ACI.ACI_DATA "+;
			"		,SUP.R_E_C_N_O_"+;
			"		,SUP1.R_E_C_N_O_ "+;
			"		,SUK.UK_CODPERG "+;
			"		,SUK.UK_CODRESP "+;
			"ORDER BY SUP.R_E_C_N_O_,SUP1.R_E_C_N_O_ ASC"		

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	/*Alimenta array com resultado da query*/
	While (cAlias)->(!Eof())
		AAdd(aRespostas,{	(cAlias)->Tipo													,;	//Tipo de pergunta 1=unica escolha, 2=multipla escolha, 3=dissertativa
							(cAlias)->Pergunta												,;	//Descricao da pergunta
							IIF(Empty((cAlias)->Complemento),"",(cAlias)->Complemento)	,;	//Complemento da resposta
							IIF(Alltrim((cAlias)->Resposta)=="Tkc10ScRep",Tkc10ScRep(cCodExec,(cAlias)->CODPERG,(cAlias)->CODRESP),(cAlias)->Resposta),;	//Descricao da resposta
							(cAlias)->Score })													//Score da resposta
		
		(cAlias)->(DbSkip())
	EndDo
	
#ELSE //DBF

	DbSelectArea("SUK")
	DbSetOrder(1)
	
	DbSelectArea("SUP")
	DbSetOrder(2)
	
	nTamMemo := TAMSX3("UK_RESMEMO")[1]

	If SUK->(DbSeek(xFilial("SUK")))  
		
		While SUK->(!Eof())
		
			If (SUK->UK_FILIAL == xFilial("SUK") .AND. SUK->UK_CODIGO == cCodExec) 
		
				aPerg 		:= Tkc10RSUP(ACI->ACI_CODSCR,SUK->UK_CODPERG) //Busca tipo e descricao da pergunta 
				aResp 		:= Tkc10RSUP(ACI->ACI_CODSCR,SUK->UK_CODRESP) //Busca descricao da resposta
				cResposta  := IIF(aPerg[1] == "3",MSMM(SUK->UK_CODMEMO,nTamMemo),aResp[2])	 //Se pergunta dissertativa, busca resposta no memo
				/*Alimenta array com resultado das buscas*/				 				
				AAdd(aRespostas,	{	aPerg[1]					,;	//Tipo de pergunta 1=unica escolha, 2=multipla escolha, 3=dissertativa
										aPerg[2]					,;	//Descricao da pergunta
										AllTrim(SUK->UK_COMPRES),;	//Complemento da resposta
										cResposta					,;	//Complemento da resposta
										SUK->UK_SCORE})				//Score da resposta
			EndIf			
			SUK->(DbSkip())		
		EndDo
				
	EndIf
	
#ENDIF
	
	/*Monta texto de peruntas e resposta em HTML*/
	cTexto += "<table>"
	For nX := 1 to Len(aRespostas)
		/*Unica Escolha*/
		If(aRespostas[nX][1]=="1")
			cTexto += "<tr><td width=100%><font size=3 color=blue><b>"+STR0147+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][2]+ "</b></font><br>" 		// "Pergunta: "  
			cTexto += "<font size=3 color=grey><b>"+STR0148+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][4]+ "</font><br>"							// "Resposta: "
			If (!Empty(aRespostas[nX][3]))
				cTexto += "<font size=3 color=grey><b>"+STR0149+"</b><font size=3 color=Black><b>"+ aRespostas[nX][3]+ "</font><br>"								// "Complemento: "    
			EndIf
			cTexto += "<font size=3 color=Black><b>"+STR0150+"</b></font><font size=3 color=Black><b>"+ cValToChar(aRespostas[nX][5])+ "</b></font><br><br></td></tr>" 	// "Score: "
		/*Multipla Escolha*/
		ElseIf (aRespostas[nX][1]=="2")
			cTexto += "<tr><td width=100%> 
			If(aRespostas[nX][2]!=cFlagPerg)
				cTexto += "<font size=3 color=blue><b>"+STR0151+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][2]+ "</b></font><br>" 					// "Pergunta (Multipla Escolha): "      
				cFlagPerg:= aRespostas[nX][2]
			EndIf			
			cTexto += "<font size=3 color=grey><b>"+STR0148+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][4]+ "</font><br>" 							// "Resposta: "
			If (!Empty(aRespostas[nX][3]))
				cTexto += "<font size=3 color=grey><b>"+STR0149+"</b><font size=3 color=Black><b>"+ aRespostas[nX][3]+ "</font><br>"								// "Complemento: "  
			EndIf
			cTexto += "<font size=3 color=Black><b>"+STR0150+"</b></font><font size=3 color=Black><b>"+ cValToChar(aRespostas[nX][5])+ "</font><br><br></td></tr>"  		// "Score: "
		/*Dissertativa*/
		ElseIf (aRespostas[nX][1]=="3") 
			cTexto += "<tr><td width=100%><font size=3 color=blue><b>"+STR0147+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][2]+ "</b></font><br>"						// "Pergunta: " 
			cTexto += "<font size=3 color=grey><b>"+STR0148+"</b></font><font size=3 color=Black><b>"+ aRespostas[nX][4]+ "</font><br><br></td></tr>" 						// "Resposta: "
		EndIf
			/*Calcula score total*/	
			nScore += aRespostas[nX][5]	
	Next nX 
		cTexto += "<tr><td width=100%><font size=3 color=red><b>"+STR0152+"</b></font><font size=3 color=black><b>"+ cValToChar(nScore)+ "</b></font><br></td></td></tr></table>" 						// "Total do Score: "     
	
Return cTexto

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10RSUP

Busca descricao da pergunta e reposta na tabela SUP

@sample		Tkc10RSUP(cCodScr,cCodigo)

@param			cCodScr: Código do script dinamico
				cCodigo: Código de execução da campanha						

@return		Nulo

@author		Anderson Silva
@since			08/07/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Static Function Tkc10RSUP(cCodScr,cCodigo)
Local aArea			:= GetArea()
Local aAreaSUP		:= SUP->(GetArea())
Local aRet			:= {}

If SUP->(DbSeek(xFilial("SUP")+cCodScr+cCodigo))
	aRet := {SUP->UP_TIPOOBJ,SUP->UP_DESC}	
EndIf

RestArea(aAreaSUP)
RestArea(aArea)	 

Return(aRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10VCont

Visualiza cadastro do contato

@sample		Tkc10VCont(cCodCont)

@param			cCodCont: Código do contato						

@return		Nulo

@author		Aline Kokumai
@since			03/07/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Static Function Tkc10VCont(cCodCont)

Local aArea 	:= GetArea()
Local aAreaSU5 	:= SU5->(GetArea())

Private aRotina 	:= {{ STR0153 ,"A70Visual"  , 0 , 2 , , .T. }}	// "Visualizar"
Private cCadastro 	:= STR0154 										// "Contatos - VISUALIZAR"			
Private INCLUI 		:= .F.

DbSelectArea("SU5")
DbSetOrder(1)

If DbSeek(xFilial("SU5")+cCodCont)
	A70Visual("SU5",SU5->(RecNo()),1)
EndIf

RestArea(aAreaSU5)
RestArea(aArea) 

Return Nil 

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10VCamp

Visualiza o cadastro de campanha.

@sample		Tkc10VCamp(cCampanha)

@param			ExpC1 Código da Campanha					

@return		Nulo

@author		Anderson Silva	
@since			04/07/2013
@version		P12
/*/
//------------------------------------------------------------------------------

Static Function Tkc10VCamp(cCampanha) 

Local aArea 	:= GetArea()
Local aAreaSUO 	:= SUO->(GetArea())

Private cCadastro 	:= STR0155												// "Campanha - VISUALIZAR" 
Private INCLUI 		:= .F.
Private aRotina 	:= {	{ STR0156 ,"AxPesqui"   , 0 , 1 , , .F.},; 	    // "Pesquisar"
							{ STR0153 ,"Tmk310Rot"  , 0 , 2 , , .T. } } 	// "Visualizar"
DbSelectArea("SUO")
DbSetOrder(1)

If DbSeek(xFilial("SUO")+cCampanha)
	Tmk310Rot("SUO",SUO->(Recno()),2)
EndIf

RestArea(aAreaSUO)
RestArea(aArea)


Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10VAtd

Visualiza o atendimento no Call Center.

@sample		Tkc10VAtd(cCodAtd)

@param		ExpC1 Código do Atendimento					

@return		Nulo

@author		Anderson Silva	
@since		04/07/2013
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function Tkc10VAtd(cCodAtd,cTipoAtd)

Local aArea			:= GetArea()
Local aAreaAtd		:= {}
Local aTipo			:= {{"1","SUC"},{"2","SUA"},{"3","ACF"},{"4","ADE"}} //Telemarketing, televenda,telecobranca,teleatendimento
Local nPos			:= 0
Local cAlias		:= ""

Private INCLUI		:= .F.
Private aRotina   	:= {}

nPos		:= aScan(aTipo,{|x| x[1]==cTipoAtd}) //Posiciona na array de acordo com o tipo de atendimento
cAlias		:= aTipo[nPos][2] //seta alias do tipo de atendimento

	If(cAlias $ "SUC|SUA|ACF") //Visualiza cadastro dos tipos telemarketing, televenda,telecobranca
       
       aAreaAtd := (cAlias)->(GetArea())
       aRotina  := {		{ STR0156 ,"AxPesqui"                 , 0 , 1 , , .F. },; // "Pesquisar"      
                    		{ STR0153 ,"TK271CallCenter"  , 0 , 2 , , .T. }  }  // "Visualizar"
       
       DbSelectArea(cAlias)
       DbSetOrder(1)
       
       If DbSeek(xFilial(cAlias)+cCodAtd)
             TkGetTipoAte(aTipo[nPos][1])
             TK271CallCenter(cAlias,(cAlias)->(Recno()),2)
       EndIf

	ElseIf (cAlias $ "ADE") //Visualiza cadastro do tipo teleatendimento

       aAreaAtd := (cAlias)->(GetArea())
       aRotina  := {		{ STR0156   ,"AxPesqui"                     , 0 , 1 , , .F. },;             // "Pesquisar"    
                    		{ STR0153 ,"TK503AOpc"  , 0 , 2 , , .T. }  }                          		// "Visualizar"
       
       DbSelectArea(cAlias)
       DbSetOrder(1)
       
       If DbSeek(xFilial(cAlias)+cCodAtd)
             TK503AOpc(cAlias,(cAlias)->(Recno()),2)
       EndIf
End

RestArea(aAreaAtd)
RestArea(aArea)

Return Nil 

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tkc10ScRep

Monta texto da resposta para a pergunta dissertativa

@sample		Tkc10ScRep(cCodExec)

@param			cCodExec:	Código de execução da campanha		
				codPerg:	Código da Pergunta
				codResp:	Código da Resposta				

@return		Texto da resposta

@author		Aline Kokumai
@since			05/11/2013
@version		P11.8
/*/
//------------------------------------------------------------------------------
Static Function Tkc10ScRep(cCodExec, codPerg, codResp)

Local aArea		:= GetArea()
Local cResposta	:= ""					//Texto com a descricao da resposta
Local nTamMemo	:= 0

Default cCodExec	:= ""

	DbSelectArea("SUK")
	DbSetOrder(1)
	
	nTamMemo := TAMSX3("UK_RESMEMO")[1]

	If SUK->(DbSeek(xFilial("SUK")+cCodExec))		
		While SUK->(!Eof() .AND. SUK->UK_FILIAL == xFilial("SUK") .AND. SUK->UK_CODIGO == cCodExec)	
			If SUK->UK_CODPERG == Alltrim(codPerg) .AND. SUK->UK_CODRESP==Alltrim(codResp) 	
				cResposta  += MSMM(SUK->UK_CODMEMO,nTamMemo)	 //Busca resposta no memo
			EndIf
			SUK->(DbSkip())		
		EndDo				
	EndIf
	
RestArea(aArea)

Return (	cResposta	)