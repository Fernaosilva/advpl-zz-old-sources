#INCLUDE "TmsR010.ch"
#include 'Protheus.ch'

#define PDCODIGO		1
#define PDPEDIDO		2
#define PDITEM			3
#define PDBLCRED		4
#define PDCLIENTE		5
#define PDLOJA			6
#define PDNREDUZ		7
#define PDPRODUTO		8
#define PDQTDLIB		9
#define PDPRCVEN		10
#define PDSERVIC		11      
#define PBLOQUEIO		12              

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR010   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³30/05/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos Documentos com Bloqueio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR010()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR010R3()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local oBloqueio
Local oItens
Local cAliasQry   := GetNextAlias()

oReport := TReport():New("TMSR010",STR0015,"TMR010", {|oReport| ReportPrint(oReport,cAliasQry)},STR0014)
oReport:SetTotalInLine(.F.)
Pergunte("TMR010",.F.)

oBloqueio := TRSection():New(oReport,STR0016,{"SC9"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oBloqueio:SetPageBreak(.T.)
oBloqueio:SetTotalInLine(.F.)
TRCell():New(oBloqueio,"BLOQUEIO"	,"   ",STR0017,/*Picture*/,10,/*lPixel*/,{|| IIf(Empty((cAliasQry)->C9_BLCRED),STR0019,STR0020) })
TRCell():New(oBloqueio,"C9_LOTNFC"	,"SC9",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oItens := TRSection():New(oBloqueio,STR0021,{"SC9","SA1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItens:SetTotalInLine(.F.)
TRCell():New(oItens,"C9_PEDIDO"	,"SC9",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"C9_ITEM"		,"SC9",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"TPBLQ"		,"   ",STR0023,/*Picture*/,02,/*lPixel*/,{|| IIf(Empty((cAliasQry)->C9_BLCRED),(cAliasQry)->C9_BLTMS,(cAliasQry)->C9_BLCRED)})
TRCell():New(oItens,"DESCRIBLQ"	,"   ",STR0024,/*Picture*/,32,/*lPixel*/,{|| IIf(!Empty((cAliasQry)->X5_DESCRI),(cAliasQry)->X5_DESCRI,TMR010Desc((cAliasQry)->C9_BLCRED))})
TRCell():New(oItens,"C9_CLIENTE"	,"SC9",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"C9_LOJA"		,"SC9",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"A1_NREDUZ"	,"SA1",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"C9_PRODUTO"	,"SC9",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"C9_QTDLIB"	,"SC9",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasQry)

Local cWhere  :=  ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatorio da secao Bloqueios                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):BeginQuery()

cWhere := "%"
If mv_par03 = 1 //Bloqueio por Credito
	cWhere += " AND C9_BLCRED <> '' AND C9_BLCRED <> '10'"
ElseIf mv_par03 = 2 //Bloqueio por Transporte
	cWhere += " AND C9_BLTMS <> ''"
EndIf	
cWhere += "%"

	BeginSql Alias cAliasQry	
	
		SELECT C9_LOTNFC, C9_PEDIDO, C9_ITEM, C9_BLTMS, C9_BLCRED, X5_DESCRI, C9_CLIENTE, C9_LOJA, A1_NREDUZ,
       	    C9_PRODUTO, C9_QTDLIB

		FROM %table:SC9% SC9

		JOIN %table:SA1% SA1 ON
		A1_FILIAL = %xFilial:SA1%
		AND C9_CLIENTE = A1_COD
		AND C9_LOJA = A1_LOJA
		AND SA1.%NotDel%

		LEFT JOIN %table:SX5% SX5 ON
		X5_FILIAL = %xFilial:SX5%
		AND X5_TABELA = 'M2'
		AND X5_CHAVE = C9_BLTMS
		AND SX5.%NotDel%

		WHERE C9_FILIAL = %xFilial:SC9%
		AND C9_LOTNFC >= %Exp:mv_par01%
		AND C9_LOTNFC <= %Exp:mv_par02%		
		AND C9_LOTNFC <> ' '
		AND SC9.%NotDel%
		%Exp:cWhere%

	EndSql

oReport:Section(1):EndQuery()

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->C9_LOTNFC+(cAliasQry)->C9_PEDIDO == cParam },{ || (cAliasQry)->C9_LOTNFC+(cAliasQry)->C9_PEDIDO })

oReport:Section(1):Print()

oReport:SetMeter(SC9->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMR010Desc³ Autor ³ Rodolfo K. Rosseto    ³ Data ³30.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Descricao dos Bloqueios de Credito               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMR010Desc(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Bloqueio de Credito                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMR010Desc(cCodBlq)

Local cDesc := ""

Default cCodBlq := ""

If cCodBlq == "01"
	cDesc := STR0030 //"BLOQUEIO DE CREDITO POR VALOR"
ElseIf cCodBlq == "04"
	cDesc := STR0031 //"VENCTO DO LIMITE DE CREDITO"
ElseIf cCodBlq == "05"
	cDesc := STR0032 //"BLOQUEIO DE CREDITO POR ESTORNO"
ElseIf cCodBlq == "06"
	cDesc := STR0033 //"BLOQUEIO DE CREDITO POR RISCO"
ElseIf cCodBlq == "09"
	cDesc := STR0034 //"REJEICAO DE CREDITO"
EndIf

Return cDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR010R3³ Autor ³ Alex Egydio           ³ Data ³21.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime os pedidos com bloqueio de credito por Lote de     ³±±
±±³          ³ Nota Fiscal de Entrada do Cliente.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR010R3(ExpA1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Vetor com pedidos bloqueados                       ³±±
±±³          ³ ExpC1 = Nr. do lote de entrada de notas fiscais do cliente ³±±
±±³          ³         ou numero da solicitacao de frete.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR010R3( aPedidoRel, cCodigo )
//-- Variaveis genericas
Local bWhile
Local wnrel   := 'TMSR010'			//-- Nome do Arquivo utilizado no Spool
Local cDesc1  := STR0001 //'Impressao de Documentos com bloqueio'
Local cDesc2  := ''
Local cDesc3  := ''
Local Tamanho := 'M' // P/M/G
Local nBloqueio := 0  

Private cString := 'SC9' 			//-- Alias utilizado na Filtragem
Private aReturn := { STR0002, 1,STR0003, 1, 2, 1, '',1 } //'Zebrado'###'Administracao' //'Zebrado'###'Administracao'
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)
Private nLastKey:= 0					//-- Controla o cancelamento da SetPrint e SetDefault
Private Titulo  := STR0004 //'Documentos com bloqueio'
Private lEnd    := .F.				//-- Controle de cancelamento do relatorio
Private nomeprog:= 'TMSR010'

DEFAULT aPedidoRel	:= {}
DEFAULT cCodigo	:= ''

PutSx1( "TMR010", "03","Bloqueio ?","Bloqueio ?","Block ?","mv_ch3","N" ,1,0,0,"C","","","","","mv_par03","Crédito","Crédito","Credit ","","Transporte","Transporte","Carry","Credito/Transp.","Credito/Transp.","Credit/Transp.")

If Empty( aPedidoRel ) .And. Empty( cCodigo )
	If	!Pergunte('TMR010', .T.)
		Return NIL
	EndIf

	cCodIni := mv_par01
	cCodFim := mv_par02
	nBloqueio := mv_par03
Else
	cCodIni := cCodFim := cCodigo
	nBloqueio := mv_par03
EndIf

If	Empty( aPedidoRel )
	//-- Procura pedidos com bloqueio de credito.
	SC9->( DbSetOrder( 8 ) )	//-- C9_FILIAL + C9_LOTNFC + C9_PEDIDO + C9_ITEM
	bWhile := { || SC9->( ! Eof() .And. SC9->C9_FILIAL == xFilial('SC9') .And. SC9->C9_LOTNFC <= cCodFim ) }
	
	SC9->( MsSeek( xFilial('SC9') + cCodIni, .T. ) )
	
	While Eval( bWhile )
		If	! Empty( SC9->C9_LOTNFC )       
			//-- se nBloqueio = 1 - lista bloqueio de credito
			If	nBloqueio = 1 .And.;
			   ! Empty( SC9->C9_BLCRED ) .And. SC9->C9_BLCRED != '10'
				Aadd( aPedidoRel, { SC9->C9_LOTNFC, SC9->C9_PEDIDO, SC9->C9_ITEM, SC9->C9_BLCRED, SC9->C9_CLIENTE, SC9->C9_LOJA, Posicione('SA1', 1, xFilial('SA1') + SC9->C9_CLIENTE + SC9->C9_LOJA, 'A1_NREDUZ'), SC9->C9_PRODUTO, SC9->C9_QTDLIB, SC9->C9_PRCVEN, SC9->C9_SERVIC ,"CREDITO"} )
			//-- se nBloqueio = 2 - lista bloqueio de transporte
			ElseIf	nBloqueio = 2 .And.;
			   ! Empty( SC9->C9_BLTMS ) 
				Aadd( aPedidoRel, { SC9->C9_LOTNFC, SC9->C9_PEDIDO, SC9->C9_ITEM, SC9->C9_BLTMS, SC9->C9_CLIENTE, SC9->C9_LOJA, Posicione('SA1', 1, xFilial('SA1') + SC9->C9_CLIENTE + SC9->C9_LOJA, 'A1_NREDUZ'), SC9->C9_PRODUTO, SC9->C9_QTDLIB, SC9->C9_PRCVEN, SC9->C9_SERVIC, "TRANSPORTE" } )
			//-- se nBloqueio = 3 - lista bloqueio de credito e de transporte
			ElseIf	nBloqueio == 3
				If !Empty( SC9->C9_BLCRED) .And. SC9->C9_BLCRED != '10'
					Aadd( aPedidoRel, { SC9->C9_LOTNFC, SC9->C9_PEDIDO, SC9->C9_ITEM, SC9->C9_BLCRED, SC9->C9_CLIENTE, SC9->C9_LOJA, Posicione('SA1', 1, xFilial('SA1') + SC9->C9_CLIENTE + SC9->C9_LOJA, 'A1_NREDUZ'), SC9->C9_PRODUTO, SC9->C9_QTDLIB, SC9->C9_PRCVEN, SC9->C9_SERVIC,"CREDITO"} )
				EndIf
				If ! Empty( SC9->C9_BLTMS )
					Aadd( aPedidoRel, { SC9->C9_LOTNFC, SC9->C9_PEDIDO, SC9->C9_ITEM, SC9->C9_BLTMS,  SC9->C9_CLIENTE, SC9->C9_LOJA, Posicione('SA1', 1, xFilial('SA1') + SC9->C9_CLIENTE + SC9->C9_LOJA, 'A1_NREDUZ'), SC9->C9_PRODUTO, SC9->C9_QTDLIB, SC9->C9_PRCVEN, SC9->C9_SERVIC,"TRANSPORTE"} )
      		EndIf
			EndIf
		EndIf
		SC9->( DbSkip() )
	EndDo

EndIf

If	Empty( aPedidoRel )
	Help(' ', 1, 'TMSR01001')			//-- Nao encontrou pedidos com bloqueio de credito (SC9)
	Return NIL
EndIf

// Classifica os dados do array pelo tipo de bloqueio, codigo, pedido e item           

ASort( aPedidoRel,,,{|x,y| x[ PBLOQUEIO ] + x[ PDCODIGO ] + x[ PDPEDIDO ] + x[PDITEM] < y[ PBLOQUEIO ]+ y[ PDCODIGO ] + y[ PDPEDIDO ] + y[PDITEM]})


//-- Envia para a SetPrinter
wnrel:=SetPrint(cString,wnrel,'',Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| TMSR010Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,aPedidoRel)},Titulo)

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR010Imp³ Autor ³ Alex Egydio           ³ Data ³21.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de pedidos bloqueados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR010Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho,aPedidoRel)

Local cCodigo	:= ''
Local cBloqueio := space (11)
Local nCntFor

Private cbCont	:= 00
Private Cbtext	:= Space( 10 )
Private li		:= 80

Private m_pag	:= 01
Private nTipo	:= IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private nOrdem	:= aReturn[8]
Private Cabec1:= '   '	+	PadR(Posicione('SX3',2,'C9_PEDIDO'	,'X3Titulo()'),06) + '  ' + ;
									PadR(Posicione('SX3',2,'C9_ITEM'		,'X3Titulo()'),04) + ' ' + ;
									Padr(STR0013,37) + ;			//"Cod/Descricao do bloqueio"
									PadR(Posicione('SX3',2,'C9_CLIENTE'	,'X3Titulo()'),07) + ' ' + ;
                           PadR(Posicione('SX3',2,'C9_LOJA'		,'X3Titulo()'),04) + ' ' + ;
									PadR(Posicione('SX3',2,'A1_NREDUZ'	,'X3Titulo()'),20) + '  ' + ;
									PadR(Posicione('SX3',2,'C9_PRODUTO'	,'X3Titulo()'),15) + '  ' + ;
									Posicione('SX3',2,'C9_QTDLIB'	,'X3Titulo()')

//                 0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//                 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Private Cabec2	:= ''
Private Cabec3	:= ''

SetRegua(Len(aPedidoRel))

For nCntFor := 1 To Len(aPedidoRel)
	If lEnd
		@ Prow()+1,001 PSAY STR0005 //'CANCELADO PELO OPERADOR'
		Exit
	EndIf
	IncRegua()

	If li > 55 .Or. cCodigo != aPedidoRel[ nCntFor, PDCODIGO ] .Or. cbloqueio !=aPedidoRel[ nCntFor, PBLOQUEIO ]
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
		cCodigo := aPedidoRel[ nCntFor, PDCODIGO ]   
		cBloqueio := aPedidoRel[ nCntFor, PBLOQUEIO ]           
		@ Li, 03 PSay STR0006 + aPedidoRel[ nCntFor, PBLOQUEIO ]        //'Tipo de bloqueio : 
      Li ++
		@ Li, 03 PSay Posicione('SX3',2,'C9_LOTNFC','X3Titulo()') + '     : ' + cCodigo		
		Li += 2

	Endif

	@ Li, 03 PSay aPedidoRel[ nCntFor, PDPEDIDO	]
	@ Li, 11 PSay aPedidoRel[ nCntFor, PDITEM		]
	@ Li, 16 Psay aPedidoRel[ nCntFor, PDBLCRED	]
	If aPedidoRel[ nCntFor, PBLOQUEIO	] == "CREDITO"
	   If      aPedidoRel[ nCntFor, PDBLCRED	] == "01"
              @ Li, 20 Psay STR0007 //"Bloqueio de Credito por Valor"
	   ElseIf  aPedidoRel[ nCntFor, PDBLCRED	] == "04"
              @ Li, 20 Psay STR0008 //"Vencto do Limite de Credito"
	   ElseIf  aPedidoRel[ nCntFor, PDBLCRED	] == "05"
              @ Li, 20 Psay STR0009 //"Bloqueio de Credito por Estorno"
	   ElseIf  aPedidoRel[ nCntFor, PDBLCRED	] == "06"
              @ Li, 20 Psay STR0010 //"Bloqueio de Credito por Risco"
	   ElseIf  aPedidoRel[ nCntFor, PDBLCRED	] == "09"
              @ Li, 20 Psay STR0011 //"Rejeicao de Credito"
      Else        
              @ Li, 20 Psay STR0012 //"A cadastrar"   
      Endif
   Elseif     aPedidoRel[ nCntFor, PBLOQUEIO	] == "TRANSPORTE"     
              @ Li, 20 Psay Left(Posicione("SX5",1,xFilial("SX5")+"M2"+ aPedidoRel[ nCntFor, PDBLCRED	],"X5_DESCRI"),31)   
   Endif           
            
	@ Li, 53 Psay aPedidoRel[ nCntFor, PDCLIENTE	]
	@ Li, 61 Psay aPedidoRel[ nCntFor, PDLOJA		]
	@ Li, 66 Psay aPedidoRel[ nCntFor, PDNREDUZ	]
	@ Li, 88 Psay aPedidoRel[ nCntFor, PDPRODUTO	]
	@ Li,105 Psay aPedidoRel[ nCntFor, PDQTDLIB	] Picture PesqPictQt('C9_QTDLIB')
	
	Li += 1

Next

If	li != 80
	Roda(cbCont,cbText,Tamanho)
EndIf

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return NIL