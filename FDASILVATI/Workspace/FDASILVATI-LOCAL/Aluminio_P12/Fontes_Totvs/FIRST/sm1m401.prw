#include "protheus.ch"
#INCLUDE "msgraphi.ch"

/*                                                                                              
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM401ResumºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamada principal para a "janela" do resumo de hoje        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpO1 - Objeto Dialog passado por referencia                ³±±
±±³          ³ExpN2 - Tipo de resumo                                      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM401Resumo( oDlgRes, nTipo ,oPanelResumo )
//Local oPanelResumo
Local aArea	:= GetArea()
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSE2	:= SE2->(GetArea())
Local lScrollBox := .F.
Local dData := MsDate() //dDatabase()
Local nLin := 0
Local nSaldo
Local aOpcoes := { ;
					 { dData ,dData              ,"Comprometido para hoje"      ,1 ,"Últimos 3 dias"    } ;
					,{ dData ,dData+7            ,"Em 7 dias a partir de hoje"  ,2 ,"Últimas 3 semanas" } ;
					,{ dData ,dData+30           ,"Em 30 dias a partir de hoje" ,3 ,"Últimos 3 Meses"   } ;
					,{ dData ,dData+7            ,"Em 7 dias a partir de hoje"  ,2 ,"Últimas 3 semanas" } ;
					,{ dData ,NextMonth(dData,6) ,"Em 6 Meses a partir de hoje" ,3 ,"Últimos 3 Meses"   } ;
				}
Private oFntVerdana
Private oFntBSB

	DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD
	If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		DEFINE FONT oFntBSB NAME "Verdana" SIZE -2, -12 BOLD
	EndIf

	@ 1, 285 SCROLLBOX oPanelResumo VERTICAL SIZE 40,122 Of oDlgRes PIXEL
//	oPanelResumo := TScrollBox():New( oDlgRes, 280,1,40,125)
	oPanelResumo:Align := CONTROL_ALIGN_RIGHT
	
	// montagem da janela de tarefa de bancos cadastrados
	nLin := 5
	nSaldo := M401Bco( @nLin,02 ,dData ,@oPanelResumo ,lScrollBox )
	
	// montagem da janela de tarefa de receitas e despesas em atraso
	nLin+=10
	nSaldo += M401Atrasados( @nLin,02 ,dData ,@oPanelResumo ,lScrollBox )
	
	// montagem da janela de tarefa de receitas e despesas do dia
	nLin+=10
	M401TitAVencer( aOpcoes[nTipo][1] ,aOpcoes[nTipo][2] ,aOpcoes[nTipo][3] ,@nLin ,02,@oPanelResumo ,lScrollBox ,nSaldo)
	


	// montagem da janela de tarefa com o grafico do historico bancario
	nLin+=10
	ViewGraf( dData ,aOpcoes[nTipo][4] ,aOpcoes[nTipo][5] ,@nLin ,02,@oPanelResumo ,.T.)
	
RestArea(aAreaSE1)
RestArea(aAreaSE2)
RestArea(aArea)

Return oPanelResumo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M401Bco   ºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de tarefas de bancos, onde será mostradoº±±
±±º          ³ o saldo disponivel dos bancos cadastrados                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpN1 - Linha inicial para os objetos                       ³±±
±±³          ³ExpN2 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpD3 - Data para calculo do saldo                          ³±±
±±³          ³ExpO4 - Objeto onde vai ser montado os objetos              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M401Bco( nLinIni ,nColIni ,dData ,oPainel ,lScrollBox )
Local aBcoSaldo := {}
Local cTextSay  := ""
Local cBlock 	:= ""
Local nSaldo 	:= 0  
Local nSldBco 	:= 0
Local nLin   	:= 0
Local nCol   	:= 0
Local aArea     := getArea()
Local aOutro		:= {}
Local aBanco		:= {}
Local cBanco	:= ""
Local nI

Local oBtnBco
Local oSideBar 

If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	cBanco	:= GetMv( "MV_BANCO" )
EndIf

DEFAULT lScrollBox := .T.
                 

	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni SAY "Disponivel para Hoje" SIZE 120,9 OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL
	@nLinIni ,nColIni BITMAP oBar RESNAME "MYBAR" Of oPainel SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
	
	// monta janela com scrollbox
	If lScrollBox
		nLin := -10
		nCol := 0
		nLinIni += 8
		@ nLinIni, nColIni SCROLLBOX oSideBar SIZE 55,122 Of oPainel PIXEL
		nLinIni	+= 50
			
	// monta janela como uma "sidebar"
	Else
		nLin := nLinIni	
		nCol := nColIni
		oSideBar := oPainel
		
	EndIf

	// cadastro de bancos
	dbSelectArea("SA6")
	SA6->(dbSetOrder(1))
	SA6->(dbGoTop())
	SA6->(dbSeek(xFilial("SA6")))
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		While !SA6->(eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
			If SA6->A6_GESTAO <> "2" 
			
				//Estrutura condicional incluída por Daniel Matos 03/07/08
				//Se o Financeiro for exclusivo só deverá aparecer os bancos da filial corrente
				If AllTrim(xFilial("SE1")) <> "" .And. !Empty(SA6->A6_FILORIG) .And. cFilAnt <> SA6->A6_FILORIG
				
					//Se já houver algum saldo no banco, o sistema deve apresenta-lo
					If EMPTY(SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,dData, cFilAnt))
						SA6->(dbSkip())											
						Loop
					EndIf
				EndIf
						
			    // saldo do banco do dia
				nSldBco := SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,dData, cFilAnt) 
			
				nLin += 10
				// Botão para visualizar extrato do banco
		        cBlock	:= "{|| ViewBco('"+SA6->A6_BANCO+"' ,'"+SA6->A6_AGENCIA+"' ,'"+SA6->A6_CONTA+"' ,ctod('"+ dtoc(dData)+"'))}" 
				oBtnBco := TButton():New( nLin ,nCol, "+", oSideBar ,;
			    	MontaBlock(cBlock),10,8 ,,,,;
				    .T.,,,,,;
				    ,)
				
				// nome do banco
		        cTextSay := "{||'"+STRTRAN(left(padr(SA6->A6_NOME,15),15),"'",'"')+" '}" 
				oSay := TSay():New( nLin ,nCol+12 ,MontaBlock(cTextSay) , oSideBar, ,oFntVerdana ,,,,.T.,RGB(80,80,80) ,,60,8,,,,,)
				// saldo disponivel
		        cTextSay := "{||'"+STRTRAN(Transform( nSldBco ,"@E 999,999,999,999.99"),"'",'"')+" '}" 
				oSay := TSay():New( nLin ,nCol+73 ,MontaBlock(cTextSay) , oSideBar,,,,,,.T.,,,45,8,,,,,)
				        
				nSaldo += nSldBco 						
			EndIf
			SA6->(dbSkip())
		End
		
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		While ! SA6->(eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
			If SA6->A6_GESTAO <> "2"
				If SA6->A6_BANCO == cBanco
					nSldBco := SmSldBanco( SA6->A6_BANCO , SA6->A6_AGENCIA , SA6->A6_CONTA , dData)
			  		aAdd( aBanco, { SA6->A6_BANCO , SA6->A6_AGENCIA , SA6->A6_CONTA , SA6->A6_NOME , nSldBco } )
			 	Else
					nSldBco := SmSldBanco( SA6->A6_BANCO , SA6->A6_AGENCIA , SA6->A6_CONTA , dData)
			 		aAdd( aOutro, { SA6->A6_BANCO , SA6->A6_AGENCIA ,SA6->A6_CONTA, SA6->A6_NOME , nSldBco } )
			 	EndIf
			 	
			 	nSaldo += nSldBco 
			EndIf
		SA6->(dbSkip())
		End
		
		For nI := 1 To Len(aOutro)
			aAdd( aBanco, { aOutro[nI][1] , aOutro[nI][2] , aOutro[nI][3] , aOutro[nI][4], aOutro[nI][5] } )	
		Next Ni
		
		For nI := 1 to Len(aBanco)
		
			nLin += 10
			// Botão para visualizar extrato do banco
		   cBlock	:= "{|| ViewBco('"+aBanco[nI][1]+"' ,'"+aBanco[nI][2]+"' ,'"+aBanco[nI][3]+"' ,ctod('"+ dtoc(dData)+"'))}" 
			oBtnBco := TButton():New( nLin ,nCol, "+", oSideBar ,;
			MontaBlock(cBlock),10,8 ,,,,.T.,,,,,,)
				
			If aBanco[nI][1] != "033"
				// nome do banco
			   cTextSay := "{||'"+STRTRAN(left(padr(aBanco[nI][4],15),15),"'",'"')+" '}" 
				oSay := TSay():New( nLin ,nCol+12 ,MontaBlock(cTextSay) , oSideBar, ,oFntVerdana ,,,,.T.,RGB(80,80,80) ,,60,8,,,,,)
			Else
				// nome do banco
			   cTextSay := "{||'"+STRTRAN(left(padr(aBanco[nI][4],15),15),"'",'"')+" '}" 
				oSay := TSay():New( nLin ,nCol+12 ,MontaBlock(cTextSay) , oSideBar, ,oFntBSB ,,,,.T.,RGB(80,80,80) ,,60,8,,,,,)		
			EndIf
			// saldo disponivel
			cTextSay := "{||'"+STRTRAN(Transform( aBanco[nI][5] ,"@E 999,999,999,999.99"),"'",'"')+" '}" 
			oSay := TSay():New( nLin ,nCol+73 ,MontaBlock(cTextSay) , oSideBar,,,,,,.T.,,,45,8,,,,,)			        			
	
		Next nI
	EndIf
	
	// Saldo total em bancos
	nLin += 10
	@ nLin ,nCol+24 SAY "Disponível : " Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) SIZE 60,8 PIXEL  
	If nSaldo >= 0
		@ nLin ,nCol+73 SAY Transform( nSaldo ,"@E 999,999,999,999.99") Of oSideBar SIZE 45,8 PIXEL  
	Else
		@ nLin ,nCol+73 SAY Transform( nSaldo ,"@E 999,999,999,999.99") Of oSideBar SIZE 45,8 PIXEL  COLOR CLR_HRED
	EndIf	
	If ! lScrollBox
		// rodape da janela de tarefas 	
		nLin += 10
		@nLin ,nCol-1 BITMAP oBar RESNAME "MYSEP" Of oSideBar SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
		nLinIni	:= nLin 
	EndIf
	               
	restArea(aArea)
	
Return nSaldo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M401AtrasaºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de tarefas de receitas e despesas em    º±±
±±º          ³ atraso, onde será mostrado o saldo pendente.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpN1 - Linha inicial para os objetos                       ³±±
±±³          ³ExpN2 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpD3 - Data para calculo dos titulos em atraso             ³±±
±±³          ³ExpO4 - Objeto onde vai ser montado os objetos              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M401Atrasados( nLinIni ,nColIni ,dData ,oPainel ,lScrollBox )
                                
Local aArea       := GetArea()
Local dDataIni    := ctod("01/01/1980") 
Local dDataFim    := dData-1
Local nSaldo      := 0
Local nSldPagar   := 0
Local nSldReceber := 0
Local aCompromissos := {}
Local oList
Local oBtnRec
Local oBtnPag
Local oSideBar 
Local cTopFun
Local cBotFun

Local cFilterSE2 := " E2_FILIAL == '" + xFilial("SE2") + "' .And. E2_SALDO > 0 .And. !(E2_TIPO $ 'A |B |C |M | N |O |P ')"
Local cFilterSE1 := " E1_FILIAL == '" + xFilial("SE1") + "' .And. E1_SALDO > 0 .And. !(E1_TIPO $ 'A |B |C |M | N |O |P ')""

DEFAULT lScrollBox := .T.

	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni SAY "Atrasados" OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL  
	@nLinIni ,nColIni BITMAP oBar RESNAME "MYBAR" Of oPainel SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
	
	// monta janela com scrollbox
	If lScrollBox
		nLin := -8
		nCol := 0
		nLinIni += 8
		@ nLinIni, nColIni SCROLLBOX oSideBar SIZE 35,122 Of oPainel PIXEL
		nLinIni	+= 32
			
	// monta janela como uma "sidebar"
	Else
		nLin := nLinIni	
		nCol := nColIni
		oSideBar := oPainel
		
	EndIf
	
	// contas a pagar em atraso
	dbSelectArea("SE2")
	dbSetOrder(7)     
	dbSetFilter({|| &cFilterSE2 },cFilterSE2)
	
	cTopFun := "' "+DTOS(dDataIni)+"'"
	cBotFun := "' "+DTOS(dDataFim)+"'"
	dbSeek(xFilial("SE2")+&cTopFun,.T.)
	While !Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_STATUS+DTOS(E2_VENCREA) <= &cBotFun
		If (SE2->E2_VALOR >= SE2->E2_SALDO) .AND. (SE2->E2_SALDO > 0) .AND. !(SE2->E2_TIPO $ 'A |B |C |M | N |O |P ')
			nSldPagar += SE2->E2_SALDO
		EndIf
		dbSkip()
	End
	dbSeek(xFilial("SE2")+&cTopFun,.T.)

	nLin += 10	
	@ nLin ,nCol    BUTTON oBtnPag PROMPT "+" SIZE 10 ,8   ACTION {|| ( ViewTitulos( "SE2" ,{{"M1400CAT(SE2->E2_CODCAT)","@!","Categoria",12,.T.},{"E2_NUM","@!","Titulo",13},{"E2_VENCREA","@D","Vencto Real",08} ,{"E2_PESSOA","@!","Codigo",6},{"E2_NOME","@!","Nome",40},{"E2_DESCRI" ,"@!","Descricao",40} ,{"E2_SALDO" ,"@E 999,999,999,999.99","Saldo",15} } ,dDataIni ,dDataFim ,"Despesas em atraso" ,{|| inclui:=.T.,SM1M020(.T.),	dbSelectArea("SE2"),dbSetOrder(7),dbSeek(xFilial("SE2")+&cTopFun,.T.)}) ),lRefresh := .T.} OF oSideBar  PIXEL
	@ nLin ,nCol+12 SAY "Pagar: " SIZE 60,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	DbClearFilter() 
	
	// contas a receber em atraso
	dbSelectArea("SE1")
	dbSetOrder(9)     	
	dbSetFilter({|| &cFilterSE1 },cFilterSE1)
	
	cTopFun := "' "+DTOS(dDataIni)+"'"
	cBotFun := "' "+DTOS(dDataFim)+"'"
	dbSeek(xFilial("SE1")+&cTopFun,.T.)
	
	While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. E1_STATUS+DTOS(E1_VENCREA) <= &cBotFun
		If (SE1->E1_VALOR >= SE1->E1_SALDO) .AND. (SE1->E1_SALDO > 0) .AND. !(SE1->E1_TIPO $ 'A |B |C |M | N |O |P ')
			nSldReceber += SE1->E1_SALDO
		EndIf
		dbSkip()
	End
	dbSeek(xFilial("SE1")+&cTopFun,.T.)
	nLin += 10
	@ nLin ,nCol    BUTTON oBtnRec PROMPT "+" SIZE 10 ,8  ACTION {||ViewTitulos( "SE1" ,{{"M1400CAT(SE1->E1_CODCAT)","@!","Categoria",12,.T.},{"E1_NUM","@!","Titulo",13},{"E1_VENCREA","@D","Vencto Real",08} ,{"E1_PESSOA","@!","Codigo",6},{"E1_NOME","@!","Nome",40},{"E1_DESCRI","@!","Descricao",40} ,{"E1_SALDO","@E 999,999,999,999.99","Saldo",15}} ,dDataIni ,dDataFim ,"Receitas em atraso" ,{|| inclui:=.T.,SM1M010(.T.),dbSelectArea("SE1"),dbSetOrder(9),dbSeek(xFilial("SE1")+&cTopFun,.T.) } ),lRefresh := .T. }  OF oSideBar PIXEL
	@ nLin ,nCol+12 SAY "Receber: " SIZE 65,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	// Saldo total em titulos atrasados
	nLin += 10
	@ nLin ,nCol+35 SAY "Saldo : "  SIZE 60,8 Of oSideBar SIZE 60,8 FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	
	DbClearFilter() 
	restArea(aArea)
	
	If ! lScrollBox
		// rodape da janela de tarefas 	
		nLin += 10
		@nLin ,nCol-1 BITMAP oBar RESNAME "MYSEP" Of oSideBar SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
		nLinIni	:= nLin 
	EndIf
	
Return nSldReceber-nSldPagar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M401TitAVeºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de tarefas de receitas e despesas       º±±
±±º          ³ de um periodo em dias onde será mostrado o saldos.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpD1 - Data de Inicio                                      ³±±
±±³          ³ExpD2 - Data de Fim                                         ³±±
±±³          ³ExpC3 - Titulo da Janela de tarefas                         ³±±
±±³          ³ExpN4 - Linha inicial para os objetos                       ³±±
±±³          ³ExpN5 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpO6 - Objeto onde vai ser montado os objetos              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M401TitAVencer( dDataIni ,dDataFim ,cTitulo ,nLinIni ,nColIni ,oPainel ,lScrollBox ,nSldFim)

Local aArea       := getArea()
Local nSldPagar   := 0
Local nSldReceber := 0
Local oSideBar 

DEFAULT lScrollBox := .T.
	
	// cabecalho e titulo da janela de tarefas 
	@nLinIni ,nColIni SAY cTitulo OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL  
	@nLinIni ,nColIni BITMAP oBar RESNAME "MYBAR" Of oPainel SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
	
	// monta janela com scrollbox
	If lScrollBox
		nLin := -8
		nCol := 0
		nLinIni += 8
		@ nLinIni, nColIni SCROLLBOX oSideBar SIZE 35,122 Of oPainel PIXEL
		nLinIni	+= 32
			
	// monta janela como uma "sidebar"
	Else
		nLin := nLinIni	
		nCol := nColIni
		oSideBar := oPainel
		
	EndIf

	// contas a pagar da database
	dbSelectArea("SE2")
	SE2->(dbSetOrder(4)) //DTOS(E2_VENCREA)+E2_NOME+E2_NUM+E2_PARCELA
	SE2->(dbSeek( xFilial("SE2")+dtos(dDataIni) ,.T. ))
	While ! eof() .AND. SE2->E2_FILIAL == xFilial("SE2") .AND. (DTOS(SE2->E2_VENCREA) >= dtos(dDataIni) .AND. DTOS(SE2->E2_VENCREA) <= dtos(dDataFim) )
		If (SE2->E2_VALOR >= SE2->E2_SALDO) .AND. (SE2->E2_SALDO > 0) .AND. !(SE2->E2_TIPO $ 'A |B |C |M | N |O |P ')
			nSldPagar += SE2->E2_SALDO
		Endif
		SE2->(dbSkip())
	End

	nLin += 10
	@ nLin ,nCol SAY "Pagar: " SIZE 50,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldPagar ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL  

	// contas a pagar da database
	dbSelectArea("SE1")
	SE1->(dbSetOrder(4)) //DTOS(E1_VENCREA)+E1_NOME+E1_NUM+E1_PARCELA
	SE1->(dbSeek( xFilial("SE1")+dtos(dDataIni) ,.T. ))
	While ! eof() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. (DTOS(SE1->E1_VENCREA) >= dtos(dDataIni) .AND. DTOS(SE1->E1_VENCREA) <= dtos(dDataFim) )
		If (SE1->E1_VALOR >= SE1->E1_SALDO) .AND. (SE1->E1_SALDO > 0) .AND. !(SE1->E1_TIPO $ 'A |B |C |M | N |O |P ')
			nSldReceber += SE1->E1_SALDO
		Endif
		SE1->(dbSkip())
	End
         
	nLin += 10
	@ nLin ,nCol SAY "Receber: " SIZE 50,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL  

	// Saldo total em titulos do dia
	nLin += 10
	@ nLin ,nCol+35 SAY "Saldo : " SIZE 50,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	If nSldReceber-nSldPagar >= 0
		@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL  
	Else
		@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL  COLOR CLR_HRED
	EndIf
	
	// Saldo total em titulos do dia
	nLin += 10
	@ nLin ,nCol+20 SAY "Saldo Final : " SIZE 50,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	If nSldFim+(nSldReceber-nSldPagar)  >= 0
		@ nLin ,nCol+73 SAY Transform( nSldFim+(nSldReceber-nSldPagar) ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL  
	Else
		@ nLin ,nCol+73 SAY Transform( nSldFim+(nSldReceber-nSldPagar) ,"@E 999,999,999,999.99") SIZE 45,8 Of oSideBar PIXEL COLOR CLR_HRED
	EndIf

	If ! lScrollBox
		// rodape da janela de tarefas 	
		nLin += 10
		@nLin ,nCol-1 BITMAP oBar RESNAME "MYSEP" Of oSideBar SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
		nLinIni	:= nLin 
	    
	EndIf
	                 
	restArea(aArea)
Return nSldReceber-nSldPagar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewTituloºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de titulos.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpC1 - Alias da tabela                                    ³±±
±±³          ³ ExpA2 - Colunas do browse                                  ³±±
±±³          ³ ExpD3 - Data Inicio                                        ³±±
±±³          ³ ExpD4 - Data Fim                                           ³±±
±±³          ³ ExpC5 - Título da janela                                   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ViewTitulos( cAlias ,aColunas ,dDataIni ,dDataFim ,cTitulo ,bAction  )

Local oBtnClose
Local oBrwTit
Local oDlgView
Local oPanelPrinc
Local oPanelButton
Local aArea := GetArea()
Local cTopFun
Local cBotFun
Local oBtnVisualiza
         
Local cFilterSE2 := " E2_FILIAL == '" + xFilial("SE2") + "' .And. E2_SALDO > 0 .And. !(E2_TIPO $ 'A |B |C |M | N |O |P ')"
Local cFilterSE1 := " E1_FILIAL == '" + xFilial("SE1") + "' .And. E1_SALDO > 0 .And. !(E1_TIPO $ 'A |B |C |M | N |O |P ')""

DEFAULT dDataIni := dDatabase()
DEFAULT dDataFim := dDatabase()
DEFAULT cTitulo := ""   
DEFAULT bAction := NIL
	
	DEFINE MSDIALOG oDlgView FROM 0,0  TO 250,675 TITLE cTitulo Of oWndP  PIXEL //STYLE nOR(WS_VISIBLE,WS_POPUP)
	
	// painel inferior para os botões
	oPanelButton := TPanel():New(2,2,'',oDlgView, , .T., .T.,, ,20,20,.T.,.T. )
	oPanelButton:Align := CONTROL_ALIGN_BOTTOM
	// painel principal para o browse de titulos
	oPanelPrinc := TPanel():New(2,2,'',oDlgView, , .T., .T.,, ,30,30,.T.,.T. )
	oPanelPrinc:Align := CONTROL_ALIGN_ALLCLIENT
	
	If cAlias == "SE2"
		dbSelectArea("SE2")

		If Empty((cAlias)->(DBFilter()))
			dbSetFilter({|| &cFilterSE2 },cFilterSE2)
		EndIf

		dbSetOrder(7)     
		cTopFun := "' "+DTOS(dDataIni)+"'"
		cBotFun := "' "+DTOS(dDataFim)+"'"
		dbSeek(xFilial("SE2")+&cTopFun,.T.)
	Else
		dbSelectArea("SE1")

		If Empty((cAlias)->(DBFilter()))
			dbSetFilter({|| &cFilterSE1 },cFilterSE1)
		EndIf

		dbSetOrder(9)     
		cTopFun := "' "+DTOS(dDataIni)+"'"
		cBotFun := "' "+DTOS(dDataFim)+"'"
		dbSeek(xFilial("SE1")+&cTopFun,.T.)
	EndIf

	oBrwTit := MaMakeBrow(oPanelPrinc,cAlias,{20,05,200,50},,.F.,aColunas,,cTopFun,cBotFun,,{|| Eval(bAction),oBrwTit:Refresh() })
	oBrwTit:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 5 ,300 BUTTON oBtnClose PROMPT "Fechar" SIZE 35 ,9   ACTION {||oDlgView:End() } OF oPanelButton PIXEL
	If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		@ 5 ,240 BUTTON oBtnVisualiza PROMPT "Visualizar Todos" SIZE 55 ,9   ACTION {||oBrwTit:GoDown() } OF oPanelButton PIXEL
	EndIF
	
	ACTIVATE MSDIALOG oDlgView CENTERED 

	If !Empty((cAlias)->(DBFilter()))
		DbClearFilter() 
	EndIf

	restArea( aArea )
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewBco   ºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de extrato bancario.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpC1 - Codigo do banco                                     ³±±
±±³          ³ExpC2 - Codigo da Agencia                                   ³±±
±±³          ³ExpC3 - Codigo da Conta                                     ³±±
±±³          ³ExpD4 - Data para calculo                                   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObs.      ³ É uma rotina publica por ser utilizada em macros.          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ViewBco( cBanco ,cAgencia ,cConta ,dData )
	
Local oBtnClose
Local oDlgView      
Local oPanelPrinc
Local oPanelButton
Local oCbVisao 
Local oFntVerdana 
Local oFntNormal 
Local oBanco
Local oAgencia
Local oConta

Local cCbVisao 
Local nSaldo := 0
Local aColunas := {}
Local aCBVisao :={"Últimos 7 dias","Últimos 15 dias" ,"Últimos 30 dias"}
Local aItens := CbVisaoChange( 1 ,cBanco ,cAgencia ,cConta ,dData )
Local cTmp := ""
Local aArea := GetArea()

	DEFINE MSDIALOG oDlgView FROM 0,0  TO 400,600 TITLE "Extrato Bancario "  Of oWndP PIXEL //STYLE nOR(WS_VISIBLE,WS_POPUP)
	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -11 BOLD
	DEFINE FONT oFntNormal NAME "Arial" SIZE 0, -11 BOLD
	
	// painel Superior para os dados do banco
	oPanelTop := TPanel():New(2,2,'',oDlgView, , .T., .T.,, ,30,30,.T.,.T. )
	oPanelTop:Align := CONTROL_ALIGN_TOP
	// painel Inferior para os botões e saldo bancario atual
	oPanelDown := TPanel():New(2,2,'',oDlgView, , .T., .T.,, ,30,30,.T.,.T. )
	oPanelDown:Align := CONTROL_ALIGN_BOTTOM
	// painel Plrincipal para o browse de extrato bancario
	oPanelPrinc := TPanel():New(2,2,'',oDlgView, , .T., .T.,, ,30,30,.T.,.T. )
	oPanelPrinc:Align := CONTROL_ALIGN_ALLCLIENT

	oSayDescr := TSay():New( 08 ,80 ,MontaBlock("{||'  '}") , oPanelTop, ,oFntVerdana ,,,,.T.,RGB(80,80,80) ,,60,8,,,,,)
	SeekDescr(cBanco ,cAgencia ,cConta ,@oSayDescr )

	@08 , 10 SAY "Banco"      OF oPanelTop FONT oBold COLOR RGB(80,80,80) PIXEL  
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		@06 , 40 MSGET oBanco VAR cBanco  Picture "@!" Valid ExistCpo("SA6",cBanco)
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		@06 , 40 MSGET oBanco Var cBanco  Picture "@!" Valid ExistCpo("SA6",cBanco) ;
		.AND. ( aItens := CbVisaoChange(oCbVisao:nAt ,cBanco ,cAgencia ,cConta ,dData );
			  ,oList:SetArray(aItens) ;
			  ,oList:bLine := {|| aItens[oList:nAT] } ;
			  ,oList:refresh() ;
			  ,SeekDescr(cBanco ,cAgencia ,cConta ,@oSayDescr ) ;
			) OF oPanelTop  PIXEL SIZE 28 ,9
	EndIf
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SA6", cBanco, oBanco)

	@18 , 8 SAY "Agencia"  OF oPanelTop FONT oBold COLOR RGB(80,80,80) PIXEL
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		@18 ,40 MSGET cAgencia SIZE 20,8 OF oDlgView PIXEL Picture "@!" Valid ExistCpo("SA6",cBanco+cAgencia) READONLY
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		@18 ,40 MSGET oAgencia Var cAgencia Picture "@!" Valid ExistCpo("SA6",cBanco+cAgencia) ;
		.AND. ( aItens := CbVisaoChange(oCbVisao:nAt ,cBanco ,cAgencia ,cConta ,dData );
			  ,oList:SetArray(aItens) ;
			  ,oList:bLine := {|| aItens[oList:nAT] } ;
			  ,oList:refresh() ;
			  ,SeekDescr(cBanco ,cAgencia ,cConta ,@oSayDescr ) ;
			) OF oPanelTop  PIXEL SIZE 28 ,9
	EndIf
	
	@18 , 80 SAY "Conta"  OF oPanelTop FONT oBold COLOR RGB(80,80,80) PIXEL
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		@18 ,110 MSGET cConta SIZE 50,8 OF oDlgView PIXEL Picture "@!" Valid ExistCpo("SA6",cBanco+cAgencia+cConta) READONLY
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		@18 ,110 MSGET oConta Var cConta Picture "@!" Valid ExistCpo("SA6",cBanco+cAgencia+cConta) ;
		.AND. ( aItens := CbVisaoChange(oCbVisao:nAt ,cBanco ,cAgencia ,cConta ,dData );
			  ,oList:SetArray(aItens) ;
			  ,oList:bLine := {|| aItens[oList:nAT] } ;
			  ,oList:refresh() ;
			  ,SeekDescr(cBanco ,cAgencia ,cConta ,@oSayDescr ) ;
			) OF oPanelTop  PIXEL SIZE 35 ,9
	EndIf
	
	@08 ,165 SAY "Extrato dos "  OF oPanelTop FONT oBold COLOR RGB(80,80,80) PIXEL  
	
	////
	// oCbVisao:nAt
	////	
	@06 ,210 COMBOBOX oCbVisao VAR cCBVisao ITEMS aCBVisao SIZE 50,10 OF oPanelTop PIXEL ;
     	     ON CHANGE 	( aItens := CbVisaoChange(oCbVisao:nAt ,cBanco ,cAgencia ,cConta ,dData );
						  ,oList:SetArray(aItens) ;
						  ,oList:bLine := {|| aItens[oList:nAT] } ;
						  ,oList:refresh() )
	
	// Data 
	aadd( aColunas ,"Data")
	aadd( aColunas ,"Categoria")
	aadd( aColunas ,"Historico")
	aadd( aColunas ,"No. Título")
	aadd( aColunas ,"Valor")
	aadd( aColunas ,"Saldo Dia")
	
	oList := TWBrowse():New( 15,15,200,60,,aColunas,{30,60,90,30,40,40},oDlgView,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) 
	oList:Align := CONTROL_ALIGN_ALLCLIENT
	oList:SetArray(aItens)
	oList:bLine := {|| aItens[oList:nAT] }
		
	@  2 ,210 SAY "Saldo Atual:"         OF oPanelDown FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@  2 ,250 SAY aItens[len(aItens)][6] OF oPanelDown FONT oFntNormal PIXEL
	
	@ 17 ,260 BUTTON oBtnClose PROMPT "Fechar" SIZE 35 ,9   ACTION {||oDlgView:End() } OF oPanelDown PIXEL
	
	ACTIVATE MSDIALOG oDlgView CENTERED 
	
	restArea( aArea )
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CbVisaoChaºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento da combobox oCbVisao no "evento" CHANGE. Devendoº±±
±±º          ³ atualizar a Listbox de extrato bancario.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpC1 - Opção escolhida na ComboBox oCBVisao                ³±±
±±³          ³ExpA2 - Opções da combobox oCBVisao                         ³±±
±±³          ³ExpC3 - Codigo da Banco                                     ³±±
±±³          ³ExpC4 - Codigo da Agencia                                   ³±±
±±³          ³ExpC5 - Codigo da Conta                                     ³±±
±±³          ³ExpD6 - Data limite para calculo                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CbVisaoChange( nOpcao ,cBanco ,cAgencia ,cConta ,dData )
Local aItens := {}

	Do Case
		// ultimos 7 dias 
		Case nOpcao == 1
			aItens := ExtrLacto( dData-7 ,dData ,cBanco ,cAgencia ,cConta )	
		// ultimos 15 dias 
		Case nOpcao == 2
			aItens := ExtrLacto( dData-15 ,dData ,cBanco ,cAgencia ,cConta )	
		// ultimos 30 dias 
		Case nOpcao == 3
			aItens := ExtrLacto( dData-30 ,dData ,cBanco ,cAgencia ,cConta )	
	EndCase
	
Return( aItens )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExtrLacto ºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna um array com o movimento bancario realizado com    º±±
±±º          ³ base de n dias antes da database.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpD1 - Data de movimentacao inicial                        ³±±
±±³          ³ExpD2 - Data de movimentacao final                          ³±±
±±³          ³ExpC3 - Codigo da Banco                                     ³±±
±±³          ³ExpC4 - Codigo da Agencia                                   ³±±
±±³          ³ExpC5 - Codigo da Conta                                     ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExtrLacto( dInicio ,dFinal ,cBanco ,cAgencia ,cConta )
Local nSaldo := 0
Local aLancto := {}
Local aArea := getArea()
	          
	nSaldo := SmSldBanco( cBanco ,cAgencia ,cConta ,dInicio-1)
	aadd( aLancto, { dInicio-1 ,"" ,"Saldo Anterior" ,"","",transform( nSaldo ,"@E 999,999,999,999.99") } )
	
	// movimentacao bancaria
	SE5->(dbSetOrder(13))
	SE5->(dbGotop())
	SE5->(dbSeek( xFilial("SE5")+cBanco+cAgencia+cConta+dtos(dInicio),.T. ) )
	While (!SE5->(eof()) .And. SE5->E5_FILIAL == xFilial("SE5")) ;
		.AND. (SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA == cBanco+cAgencia+cConta) ;
		.AND. (SE5->E5_DTCRED >= dInicio ) .AND. (SE5->E5_DTCRED <= dFinal)
		
		If SE5->E5_MOVBCO != "2"
			If SE5->E5_RECPAG = "R"
				nSaldo += SE5->E5_VALPAG
				aadd( aLancto, { SE5->E5_DTCRED ,M1400CAT(SE5->E5_CODCAT) ,SE5->E5_HISTORI ,SE5->E5_NUM,transform(SE5->E5_VALPAG,"@E 999,999,999,999.99"),transform(nSaldo,"@E 999,999,999,999.99") } )
			Else                        
				nSaldo -= SE5->E5_VALPAG
 				aadd( aLancto, { SE5->E5_DTCRED ,M1400CAT(SE5->E5_CODCAT) ,SE5->E5_HISTORI ,SE5->E5_NUM,transform(SE5->E5_VALPAG*-1,"@E 999,999,999,999.99"),transform(nSaldo,"@E 999,999,999,999.99") } )
			EndIf
		EndIf
		SE5->(dbSkip())
	End               
	
	restArea(aArea)
	
Return( aLancto )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NextMonth ºAutor  ³Reynaldo Miyashita  º Data ³  14.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula uma data a partir de uma data e o numero de meses  º±±
±±º          ³ adiante.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpD1 - Data Inicio                                         ³±±
±±³          ³ExpN2 - Quantidade numero de meses                          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NextMonth( dData ,nMes )
Local nMesIni := 0
Local nAno := 0
Local nDia := 0
Local dUltData := ctod("  /  /  ")
    
	nMesIni := month(dData)
    nAno := year(dData)
	
	nMesIni += nMes
	
	While nMesIni > 12
		nMesIni -= 12
		nAno += 1
	End

	// obtem o ultimo dia do mes	
	dUltData := LastDay(ctod("01/"+strzero(nMesIni,2)+"/"+strzero(nAno,4),"ddmmyy"))
	
	nDia := day(dUltData)
	IF nDia > day(dData)
		dUltData := ctod(strzero(day(dData),2)+"/"+strzero(nMesIni,2)+"/"+strzero(nAno,4),"ddmmyy")
	EndIf
	
Return( dUltData )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrevMonth ºAutor  ³Reynaldo Miyashita  º Data ³  24.09.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula uma data a partir de uma data e o numero de meses  º±±
±±º          ³ retrocedentes.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpD1 - Data Inicio                                         ³±±
±±³          ³ExpN2 - Quantidade numero de meses                          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PrevMonth( dData ,nMeses )
Local nMesIni := 0
Local nDia := 0
Local nAnoIni := 0
Local nCount := 0
Local dUltData := ctod("  /  /  ")
    
	nMesIni := month(dData)
	nAnoIni := year(dData)
	
	For nCount := 1 To nMeses
		If nMesIni = 1
			nMesIni := 12
			nAnoIni -= 1
		Else 
			nMesIni--
		EndIf
		
	Next nCount

	// obtem o dia do mes anterior
	dPrevData := LastDay(ctod("01/"+strzero(nMesIni,2)+"/"+strzero(nAnoIni,4),"ddmmyy"))
	
	nDia := day(dPrevData)
	IF nDia > day(dData)
		dUltData := ctod(strzero(day(dData),2)+"/"+strzero(nMesIni,2)+"/"+strzero(nAnoIni,4))
	EndIf
	
Return( dPrevData )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewGraf  ºAutor  ³Reynaldo Miyashita  º Data ³  14.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o grafico de area com os saldos bancarios             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpD1 - Data Inicio para geracao do grafico                 ³±±
±±³          ³ExpN2 - Periodo escolhido                                   ³±±
±±³          ³ExpC3 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpO4 - Objeto onde vai ser montado os objetos              ³±±
±±³          ³ExpN5 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpO6 - Objeto onde vai ser montado os objetos              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewGraf( dData ,nTipo ,cTitulo ,nLinIni ,nColIni ,oPainel ,lScrollBox )
Local oGraf
Local oBar 
Local nCount := 0
Local aSaldos := {}
Local oSideBar 

DEFAULT lScrollBox := .T.


	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni SAY "Histórico Bancário" SIZE 120,9 OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL
	@nLinIni ,nColIni BITMAP oBar RESNAME "MYBAR" Of oPainel SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
	
	// monta janela com scrollbox
	If lScrollBox
		nLin := -5
		nCol := 0
		nLinIni += 8
		@ nLinIni, nColIni SCROLLBOX oSideBar SIZE 160,113 Of oPainel PIXEL
		nLinIni	+= 50
			
	// monta janela como uma "sidebar"
	Else
		nLin := nLinIni	
		nCol := nColIni
		oSideBar := oPainel
		
	EndIf

    nLin += 10
	@nLin ,nCol+5 SAY cTitulo SIZE 110,9 OF oSideBar PIXEL

    nLin+=10
	@ nLin ,iIf( lScrollBox ,nCol+2,nCol) MSGRAPHIC oGraph SIZE 167, 120 OF oSideBar PIXEL
	oGraph:Hide()
	oGraph:l3D := .F.
	oGraph:SetMargins( 6, 12, 1, 0 )
	oGraph:SetGradient( GDBOTTOMTOP, RGB(216,229,248), RGB(216,229,248))

	oGraph:SetLegenProp( GRP_SCRBOTTOM,  CLR_WHITE, GRP_VALUES, .F.)
	nSerie   := oGraph:CreateSerie( GRP_AREA )
	
	If nSerie != GRP_CREATE_ERR
		
		// obtem os saldos no periodo	
		aSaldos := BcoPerSaldo( nTipo, 3, dData )
		
		For nCount := 1 to len(aSaldos)
			oGraph:Add(nSerie, aSaldos[nCount][2],strzero(day(aSaldos[nCount][1]),2)+"/"+strzero(month(aSaldos[nCount][1]),2) ,iIf( aSaldos[nCount][2] >0 ,RGB(85,85,196),RGB(196,80,80)))
		Next nCount
	EndIf
	oGraph:Show()
	
	If ! lScrollBox
		nLinIni	:= nLin 
	EndIf
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BcoPerSaldºAutor  ³Reynaldo Miyashita  º Data ³  14.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna array com os ultimo saldos                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpN1 - Tipo de periodo                                     ³±±
±±³          ³ExpN2 - Quantidade do periodo                               ³±±
±±³          ³ExpD3 - Data Fim                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BcoPerSaldo( nTipo, nQtd, dFim )
Local aArea := getArea()
Local aSaldos := {}
Local nCount := 0

	Do Case
		// dias		
		Case nTipo == 1
			For nCount := 0 To nQtd
				aAdd( aSaldos ,{dFim-nCount ,0 } )
			Next nCount
			
		// semanas
		Case nTipo == 2
			For nCount := 0 To nQtd
				aAdd( aSaldos ,{dFim-(nCount*7) ,0 } )
			Next nCount
					
		// meses
		Case nTipo == 3
			For nCount := 0 To nQtd
				aAdd( aSaldos ,{dFim-(nCount*30) ,0 } )
			Next nCount
		
	EndCase	

	dbSelectArea("SA6")
	SA6->(dbSetOrder(1))
	SA6->(dbGoTop())
	SA6->(dbSeek(xFilial("SA6")))
	While ! SA6->(eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
		If SA6->A6_GESTAO <> "2" 
			For nCount := 1 to nQtd
			    // saldo do banco de dBusca
				aSaldos[nCount][2] += SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,aSaldos[nCount][1])
			Next nCount
		EndIf
		SA6->(dbSkip())		
	End  
	
	aSort( aSaldos ,,,{|x,y| dtos(x[1])<dtos(y[1])} ) 
	
	restArea(aArea)
	
Return( aSaldos )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SeekDescr ºAutor  ³Reynaldo Miyashita  º Data ³  15.12.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca o nome do banco e atualiza o objeto oSay             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpC1 - Codigo do banco                                     ³±±
±±³          ³ExpC2 - Codigo da agencia                                   ³±±
±±³          ³ExpC3 - Codigo da conta corrente                            ³±±
±±³          ³ExpO4 - objeto tSay()                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SeekDescr( cBanco ,cAgencia ,cConta ,oSay)
Local aArea := getArea()

	dbSelectArea("SA6")
	SA6->(dbSetOrder(1))
	SA6->(MSSeek(xFilial("SA6")+cBanco+cAgencia+cConta,.T.))

	oSay:SetText( left(padr(SA6->A6_NOME,20),20) ) 
	oSay:refresh()
	
	restArea(aArea)
	
Return( .T. )
