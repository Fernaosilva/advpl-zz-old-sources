#include "protheus.ch"
#INCLUDE "msgraphi.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM402ResFlxAutor  ณReynaldo Miyashita  บ Data ณ  11.08.2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada principal para a "janela" do resumo de hoje        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpO1 - Objeto Dialog passado por referencia                ณฑฑ
ฑฑณ          ณExpN2 - Tipo de resumo                                      ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM402ResFlx( oDlgRes, dData ,oPanelResumo ,aFluxo)
//Local oPanelResumo
Local lScrollBox := .F.
Local nLin := 0

Private oFntVerdana

	DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD

	@ 1, 285 SCROLLBOX oPanelResumo VERTICAL SIZE 50,122 Of oDlgRes PIXEL
	oPanelResumo:Align := CONTROL_ALIGN_RIGHT
	
	// montagem da janela de tarefa de bancos cadastrados
	nLin := 5
	M402Bco( @nLin,02 ,dData ,@oPanelResumo ,lScrollBox )
	nLin += 10	
	M402TotVal( nLin ,02 ,aFluxo ,@oPanelResumo ,lScrollBox )	
	                      
	
Return oPanelResumo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM402Bco   บAutor  ณReynaldo Miyashita  บ Data ณ  11.08.2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Montagem da janela de tarefas de bancos, onde serแ mostradoบฑฑ
ฑฑบ          ณ o saldo disponivel dos bancos cadastrados                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpN1 - Linha inicial para os objetos                       ณฑฑ
ฑฑณ          ณExpN2 - Coluna inicial para os objetos                      ณฑฑ
ฑฑณ          ณExpD3 - Data para calculo do saldo                          ณฑฑ
ฑฑณ          ณExpO4 - Objeto onde vai ser montado os objetos              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M402Bco( nLinIni ,nColIni ,dData ,oPainel ,lScrollBox )
Local aBcoSaldo := {}
Local cTextSay  := ""
Local cBlock 	:= ""
Local nSaldo 	:= 0  
Local nSldBco 	:= 0
Local nLin   	:= 0
Local nCol   	:= 0

Local oBtnBco
Local oSideBar 

DEFAULT lScrollBox := .T.
                 

	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni SAY "Saldo Disponivel Inicial" SIZE 120,9 OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL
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
	dbSetOrder(1)
	dbSeek(xFilial("SA6"))
	While ! SA6->(eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
	    // saldo do banco do dia
		If SA6->A6_FLUXO <> "2"
			nSldBco := SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,dData) 
	
			nLin += 10
			// Botใo para visualizar extrato do banco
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
	
	// Saldo total em bancos
	nLin += 10
	@ nLin ,nCol+35 SAY "Total : " Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) SIZE 60,8 PIXEL  
	@ nLin ,nCol+73 SAY Transform( nSaldo ,"@E 999,999,999,999.99") Of oSideBar SIZE 45,8 PIXEL  
	
	If ! lScrollBox
		// rodape da janela de tarefas 	
		nLin += 10
		@nLin ,nCol-1 BITMAP oBar RESNAME "MYSEP" Of oSideBar SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
		nLinIni	:= nLin 
	EndIf
	
Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM402TotValบAutor  ณReynaldo Miyashita  บ Data ณ  11.08.2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Montagem da janela de tarefas de receitas e despesas em    บฑฑ
ฑฑบ          ณ atraso, onde serแ mostrado o saldo pendente.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpN1 - Linha inicial para os objetos                       ณฑฑ
ฑฑณ          ณExpN2 - Coluna inicial para os objetos                      ณฑฑ
ฑฑณ          ณExpD3 - Data para calculo dos titulos em atraso             ณฑฑ
ฑฑณ          ณExpO4 - Objeto onde vai ser montado os objetos              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M402TotVal( nLinIni ,nColIni ,aFluxo ,oPainel ,lScrollBox )
                                
Local aArea       := GetArea()
Local nSaldo      := 0
Local nSldPagar   := 0
Local nSldReceber := 0
Local aCompromissos := {}
Local oList
Local oBtnRec
Local oBtnPag
Local oSideBar 
Local nx

DEFAULT lScrollBox := .T.


	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni SAY "Totais do Periodo" OF oPainel FONT oBold COLOR RGB(80,80,80) PIXEL  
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
	For nx := 1 to Len(aFluxo)
		If aFluxo[nx,8] == 3
			nSldPagar += aFluxo[nx][7]
		EndIf
		If aFluxo[nx,8] == 2
			nSldReceber += aFluxo[nx][7]
		EndIf		
	Next
	nLin += 10	
	@ nLin ,nCol SAY "Total a Pagar: " SIZE 60,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	nLin += 10
	@ nLin ,nCol SAY "Total a Receber: " SIZE 65,8 Of oSideBar FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	// Saldo total em titulos atrasados
	nLin += 10
		@ nLin ,nCol+25 SAY "Saldo do Periodo : "  SIZE 60,8 Of oSideBar SIZE 60,8 FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	If nSldReceber-nSldPagar < 0 
		@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  COLOR RGB(250,20,20)
	Else
		@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	EndIf
	
	// Saldo total em titulos atrasados
	nLin += 10
	@ nLin ,nCol+25 SAY "Saldo Final : "  SIZE 60,8 Of oSideBar SIZE 60,8 FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	If  aFluxo[Len(aFluxo)][7] < 0 
		@ nLin ,nCol+73 SAY Transform(  aFluxo[Len(aFluxo)][7] ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  COLOR RGB(250,20,20) 
	Else
		@ nLin ,nCol+73 SAY Transform(  aFluxo[Len(aFluxo)][7] ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	EndIf


	restArea(aArea)
	
	If ! lScrollBox
		// rodape da janela de tarefas 	
		nLin += 10
		@nLin ,nCol-1 BITMAP oBar RESNAME "MYSEP" Of oSideBar SIZE iIf( lScrollBox ,123,113),8 NOBORDER When .F. PIXEL ADJUST
		nLinIni	:= nLin 
	    
	EndIf
	
Return(.T.)
