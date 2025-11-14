#INCLUDE "SM2C020.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C020  ³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Acompanhamento Pedido de Compra                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM2C020()

Local cTitulo := OemToAnsi(STR0001) //"Acompanhamento de Solicitacao de Compras"
Local cPerg   := "M2C020"
Local Tamanho := "G"
Local aPerg   := {} 

Aadd(aPerg,{"M2C020","01","Do Pedido          ?","De Pedido          ?","From Order         ?","mv_ch1","C",6,0,0, "G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","02","Ate o Pedido       ?","A Pedido           ?","To Order           ?","mv_ch2","C",6,0,0, "G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","03","A partir da Data   ?","De Fecha           ?","From Date          ?","mv_ch3","D",8,0,0, "G"," ","mv_par03"," "," "," ","01/01/02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","04","Ate a Data         ?","A Fecha            ?","To Date            ?","mv_ch4","D",8,0,0, "G"," ","mv_par04"," "," "," ","31/12/05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","05","De Fornecedor      ?","De Proveedor       ?","From Supplier       ?","mv_ch5","C",6,0,0, "G"," ","mv_par05","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{"M2C020","06","Ate Fornecedor     ?","A Proveedor        ?","To Supplier         ?","mv_ch6","C",6,0,0, "G"," ","mv_par06","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{"M2C020","07","De Produto         ?","De Producto        ?","From Product       ?","mv_ch7","C",15,0,0,"G"," ","mv_par07"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M2C020","08","Ate Produto        ?","A Producto         ?","To Product         ?","mv_ch8","C",15,0,0,"G"," ","mv_par08"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M2C020","09","De Solicitacao     ?","De Solicitud       ?","From Requisition   ?","mv_ch9","C",6,0,0, "G"," ","mv_par09"," "," "," ","      "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","10","Ate Solicitacao    ?","A Solicitud        ?","To Requisition     ?","mv_chA","C",6,0,0, "G"," ","mv_par10"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C020","11","Imprime            ?","Imprime            ?","Print              ?","mv_chB","N",1,0,4, "C"," ","mv_par11","Pendente","Pendiente","Pending"," "," ","Atend. Parcial","Atend. Parcial","Atend. Partial"," "," ","Atendido","Atendido","Attended"," "," ","Todos","Todos","All"," "," "," "," "," "," "," "," "," "," "," "," "})
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis uxtilizadas para parametros                         ³
//³ mv_par01    De Pedido                                        ³
//³ mv_par02    Ate Pedido                                       ³
//³ mv_par03    De Data Emissao                                  ³
//³ mv_par04    Ate Data Emissao                                 ³
//³ mv_par05    De Fornecedor                                    ³
//³ mv_par06    Ate Fornecedor                                   ³
//³ mv_par07    De Produto                                       ³
//³ mv_par08    Ate Produto                                      ³
//³ mv_par09    De Solicitacao                                   ³
//³ mv_par10    Ate Solicitacao                                  ³
//³ mv_par11    (Pendente/Parcialmente Atendido/Atendido/Ambos)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M2C020")
	oReport:PrintDialog()
Else
	//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
	wnRel:= SetPrint("SM2C020",cTitulo,cPerg,Tamanho,.F.,.T.)
	
	SetDefault()
	
	RptStatus({|lEnd| SM2C020Imp(@lEnd,wnRel,Tamanho)},cTitulo)
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  30/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection11

oReport:= TReport():New("SM2C020",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Acompanhamento dos Pedidos de Compras"

oReport:SetLandscape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedido de Compra             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0009,{"SC7"},,,,,,.T.)//"Pedido de Compra" 
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cNumPedido"     ,"SC7",STR0010           ,PesqPict("SC7","C7_NUMPED")      ,11               ,/*lPixel*/,{|| SC7->C7_NUMPED  })
TRCell():New(oSection1,"dEmissao"       ,"SC7",STR0011           ,PesqPict("SC7","C7_EMISSAO")     ,9                ,/*lPixel*/,{|| SC7->C7_EMISSAO })
TRCell():New(oSection1,"cPessoa"        ,"SC7",STR0012           ,PesqPict("SC7","C7_NOMPES")      ,40               ,/*lPixel*/,{|| Posicione("SA1",1,SC7->C7_PESSOA,"A1_NOME") })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Itens do Pedido              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11 := TRSection():New(oSection1,STR0008,{"SC8"},,,,,,.F.)//"Itens do Pedido" 
oSection11:SetTotalInLine(.F.)
oSection11:SetLineBreak(.T.)

TRCell():New(oSection11,"cItem"         ,"SC8",STR0013           ,PesqPict("SC8","C8_ITEM")        ,4                ,/*lPixel*/,{|| SC8->C8_ITEM })
TRCell():New(oSection11,"dProduto"      ,"SC8",STR0014           ,PesqPict("SC8","C8_CODPROD")     ,15               ,/*lPixel*/,{|| SC8->C8_CODPROD })
TRCell():New(oSection11,"cDescProd"     ,"SC8",STR0015           ,PesqPict("SC8","C8_DESCRI")      ,60               ,/*lPixel*/,{|| SC8->C8_DESCRI},,.T.)
TRCell():New(oSection11,"cUnidade"      ,"SC8",STR0016           ,PesqPict("SC8","C8_CODUM")       ,2                ,/*lPixel*/,{|| SC8->C8_CODUM })
TRCell():New(oSection11,"nQtdPed"       ,"SC8",STR0017           ,PesqPict("SC8","C8_QUANT")       ,14               ,/*lPixel*/,{|| SC8->C8_QUANT },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nSaldSol"      ,"SC8",STR0018           ,PesqPict("SC8","C8_UNSVEN")      ,14               ,/*lPixel*/,{|| SC8->C8_QUANT - SC8->C8_QUJE },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"cSolComp"      ,"SC8",STR0022           ,PesqPict("SC8","C8_NUMSC")       ,6                ,/*lPixel*/,{|| SC8->C8_NUMSC })
TRCell():New(oSection11,"nVlUnit"       ,"SC8",STR0019           ,PesqPict("SC8","C8_PRCUNI")      ,14               ,/*lPixel*/,{|| SC8->C8_PRCUNI },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nVlTotal"      ,"SC8",STR0020           ,PesqPict("SC8","C8_TOTAL")       ,14               ,/*lPixel*/,{|| (SC8->C8_QUANT - SC8->C8_QUJE) * SC8->C8_PRCUNI },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"cObs"          ,"SC8",STR0021           ,PesqPict("SC8","C8_OBS")         ,30               ,/*lPixel*/,{|| SC8->C8_OBS},,.T.)

oSection11:SetTotalText(STR0007)
TRFunction():New(oSection11:Cell("nVlTotal")	,/* cID */,"SUM",,"",PesqPict("SC8","C8_TOTAL"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  30/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local cFilCod    := xFilial("SC8")
Local lImpSec1   := .T.
Local lImpTotal  := .F.  

DbSelectArea("SC8")
DbSetOrder(1)

DbSelectArea("SC7") 
DbSetOrder(1)
DbSeek( xFilial("SC7") + mv_par01, .T. )

oSec1:Init()

While SC7->(!Eof()) .And. SC7->C7_FILIAL == cFilCod .And. SC7->C7_NUMPED <= mv_par02

	If !(SC7->C7_NUMPED >= mv_par01) .Or.;
		!(DTOS(SC7->C7_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SC7->C7_EMISSAO) <= DTOS(mv_par04)) .Or.;
		(SC7->C7_STATUS <> AllTrim(Str(mv_par11)) .And. mv_par11 <> 4)
		SC7->(DbSkip())
		Loop
	EndIf
	
	lImpSec1 := .T.
	
	If SC8->(DbSeek(cFilCod+SC7->C7_NUMPED))
		oSec11:Init()
		While SC8->(!Eof()) .And. SC8->C8_FILIAL == cFilCod .And. SC8->C8_NUMPED == SC7->C7_NUMPED
			If	!(SC8->C8_PESSOA  >= mv_par05 .And. SC8->C8_PESSOA  <= mv_par06) .Or.;
				!(SC8->C8_CODPROD >= mv_par07 .And. SC8->C8_CODPROD <= mv_par08) .Or.;
				!(SC8->C8_NUMSC   >= mv_par09 .And. SC8->C8_NUMSC   <= mv_par10)
				SC8->(DbSkip())
				Loop
			EndIf
			If lImpSec1
				oSec1:PrintLine()
				lImpSec1 := .F.
			EndIf
			oSec11:PrintLine()
			lImpTotal := .T.
			
			SC8->(DbSkip())
		EndDo
		If lImpTotal
			oSec11:Finish()
			lImpTotal := .F.
		EndIf
		
	EndIf
	SC7->(DbSkip())
EndDo
oSec1:Finish()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C020Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C020Imp(ExpL1,ExpC1,ExpC2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC2 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C020Imp(lEnd,wnRel,Tamanho)

Local cCabec1:= " "
Local cCabec2:= " "
Local nLin   := 080
Local cNomArq:= CriaTrab("",.F.)
Local aStru  := {}
Local oSetPrint:= GetObjPrinter()
Local nTotPed := 0
Local nTotAl := 0
Local aDescPro := {}
Local aObs     := {}
Local nTam     := 0
Local nX

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUM. PEDIDO         EMISSAO   FORNECEDOR

cCabec1:= OemToAnsi(STR0005) //NUM. PEDIDO         EMISSAO   FORNECEDOR

DbSelectArea("SA1")
DbSetOrder(1)

Aadd( aStru,{ "TRB_NUMPED" ,"C", 6,0})
Aadd( aStru,{ "TRB_EMISSA" ,"D", 8,0})
Aadd( aStru,{ "TRB_CODPRO" ,"C",15,0})
Aadd( aStru,{ "TRB_DESCRI" ,"C",100,0})
Aadd( aStru,{ "TRB_CODUM"  ,"C", 2,0})
Aadd( aStru,{ "TRB_QUANT"  ,"N",14,5}) //2
Aadd( aStru,{ "TRB_QUJE"   ,"N",14,5}) //2
Aadd( aStru,{ "TRB_NUMSC"  ,"C", 6,0})
Aadd( aStru,{ "TRB_PESSOA" ,"C", 6,0})
Aadd( aStru,{ "TRB_PRCUNI" ,"N", 14,5}) //2
Aadd( aStru,{ "TRB_TOTAL"  ,"N", 14,2})
Aadd( aStru,{ "TRB_ITEM"   ,"C", 2,0})
Aadd( aStru,{ "TRB_OBS"    ,"C", TamSX3("C8_OBS")[1],0})

cNomArq := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
IndRegua("TRB",cNomArq,"TRB_NUMPED",,,OemToAnsi(STR0004)) //"Indexando Arquivo..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega Arquivo de Trabalho			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SM2C020TRB()

DbSelectArea("TRB")
DbGotop()

SetRegua(RecCount()) // Total de Elementos da Regua

oSetPrint:SendPrtInfo()

While TRB->(!Eof())
	If lEnd
		nLin++
		@ PROW()+1,001 PSAY OemToAnsi(STR0003) // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If nLin > 60
		Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
		nLin:= 8
	EndIf

	@ nLin, 00 PSAY AllTrim( TRB->TRB_NUMPED )
	@ nLin, 20 PSAY DToC(TRB->TRB_EMISSA)
	If SA1->(DbSeek(xFilial("SA1")+TRB->TRB_PESSOA))
		@ nLin, 30 PSAY SubStr(SA1->A1_NOME,1,40)
	EndIf
	nLin++
	nLin++
	
	@ nLin, 00 PSAY STR0008//"ITENS DO PEDIDO"
	nLin++
	nLin++
	
	//				 0        1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
	//				 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456//	
	//				 ITEM PRODUTO         DESCRICAO                                                    UN.            QUANT.PED                SALDO SOLIC.            VL. UNIT.            VL. TOTAL OBS
	//				 ---- --------------- ------------------------------------------------------------ --  -------------------- -------------------- ------ -------------------- -------------------- ------------------------------
	@ nLin, 00 PSAY STR0002
	nLin++
	@ nLin, 00 PSAY "---- --------------- ------------------------------------------------------------ --  -------------------- -------------------- ------ -------------------- -------------------- ------------------------------"
	nLin++

	cNumPed:= TRB->TRB_NUMPED
	
	While TRB->(!Eof()) .And. TRB->TRB_NUMPED == cNumPed	
		nSaldo:= TRB->TRB_QUANT-TRB->TRB_QUJE
		If nSaldo < 0
			nSaldo:= 0
		EndIf
		
		aDescPro := QuebraTexto(TRB->TRB_DESCRI, 60, Space(1))
		aObs     := QuebraTexto(TRB->TRB_OBS, 30, Space(1))
		nX := 1
		    
		@ nLin,000 PSay TRB->TRB_ITEM
	    @ nLin,005 PSay TRB->TRB_CODPRO
		@ nLin,021 PSay aDescPro[nX]
		@ nLin,082 PSay TRB->TRB_CODUM
		@ nLin,086 PSay Transform(TRB->TRB_QUANT,"@E 99,999,999,999.99999") // "@E 99,999,999,999.99"
		@ nLin,107 PSay Transform(nSaldo,"@E 99,999,999,999.99999") //104 "@E 99,999,999,999.99"
		@ nLin,128 PSay TRB->TRB_NUMSC
		@ nLin,135 PSay Transform(TRB->TRB_PRCUNI,"@E 99,999,999,999.99999") //130 "@E 9,999,999,999,999.99"
		@ nLin,156 PSay Transform(TRB->TRB_TOTAL,"@E 9,999,999,999,999.99")
		@ nLin,177 PSay aObs[nx] //172

		If Len(aDescPro) > nTam
			nTam := Len(aDescPro)
		EndIf

		If Len(aObs) > nTam
			nTam := Len(aObs)
		EndIf

		While nx < nTam
			If nLin > 60
			   nLin := Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
			   nLin++

				@ nLin, 00 PSAY STR0002
				nLin++
				@ nLin, 00 PSAY "---- --------------- ------------------------------------------------------------ --  ----------------- ----------------- ------ --------------------- -------------------- ------------------------------"
				nLin++
			EndIf 

			nLin++
			nX++
			If nx <= Len(aDescPro)
				@ nLin,021 PSay aDescPro[nx]
			EndIf
			If nx <= Len(aObs)
				@ nLin,177 PSay aObs[nx]
			EndIf
		EndDo
		
		nTotPed += TRB->TRB_TOTAL
		
		TRB->(DbSkip()) 
		nLin++
		
		If nLin > 60
		   nLin := Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
		   nLin++
		   
			@ nLin, 00 PSAY STR0002
			nLin++
			@ nLin, 00 PSAY "---- --------------- ------------------------------------------------------------ --  ----------------- ----------------- ------ --------------------- -------------------- ------------------------------"
			nLin++
		EndIf 
	EndDo
	nLin++
	
	If nLin > 60
	   nLin := Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
	EndIf 
	
	@ nLin,000 PSAY STR0007+ Transform(nTotPed,"@E 9,999,999,999,999.99")//"TOTAL PEDIDO: "
	nLin++ 
	@ nLin,000 PSAY __PrtThinLine()
	nLin++
	
	nTotal += nTotPed
	nTotPed := 0
	IncRegua()
EndDo

If nLin > 60
   nLin := Cabec(,cCabec1,cCabec2,wnrel,Tamanho)
   nLin++
EndIf 

@nLin,000 PSAY STR0006 + " " + Transform(nTotal,"@E 9,999,999,999,999.99")//"TOTAL GERAL: "
nLin++

If nLin <> 80
	Roda()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui o arquivo de Trabalho  								        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbCloseArea()
Ferase(cNomArq+GetDBExtension())
Ferase(cNomArq+OrdBagExt())

DbSelectArea("SC7") 
DbSetOrder(1)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C020TRB³ Autor ³ Eduardo de Souza      ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega arquivo de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C020TRB()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C020TRB()
Local cFilCod := xFilial("SC8")

DbSelectArea("SC8")
DbSetOrder(1)

DbSelectArea("SC7") 
DbSetOrder(1)
DbSeek( xFilial("SC7") + mv_par01, .T. )

While SC7->(!Eof()) .And. SC7->C7_FILIAL == cFilCod .And. SC7->C7_NUMPED <= mv_par02

	If !(SC7->C7_NUMPED >= mv_par01) .Or.;
		!(DTOS(SC7->C7_EMISSAO) >= DTOS(mv_par03) .And. DTOS(SC7->C7_EMISSAO) <= DTOS(mv_par04)) .Or.;
		(SC7->C7_STATUS <> AllTrim(Str(mv_par11)) .And. mv_par11 <> 4)
		SC7->(DbSkip())
		Loop
	EndIf

	If SC8->(DbSeek(cFilCod+SC7->C7_NUMPED))
		While SC8->(!Eof()) .And. SC8->C8_FILIAL == cFilCod .And. SC8->C8_NUMPED == SC7->C7_NUMPED
			If	!(SC8->C8_PESSOA  >= mv_par05 .And. SC8->C8_PESSOA  <= mv_par06) .Or.;
				!(SC8->C8_CODPROD >= mv_par07 .And. SC8->C8_CODPROD <= mv_par08) .Or.;
				!(SC8->C8_NUMSC   >= mv_par09 .And. SC8->C8_NUMSC   <= mv_par10)
				SC8->(DbSkip())
				Loop
			EndIf
				
			RecLock("TRB",.T.)
			TRB->TRB_NUMPED := SC7->C7_NUMPED
			TRB->TRB_ITEM   := SC8->C8_ITEM
			TRB->TRB_EMISSAO:= SC7->C7_EMISSAO
			TRB->TRB_CODPROD:= SC8->C8_CODPROD
			TRB->TRB_DESCRI := SC8->C8_DESCRI
			TRB->TRB_CODUM  := SC8->C8_CODUM
			TRB->TRB_QUANT  := SC8->C8_QUANT
			TRB->TRB_QUJE   := SC8->C8_QUJE
			TRB->TRB_NUMSC  := SC8->C8_NUMSC			
			TRB->TRB_PESSOA := SC8->C8_PESSOA
			TRB->TRB_PRCUNI := SC8->C8_PRCUNI
			TRB->TRB_TOTAL  := ( SC8->C8_QUANT - SC8->C8_QUJE ) * SC8->C8_PRCUNI
			TRB->TRB_OBS    := SC8->C8_OBS
			MsUnlock()
			SC8->(DbSkip())
		EndDo	
	EndIf
	SC7->(DbSkip())
EndDo		

Return		