#INCLUDE "CALA52.ch"
#INCLUDE "TOPCONN.CH"

Template Function CALA52()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                             ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03	Do Pedido                                              ³
//³ MV_PAR04	Ate o Pedido                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local t, iGrid                                             
Local cTab_Cor := GetMv("MV_TABCOR")
cPerg := "CALA52"

CHKTEMPLATE("CAL")

GeraX1()

IF !Pergunte(cPerg,.T.)
	return
ENDIF

cTitulo	:= STR0001 //"Emissao de Vendas"
Wnrel		:= "CALA52"
cDesc1  	:= STR0002 //"Emite Vendas"
cDesc2  	:= ""
cDesc3  	:= ""
vCol		:= {}
NumPage	:= 1 // Variavel numero de pagina
ValGrad	:= 1 // Variavel para verificacao da quantidade de itens impresso na pagina

// DEFINICAO COLUNAS DE IMPRESSAO DO GRADE

AADD(Vcol,{14,35})
AADD(Vcol,{15,130})
AADD(Vcol,{16,230})
AADD(Vcol,{17,330})
AADD(Vcol,{18,430})
AADD(Vcol,{19,530})
AADD(Vcol,{20,630})
AADD(Vcol,{21,730})
AADD(Vcol,{22,830})
AADD(Vcol,{23,930})
AADD(Vcol,{24,1030})
AADD(Vcol,{25,1130})
AADD(Vcol,{26,1230})
AADD(Vcol,{27,1330})
AADD(Vcol,{28,1430})
AADD(Vcol,{29,1530})
AADD(Vcol,{30,1630})
AADD(Vcol,{31,1730})
AADD(Vcol,{32,1830})
AADD(Vcol,{33,1930})
AADD(Vcol,{34,2030})
AADD(Vcol,{35,2130})    // ALTERADO PARA IMPRESSORA ORTOPASSO
AADD(Vcol,{36,2230})
AADD(Vcol,{37,2330})
AADD(Vcol,{38,2430})
AADD(Vcol,{39,2530})


// +------------------------------+
// |    Definicao de fontes       |
// +------------------------------+
// nome            	/lar/alt/fromuser/bold/italic/underline/
oFont1 		:= TFont():New("Arial"      	  	,09,08,,.F.,,,,,.F.) //
oFont2 		:= TFont():New("Arial"      	  	,09,10,,.F.,,,,,.F.) //Conteudo dos Campos
oFont3Bold	      := TFont():New("Arial Black"	  	,09,20,,.T.,,,,,.F.) //Titulo Relatorio
oFont4Bold	      := TFont():New("Arial Black"	  	,10,13,,.T.,,,,,.F.) //Titulo Itens
oFont4 		:= TFont():New("Arial"      	  	,09,12,,.T.,,,,,.F.) //Dados do Recibo de Entrega
oFont5 		:= TFont():New("Arial"      	  	,09,18,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont6 		:= TFont():New("Arial"      	  	,09,14,,.T.,,,,,.F.) //Codigo de Compensação do Banco
oFont7 		:= TFont():New("Arial"           	,09,10,,.T.,,,,,.F.) //Conteudo dos Campos em Negrito
oFont8 		:= TFont():New("Arial"           	,09,09,,.F.,,,,,.F.) //Dados do Cliente
oFont9 		:= TFont():New("Times New Roman" 	,09,10,,.T.,,,,,.F.) //Linha Digitavel
oFont10		:= TFont():New("Arial"      	  	,09,08,,.F.,,.T.,,,.F.) //

DbSelectArea("SE4")
dbSetOrder(1)
DbSelectArea("SA4")
dbSetOrder(1)
DbSelectArea("SA3")
DbSetOrder(1)
DbSelectArea("SC6")
DbSetOrder(1) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO

// +------------------------------+
// |  Seleciona Pedidos de venda  |
// +------------------------------+

cSql := "SELECT SC5.C5_NUM,SC5.C5_EMISSAO,SC5.C5_VEND1,SC5.C5_CONDPAG,SC5.C5_TRANSP,SC5.C5_REDESP,"
cSql += "SC5.C5_COMIS1,SC5.C5_TIPO,SC5.C5_DESCFI,SC5.C5_TPFRETE,"
cSql += "SA1.A1_CGC,SA1.A1_INSCR,SA1.A1_NOME,SA1.A1_END,SA1.A1_BAIRRO,SA1.A1_MUN,SA1.A1_EST,SA1.A1_CEP,SA1.A1_TEL,"
cSql += "SA1.A1_ENDENT,SA1.A1_MUNE,SA1.A1_ESTE,SA1.A1_CEPE,"
cSql += "SA1.A1_ENDCOB,SA1.A1_MUNC,SA1.A1_ESTC,SA1.A1_CEPC "
cSql += "FROM " + RetSQLName("SA1") + " SA1, "
cSql += RetSQLName("SC5") + " SC5 "
cSql += "WHERE SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' AND "
cSql += "SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' AND "
cSql += "SA1.D_E_L_E_T_ <> '*' AND "
cSql += "SC5.D_E_L_E_T_ <> '*' AND "
cSql += "SC5.C5_EMISSAO BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "' AND "
cSql += "SC5.C5_NUM BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cSql += "SC5.C5_CLIENTE=SA1.A1_COD AND SC5.C5_LOJACLI=SA1.A1_LOJA "
cSql += "ORDER BY SC5.C5_NUM"
TCQUERY cSql NEW ALIAS "PED"

oPrn:=TMSPrinter():New()
oprn:setup()
DbSelectArea("PED")
DbGoTop()

WHILE !EOF()
	IF ValGrad == 1
		NumPage := 1
		_LinGrid 	:= 1130
		DbSelectArea("PED")
		cabeped()
	endif
	
	// +-----------------------------------------+
	// |  Seleciona itens dos pedidos de venda   |
	// +-----------------------------------------+
	
	cSql := "SELECT SC6.C6_NUM,SC6.C6_LINGRD,SC6.C6_PRODUTO,SC6.C6_QTDVEN,SC6.C6_PRCVEN,SC6.C6_VALOR,SC6.C6_DESCRI,SC6.C6_PEDCLI,SC6.C6_DESCONT,SC6.C6_COMIS1,SC6.C6_VALDESC, SC6.C6_TES  "
	cSql += "FROM " + RetSQLName("SC6") + " SC6 "
	cSql += "WHERE SC6.C6_FILIAL = '" + XFILIAL("SC6") + "' AND "
	cSql += "SC6.D_E_L_E_T_ <> '*' AND "
	cSql += "SC6.C6_NUM= '" + PED->C5_NUM + "' "
	cSql += "ORDER BY SC6.C6_ITEM,SC6.C6_PRODUTO,SC6.C6_PRCVEN"
	TCQUERY cSql NEW ALIAS "PED2"
	
	DBSelectArea("PED2")
	DbGoTop()
	_totger		:= 0
	_qtdger		:= 0
	_totgerlq   := 0
	_S 			:= 0
	
	
	// +-----------------------------------------+
	// |     posiciona nos itens do pedido       |
	// +-----------------------------------------+
	
	DO WHILE !EOF()
		DbSelectArea("PED2")
		_c6_codprod := ALLTRIM(PED2->C6_PRODUTO)
		_c6_prcven  := PED2->C6_PRCVEN+PED2->C6_VALDESC
		_c6_totval	:= 0
		_c6_totliq  := 0
		_c6_qtdven  := 0
		_c6_LINGRD  := PED2->C6_LINGRD
		_c6_tes    := " "
		_vNum		:= {}
		
		do while left(PED2->C6_PRODUTO,10) = left(_c6_codprod,10) .AND. PED2->C6_PRCVEN+PED2->C6_VALDESC = _c6_prcven .AND. PED2->C6_LINGRD = _c6_LINGRD
			_c6_codcor  := RIGHT(LEFT(PED2->C6_PRODUTO,10),3)
			_c6_descor  := " "
			_c6_qtdven  := _c6_qtdven+PED2->C6_QTDVEN
			_c6_prcven  := PED2->C6_PRCVEN+PED2->C6_VALDESC
			_c6_valor 	:= (PED2->C6_PRCVEN+PED2->C6_VALDESC)*PED2->C6_QTDVEN
			_c6_valorlq := PED2->C6_PRCVEN*PED2->C6_QTDVEN
			_c6_numero	:= RIGHT(alltrim(PED2->C6_produto),2)
			_c6_descri  := LEFT(PED2->C6_DESCRI,LEN(ALLTRIM(PED2->C6_DESCRI))-3)
			_c6_totliq  := _c6_totliq+_c6_valorlq
			_c6_totval  := _c6_totval+_c6_valor
			_c6_LINGRD  := PED2->C6_LINGRD
			_c6_tes     := PED2->C6_TES
			
			AADD(_vNum,{val(_c6_numero),PED2->C6_QTDVEN})
			
			IF !EMPTY(ALLTRIM(PED2->C6_PEDCLI)) .AND. _S <> 1
				oprn:say(0240,0350,PED2->C6_PEDCLI,oFont9,100)
				_S := 1
			ENDIF
			dbskip()
		enddo
		
		oprn:say(_linGrid-40,0050,left(_c6_codprod,7),oFont9,100)
		oprn:say(_linGrid-40,0250,_c6_descri,oFont9,100)
		oprn:say(_linGrid-40,1120,_c6_codcor,oFont9,100)
		
		oprn:say(_linGrid-40,1250,Posicione("SBV",1,xfilial("SBV")+cTab_Cor+_c6_codcor,"BV_DESCRI"),oFont9,100)
		oprn:say(_linGrid-40,1900,_c6_TES,oFont9,100)
		oprn:say(_linGrid-40,2150,transform(_c6_prcven,"@E 999,999,999.99"),oFont9,100)
		oprn:say(_linGrid-40,2350,transform(_c6_qtdven,"@E 9,999"),oFont9,100)
		oprn:say(_linGrid-40,2550,transform(_c6_totval,"@E 999,999,999.99"),oFont9,100)
		
		oPrn:Line(_LinGrid,0030,_LinGrid,3230)
		for iGrid:=130 to 3130 step 100
			oPrn:Line(_LinGrid,iGrid,_LinGrid+50,iGrid)
		next
		oPrn:Line(_LinGrid+50,0030,_LinGrid+50,3230)
		
		ValGrad := Valgrad + 1
		
		for t := 1 to len(_vNum)
			nPos := Ascan(vCol    , {|aval| aval[1] == _vNum[t,1]})
			if nPos # 0
				oprn:say(_linGrid+10,Vcol[nPos,2],str(_Vnum[t,2]),oFont9,100)
			endif
		next
		
		_lingrid    := _LinGrid+130
		_totger	:= _totger+_c6_totval
		_totgerlq   := _totgerlq+_c6_totliq
		_qtdger	:= _qtdger+_c6_qtdven
		
		if ValGrad > 09
			oprn:say(_linGrid-50,0050,"Sub-Total------> ",oFont1,100)
			oprn:say(_linGrid-50,2350,transform(_totgerlq,"@E 999,999,999.99"),oFont9,100)
			oprn:say(_linGrid-50,2550,transform(_totger,"@E 999,999,999.99"),oFont9,100)
			oprn:say(_linGrid-50,2150,transform(_qtdger,"@E 9,999"),oFont9,100)
			
			DbSelectArea("PED")
			NumPage := NumPage+1
			ValGrad := 1
			_LinGrid 	:= 1130
			oprn:endpage()
			cabeped()
			DbSelectArea("PED2")
		endif
		
	ENDDO
	ValGrad := 1
	oprn:say(_linGrid-50,0050,STR0003,oFont1,100) //"Total Geral-------->"
	oprn:say(_linGrid-50,2350,transform(_totgerlq,"@E 999,999,999.99"),oFont9,100)
	oprn:say(_linGrid-50,2550,transform(_totger,"@E 999,999,999.99"),oFont9,100)
	oprn:say(_linGrid-50,2150,transform(_qtdger,"@E 9,999"),oFont9,100)
	
	// +-----------------------------------------+
	// |  finaliza página crianda de impressao   |
	// +-----------------------------------------+
	
	oprn:endpage()
	
	DbSelectArea("PED2")
	DbCloseArea()
	
	DbSelectArea("PED")
	DbSkip()
END
// +-----------------------------------------+
// |     mostra página antes de imprimir     |
// +-----------------------------------------+

oprn:PREVIEW()
//oPrn:Print()
oprn:end()
Ms_Flush()

DbSelectArea("PED")
DbCloseArea()
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cabeped  ³ Autor ³ Rogerio Faro          ³ Data ³ 01/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Cabecalho do pedido de venda                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function cabeped()
Local iGrid, t

oprn:startpage()    // inicia area de impressao

oprn:say(0050,1200,STR0004,oFont3Bold,100) //"Manutencao de Vendas"

oprn:say(0100,3000,STR0005+strzero(Numpage,2,0),oFont2,100) //"Página.: "

oPrn:Box(170,30,2330,3230)   // Box que circunda a pagina

oprn:say(0200,0050,STR0006,oFont1,100) //"ANO:"
oprn:say(0200,0150,+substr(PED->C5_EMISSAO,1,4),oFont9,100)
oprn:say(0200,0550,STR0007,oFont1,100) //"VENDA:"
oprn:say(0200,0700,PED->C5_NUM,oFont9,100)
oprn:say(0200,1400,STR0008,oFont1,100) //"C.G.C........................:"
oprn:say(0200,1750,TRANSFORM(PED->A1_CGC,"@R 99.999.999/9999-99"),oFont9,100)
oprn:say(0200,2400,STR0009,oFont1,100) //"VENDEDOR"
SA3->(DbSeek(xFilial("SA3")+PED->C5_VEND1))
oprn:say(0240,2400,alltrim(SA3->A3_COD) + "  " + alltrim(SA3->A3_NREDUZ),oFont9,100)

oprn:say(0240,0050,STR0010,oFont1,100) //"PED.CLIENTE: "
oprn:say(0240,1400,STR0011,oFont1,100) //"Inscricao Estadual..:"
oprn:say(0240,1750,PED->A1_INSCR,oFont9,100)

oPrn:Line(0300,30,0300,3230)  // ok Horizontal

oprn:say(0320,0050,STR0012,oFont1,100) //"RAZAO SOCIAL: "
oprn:say(0320,350,PED->A1_NOME,oFont9,100)
SE4->(DbSeek(xFilial("SE4")+PED->C5_CONDPAG))
oprn:say(0320,2400,STR0013,oFont1,100) //"DATAS:"
oprn:say(0320,2900,STR0014,oFont1,100) //"PREVISAO:"

oprn:say(0360,0050,STR0015,oFont1,100) //"ENDERECO:"
oprn:say(0360,350,PED->A1_END,oFont9,100)
oprn:say(0360,1400,STR0016+PED->C5_CONDPAG  + " - "  + alltrim(SE4->E4_DESCRI),oFont1,100) //"COND. PAGTO.: "
oprn:say(0360,2900,STR0017,oFont1,100) //"ENTREGA"

oprn:say(0400,0050,STR0018,oFont1,100) //"BAIRRO:"
oprn:say(0400,350,PED->A1_BAIRRO,oFont9,100)
oprn:say(0400,800,STR0019,oFont1,100) //"TEL:"
oprn:say(0400,920,PED->A1_TEL,oFont9,100)
oprn:say(0400,2400,STR0020,oFont1,100) //"EMISSAO:"
oprn:say(0400,2600,DTOC(ddatabase),oFont9,100)
sc6->(DbSeek(xFilial("SC6")+PED->C5_NUM))
oprn:say(0430,2920,dtoc(SC6->C6_ENTREG),oFont9,100)

oprn:say(0440,0050,STR0021,oFont1,100) //"CIDADE:"
oprn:say(0440,350,PED->A1_MUN,oFont9,100)
oprn:say(0440,800,STR0022,oFont1,100) //"UF:"
oprn:say(0440,920,PED->A1_EST,oFont9,100)
oprn:say(0440,1000,STR0023,oFont1,100) //"CEP:"
oprn:say(0440,1110,transform(PED->A1_CEP,"@R 99999-999"),oFont9,100)
oprn:say(0440,2400,STR0024,oFont1,100) //"INCLUSAO: "
oprn:say(0440,2600,DTOC(STOD(PED->C5_EMISSAO)),oFont9,100)

oPrn:Line(0500,30,0500,3230)
oPrn:Line(170,1380,0500,1380)
oPrn:Line(170,2380,0500,2380)
oPrn:Line(300,2780,0500,2780)

oprn:say(0520,0050,STR0025,oFont1,100) //"END. ENTREGA:"
oprn:say(0520,1600,STR0021,oFont1,100) //"CIDADE:"
oprn:say(0520,2550,STR0022,oFont1,100) //"UF:"
oprn:say(0520,2750,STR0023,oFont1,100) //"CEP:"

IF PED->A1_ENDENT # PED->A1_END
	oprn:say(0520,350,PED->A1_ENDENT,oFont9,100)
	oprn:say(0520,1750,PED->A1_MUNE,oFont9,100)
	oprn:say(0520,2620,PED->A1_ESTE,oFont9,100)
	oprn:say(0520,2830,transform(PED->A1_CEPE,"@R 99999-999"),oFont9,100)
ENDIF

oprn:say(0570,0050,STR0026,oFont1,100) //"END. COBRANCA:"
oprn:say(0570,1600,STR0021,oFont1,100) //"CIDADE:"
oprn:say(0570,2550,STR0022,oFont1,100) //"UF:"
oprn:say(0570,2750,STR0023,oFont1,100) //"CEP:"

oprn:say(0570,350,PED->A1_ENDCOB,oFont9,100)
oprn:say(0570,1750,PED->A1_MUNC,oFont9,100)
oprn:say(0570,2620,PED->A1_ESTC,oFont9,100)
oprn:say(0570,2830,transform(PED->A1_CEPC,"@R 99999-999"),oFont9,100)

oPrn:Line(0620,30,0620,3230)
oPrn:Line(0620,600,700,600)
oPrn:Line(0620,1910,700,1910)
oPrn:Line(0620,2550,780,2550)

// +------------------------------------------------------+
// |  Seleciona os descontos dos pedidos de venda Grade   |
// +------------------------------------------------------+

sSql := "SELECT LAB.LAB_NUM,LAB.LAB_DESC1 "
sSql += "FROM " + RetSQLName("LAB") + " LAB "
sSql += "WHERE LAB.LAB_NUM = '" + PED->C5_NUM + "' AND "
sSql += "LAB.LAB_FILIAL = '" + XFILIAL("LAB") + "' AND "
sSql += "LAB.D_E_L_E_T_ <> '*'"
TCQUERY sSql NEW ALIAS "GRD"

DbSelectArea("GRD")
DbGoTop()
oprn:say(0650,0050,STR0027,oFont1,100) //"%ENTREGA:"
oprn:say(0650,0620,STR0028,oFont1,100) //"%DESCONTOS:"
oprn:say(0650,0900,TRANSFORM(GRD->LAB_DESC1,"@E 999.99"),oFont9,100)
oprn:say(0650,1940,STR0029,oFont1,100) //"%COMISSAO LIQUIDA:"
oprn:say(0650,2350,TRANSFORM(PED->C5_COMIS1,"@E 999.99"),oFont9,100)
oprn:say(0650,2570,STR0030,oFont1,100) //"DESC.FINANCEIRO:"
oprn:say(0650,2950,TRANSFORM(PED->C5_DESCFI,"@E 999,999.99"),oFont9,100)
oPrn:Line(0700,30,0700,3230)
oPrn:Line(0700,1380,780,1380)

oprn:say(0720,0050,STR0031,oFont1,100) //"TRANSPORTADOR:"
oprn:say(0720,350,Posicione("SA4",1,xfilial("SA4")+PED->C5_TRANSP,"A4_NOME")+" / "+IF(PED->C5_TPFRETE=="C","CIF","FOB"),oFont9,100)
oprn:say(0720,1400,STR0032,oFont1,100) //"RESESPACHO:"
IF !EMPTY(PED->C5_REDESP)
	oprn:say(0720,1620,Posicione("SA4",1,xfilial("SA4")+PED->C5_REDESP,"A4_NOME"),oFont9,100)
ENDIF
oprn:say(0720,2570,STR0033,oFont1,100) //"TIPO PEDIDO:"

_tipo := PED->C5_TIPO

// Verifica tipo de Pedido de Venda

IF PED->C5_TIPO = "N"
	_tipo := STR0034 //"Venda Normal"
ELSEIF PED->C5_TIPO = "C"
	_tipo := STR0035 //"Compl.de Precos"
ELSEIF PED->C5_TIPO = "I"
	_tipo := STR0036 //"Compl.ICMS"
ELSEIF PED->C5_TIPO = "P"
	_tipo := STR0037 //"Compl.IPI"
ELSEIF PED->C5_TIPO = "D"
	_tipo := STR0038 //"Devolucao"
ELSEIF PED->C5_TIPO = "B"
	_tipo := STR0039 //"Beneficiamento"
ELSEIF PED->C5_TIPO = "A"
	_tipo := STR0040 //"Amostra"
ENDIF

DbCloseArea()

oprn:say(0720,2800,_tipo,oFont9,100)
oPrn:Line(0780,30,0780,3230)

oprn:say(0850,1400,STR0041,oFont4Bold,100) //"Listagem dos Itens"
oPrn:Line(0910,30,0910,3230)


oprn:say(0950,0050,STR0042,oFont10) //"PRODUTO"
oprn:say(0950,0250,STR0043,oFont10) //"DESCRICAO"
oprn:say(0950,1120,STR0044,oFont10) //"COMP"
oprn:say(0950,1250,STR0045,oFont10) //"DESC.COR"
oprn:say(0950,1900,STR0046,oFont10) //"TES"
oprn:say(0950,2150,STR0047,oFont10) //"P. UNITARIO"
oprn:say(0950,2400,STR0048,oFont10) //"QTDE"
oprn:say(0950,2550,STR0049,oFont10) //"VALOR TOTAL"

oPrn:Line(1000,0030,1000,3230)
for iGrid:=130 to 3130 step 100
	oPrn:Line(1000,iGrid,1050,iGrid)
next
oPrn:Line(1050,0030,1050,3230)

_spc := 30

for t:= 14 to 39  step 1
	oPrn:say(1010,_spc,str(t),oFont9)
	_spc := _spc+100
next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0050,STR0050,STR0050,"mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Da Emissao         ?"
AADD(aRegs,{cPerg,"02",STR0051,STR0051,STR0051,"mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ate a Emissao      ?"
AADD(aRegs,{cPerg,"03",STR0052,STR0052,STR0052,"mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","LAC",""}) //"Do Pedido          ?"
AADD(aRegs,{cPerg,"04",STR0053,STR0053,STR0053,"mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","LAC",""}) //"Ate o Pedido       ?"

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
