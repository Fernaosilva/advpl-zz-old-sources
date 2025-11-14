#INCLUDE "MATR275.CH" //WMSR456  
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------
/*/{Protheus.doc} WMSR456
Kardex p/ Lote Sobre o D13
@author felipe.m
@since 25/03/2015
@version 1.0
/*/
//------------------------------------------------------------
Function WMSR456()
Local oReport
	// Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Return
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
Local oReport 
Local oSection 
Local oCell         
Local cTamQtd := TamSX3('D13_QTDEST')[1]
Local cTamDoc := TamSX3('D13_DOC')[1]
Local cPerg   := "WMSR456"

	// Criacao do componente de impressao
	// TReport():New
	// ExpC1 : Nome do relatorio
	// ExpC2 : Titulo
	// ExpC3 : Pergunte
	// ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao
	// ExpC5 : Descricao
	oReport := TReport():New("WMSR456",STR0003,cPerg, {|oReport| ReportPrint(oReport,cPerg)},STR0001+" "+STR0002) // Kardex por Localizacao (por produto) // Este programa emitir  um Kardex com todas as movimentações // do estoque por Localizacao e Numero de Serie, diariamente.
	oReport:SetLandscape()

	Pergunte(cPerg,.F.)
	// Variaveis utilizadas para parametros
	// MV_PAR01 Armazem De?
	// MV_PAR02 Armazem Ate?
	// MV_PAR03 Produto De?
	// MV_PAR04 Produto Ate?
	// MV_PAR05 Lote De?
	// MV_PAR06 Lote Ate?
	// MV_PAR07 Sub-Lote De?
	// MV_PAR08 Sub-Lote Ate?
	// MV_PAR09 Data De?
	// MV_PAR10 Data Ate? 
	// MV_PAR11 Endereço De?
	// MV_PAR12 Endereço Ate?
	// MV_PAR13 Num Serie De?
	// MV_PAR14 Num Serie Ate?
	// MV_PAR15 Exibe Quantidades em qual UM?
	// MV_PAR16 Lista Produtos sem movimento ?(1=Sim/2=Nao)
	// MV_PAR16 Sequência Impressão (1=Digitação/2=Cálculo)
	oSection := TRSection():New(oReport,STR0016,{"D13","SB1"}) // Movimentos por Endereco
	oSection :SetHeaderPage()
	oSection:SetNoFilter("SB1")

	TRCell():New(oSection,"D13_PRODUT" ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"B1_DESC"    ,"SB1",/*Titulo*/,/*Picture*/,30         ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_LOCAL"  ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_ENDER"  ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_NUMSER" ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_LOTECT" ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_NUMLOT" ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"D13_DTESTO" ,"D13",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"cDoc"       ,""   ,STR0009   ,"@!"       ,cTamDoc    ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"cSerie"     ,""   ,STR0010   ,"@!"       ,3          ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"nSaldoIni"  ,""   ,STR0012   ,PesqPict("D13","D13_QTDEST",14),cTamQtd,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"nEntrada"   ,""   ,STR0013   ,PesqPict("D13","D13_QTDEST",14),cTamQtd,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"nSaida"     ,""   ,STR0014   ,PesqPict("D13","D13_QTDEST",14),cTamQtd,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"nSaldo"     ,""   ,STR0015   ,PesqPict("D13","D13_QTDEST",14),cTamQtd,/*lPixel*/,/*{|| code-block de impressao }*/)
Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cPerg)
Local oSection  := oReport:Section(1)
Local nSaldoIni := 0
Local nEntrada  := 0
Local nSaida    := 0
Local nQryAd    := 0
Local nX        := 0
Local nUM       := MV_PAR15
Local cProd     := ""
Local cLocal    := ""
Local cLocaliz  := ""
Local cLoteCtl  := ""
Local cNumLote  := ""
Local cNumSerie := ""
Local cCodSBK   := ""
Local cDocD13   := ""
Local cSerieD13 := ""
Local cOrderBy  := ""
Local cName     := ""
Local cSelect   := ""
Local cAliasD13 := GetNextAlias()
Local lMovtoProd:= .F.
Local lFirst    := .F.
	
	oReport:NoUserFilter() // Desabilita a aplicacao do filtro do usuario no filtro/query das secoes
	oReport:EndPage() //Reinicia Paginas
	oReport:SetTitle( "Kardex Endereçamento" ) //STR0003 + " - " + aFilsCalc[ nForFilial, 3 ]
	
	cOrderBy := "%" 	
 	If MV_PAR17 == 1
		cOrderBy += " SB1.B1_COD,D13.D13_LOCAL,D13.D13_ENDER,D13.D13_NUMSER,D13.D13_LOTECT,D13.D13_NUMLOT, D13.D13_DTESTO, D13.R_E_C_N_O_"
	ElseIf MV_PAR17 == 2
		cOrderBy += " SB1.B1_COD,D13.D13_LOCAL,D13.D13_ENDER,D13.D13_NUMSER,D13.D13_LOTECT,D13.D13_NUMLOT, D13.D13_DTESTO, D13.D13_NUMSEQ, D13.D13_TM"
	Else
		cOrderBy += " SB1.B1_COD,D13.D13_LOCAL,D13.D13_ENDER,D13.D13_NUMSER,D13.D13_LOTECT,D13.D13_NUMLOT, D13.D13_DTESTO, D13.D13_NUMSEQ"
	EndIf	 
	cOrderBy += "%"
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	// Query do relatório da secao 1
	oReport:Section(1):BeginQuery()	
	
	BeginSql Alias cAliasD13
		SELECT D13.D13_FILIAL, D13.D13_LOCAL,  D13.D13_ENDER,  D13.D13_PRDORI, D13.D13_PRODUT, D13.D13_LOTECT,
		       D13.D13_NUMLOT, D13.D13_NUMSER, D13.D13_DTESTO, D13.D13_NUMSEQ, D13.D13_IDOPER, D13.D13_DOC,
		       D13.D13_SERIE,  D13.D13_TM,     SB1.B1_COD,     SB1.B1_DESC,    SUM(D13.D13_QTDEST) D13_QTDEST
		  FROM %table:D13% D13
		  JOIN %table:SB1% SB1
		    ON SB1.B1_FILIAL   = %xFilial:SB1%
		   AND D13.D13_FILIAL  = %xFilial:D13%
		   AND SB1.B1_COD      = D13.D13_PRODUT
		   AND SB1.%NotDel%
		 WHERE D13.D13_FILIAL  = %xFilial:D13%
		   AND D13.D13_LOCAL  >= %Exp:MV_PAR01%
		   AND D13.D13_LOCAL  <= %Exp:MV_PAR02%
		   AND D13.D13_PRDORI >= %Exp:MV_PAR03%
		   AND D13.D13_PRDORI <= %Exp:MV_PAR04%
		   AND D13.D13_LOTECT >= %Exp:MV_PAR05%
		   AND D13.D13_LOTECT <= %Exp:MV_PAR06%
		   AND D13.D13_NUMLOT >= %Exp:MV_PAR07%
		   AND D13.D13_NUMLOT <= %Exp:MV_PAR08%
		   AND D13.D13_DTESTO >= %Exp:MV_PAR09%
		   AND D13.D13_DTESTO <= %Exp:MV_PAR10%
		   AND D13.D13_ENDER  >= %Exp:MV_PAR11%
		   AND D13.D13_ENDER  <= %Exp:MV_PAR12%
		   AND D13.D13_NUMSER >= %Exp:MV_PAR13%
		   AND D13.D13_NUMSER <= %Exp:MV_PAR14%
		   AND D13.%NotDel%
		 GROUP BY D13.D13_FILIAL, D13.D13_LOCAL,  D13.D13_ENDER,  D13.D13_PRDORI, D13.D13_PRODUT, D13.D13_LOTECT,
		          D13.D13_NUMLOT, D13.D13_NUMSER, D13.D13_DTESTO, D13.D13_NUMSEQ, D13.D13_IDOPER, D13.D13_DOC,    
		          D13.D13_SERIE,  D13.D13_TM,     SB1.B1_COD,     SB1.B1_DESC,    D13.D13_ORIGEM, D13.R_E_C_N_O_ 
		 ORDER BY %Exp:cOrderBy%
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

	// Metodo TrPosition()

	// Posiciona em um registro de uma outra tabela. O posicionamento será
	// realizado antes da impressao de cada linha do relatório.

	// ExpO1 : Objeto Report da Secao
	// ExpC2 : Alias da Tabela
	// ExpX3 : Ordem ou NickName de pesquisa
	// ExpX4 : String ou Bloco de código para pesquisa. A string será macroexecutada.
	TRPosition():New(oSection,"SB1",1,{|| xFilial("SB1")+(cAliasD13)->D13_PRODUT})
	// Inicio da impressao do fluxo do relatório
	dbSelectArea(cAliasD13)
	oReport:SetMeter(D13->(LastRec()))
	oSection:Init()
	cProd := ''
	While !oReport:Cancel() .And. !(cAliasD13)->(Eof())
	    
		lFirst := .F.  
		lNprod := .F.
		If oReport:Cancel()
			Exit
		EndIf
		
		oReport:IncMeter()

		// Verifica se produto controla WMS
		If !IntWMS((cAliasD13)->D13_PRODUT)
			(cAliasD13)->(dbSkip())
			Loop
		EndIf
				
		nSaldoIni := nEntrada := nSaida := 0  
	
		D15->(dbSetOrder(1)) // D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)
		If D15->(dbSeek(xFilial("D15")+(cAliasD13)->(D13_LOCAL+D13_ENDER+D13_PRDORI+D13_PRODUT+D13_LOTECT+D13_NUMLOT+D13_NUMSER+DTOS(GetMv("MV_ULMES")))))
			nSaldoIni := D15->D15_QINI
		EndIf
			
		// Converte o Saldo inicial para Segunda Unidade de Medida
		If nUm == 2
			nSaldoIni := ConvUM((cAliasD13)->D13_PRODUT, nSaldoIni, 0, 2)
		EndIf

		If MV_PAR16 == 2 .And. Empty((cAliasD13)->D13_DTESTO) .And. nSaldoIni == 0
			lNprod := .T.
			(cAliasD13)->(dbSkip())
			Loop
		EndIf
	
		If !Empty(cProd) .And. cProd <> (cAliasD13)->D13_PRODUT
			oReport:SkipLine(1)
			If !lMovtoProd
				oReport:PrintText(STR0017)	// Não houve movimentação para este produto
			EndIf
			oReport:ThinLine()
			lMovtoProd := .F.
			oReport:SkipLine(1)
		EndIf
		
		If ((cAliasD13)->D13_DTESTO >= MV_PAR09 .And. (cAliasD13)->D13_DTESTO <= MV_PAR10)  
			oSection:Cell("D13_PRODUT"):Show()
			oSection:Cell("B1_DESC"):Show()
			oSection:Cell("D13_LOCAL"):Show()
			oSection:Cell("D13_ENDER"):Show()
			oSection:Cell("D13_LOTECT"):Show()
			oSection:Cell("D13_NUMLOT"):Show()
			oSection:Cell("nSaldoIni"):Show()
			
			oSection:Cell("D13_NUMSER"):Hide()
			oSection:Cell("D13_DTESTO"):Hide()
			oSection:Cell("cDoc"):Hide()
			oSection:Cell("cSerie"):Hide()
			oSection:Cell("nEntrada"):Hide()
			oSection:Cell("nSaida"):Hide()
			oSection:Cell("nSaldo"):Hide()
			oSection:Cell("nSaldoIni"):SetValue(nSaldoIni)
			oSection:PrintLine()
		EndIf
		
		cProd    := (cAliasD13)->D13_PRODUT           
		cLocal   := (cAliasD13)->D13_LOCAL
		cLocaliz := (cAliasD13)->D13_ENDER
		cLoteCtl := (cAliasD13)->D13_LOTECT
		cNumLote := (cAliasD13)->D13_NUMLOT
		cNumSerie:= (cAliasD13)->D13_NUMSER 
	
		Do While (cAliasD13)->(!Eof()) .And. cProd+cLocal+cLocaliz+cNumSerie+cLoteCtl+cNumLote == (cAliasD13)->(D13_PRODUT+D13_LOCAL+D13_ENDER+D13_NUMSER+D13_LOTECT+D13_NUMLOT)
	
			If MV_PAR16 == 2 .And. Empty((cAliasD13)->D13_DTESTO)
				lNprod := .T.
				(cAliasD13)->(dbSkip())
				Loop			
			EndIf
			
			oSection:Cell("D13_PRODUT"):Hide()
			oSection:Cell("B1_DESC"):Hide()
			oSection:Cell("D13_LOCAL"):Hide()
			oSection:Cell("D13_ENDER"):Hide()
			oSection:Cell("D13_LOTECT"):Hide()
			oSection:Cell("D13_NUMLOT"):Hide()
			oSection:Cell("nSaldoIni"):Hide()
			
			oSection:Cell("D13_NUMSER"):Show()
			oSection:Cell("D13_DTESTO"):Show()
			oSection:Cell("cDoc"):Show()
			oSection:Cell("cSerie"):Show()
			oSection:Cell("nEntrada"):Show()
			oSection:Cell("nSaida"):Show()
			oSection:Cell("nSaldo"):Show()
		
			cDocD13   := (cAliasD13)->D13_DOC
			cSerieD13 := (cAliasD13)->D13_SERIE
			
			oSection:Cell("cDoc"):SetValue(cDocD13)
			oSection:Cell("cSerie"):SetValue(cSerieD13)
			
			If (cAliasD13)->D13_TM <= "500" .Or. Substr((cAliasD13)->D13_TM,1,1) $ "PD"
				oSection:Cell("nEntrada"):Show()
				If nUm == 1
					nEntrada += (cAliasD13)->D13_QTDEST
					oSection:Cell("nEntrada"):SetValue((cAliasD13)->D13_QTDEST)
				Else
					// Converte as Entradas para a 2a Unidade de Medida
					nEntrada += ConvUM((cAliasD13)->D13_PRODUT, (cAliasD13)->D13_QTDEST, 0, 2)
					oSection:Cell("nEntrada"):SetValue(ConvUM((cAliasD13)->D13_PRODUT, (cAliasD13)->D13_QTDEST, 0, 2))
				EndIf
				oSection:Cell("nSaida"):Hide()
				oSection:Cell("nSaida"):SetValue(0)
			Else
				oSection:Cell("nSaida"):Show()
				If nUm == 1
					nSaida += (cAliasD13)->D13_QTDEST
					oSection:Cell("nSaida"):SetValue((cAliasD13)->D13_QTDEST)
				Else
					// Converte as Saidas para a 2a Unidade de Medida
					nSaida += ConvUM((cAliasD13)->D13_PRODUT, (cAliasD13)->D13_QTDEST, 0, 2)
					oSection:Cell("nSaida"):SetValue(ConvUM((cAliasD13)->D13_PRODUT, (cAliasD13)->D13_QTDEST, 0, 2))
				EndIf
				oSection:Cell("nEntrada"):Hide()
				oSection:Cell("nEntrada"):SetValue(0)
			EndIf
			oSection:Cell("nSaldo"):SetValue((nSaldoIni+nEntrada) - nSaida)
			lFirst := .T.					
			lMovtoProd := .T.
			If ((cAliasD13)->D13_DTESTO >= MV_PAR09 .And. (cAliasD13)->D13_DTESTO <= MV_PAR10) 
				oSection:PrintLine()
			EndIf
			// Tratamento para apresentar produtos sem movimento no periodo	
			If MV_PAR16 == 1 .And. !((cAliasD13)->D13_DTESTO >= MV_PAR09 .And. (cAliasD13)->D13_DTESTO <= MV_PAR10)  
				M275SldIni(B1_COD,B1_DESC,(cAliasD13)->D13_LOCAL,@oSection,@oReport)
			EndIf	
			(cAliasD13)->(dbSkip())
		EndDo
	
		If !lFirst .And. MV_PAR16 == 2 .And. !lNprod
			(cAliasD13)->(dbSkip())				
		EndIF
	
	EndDo
	
	If !Empty(cProd)
		If !lMovtoProd
			oReport:PrintText(STR0017)	// Não houve movimentação para este produto
		EndIf
		oReport:ThinLine()
	EndIf
	oSection:Finish()	
Return Nil
//------------------------------------------------------------
// M275SldIni
// Retorna saldo Inicial do Armazem caso nao exista movimentos
// cProduto, character, (Descrição do parâmetro)
// cDesc, character, (Descrição do parâmetro)
// cLocal, character, (Descrição do parâmetro)
// oSection, objeto, (Descrição do parâmetro)
// oReport, objeto, (Descrição do parâmetro)
//------------------------------------------------------------
Static Function M275SldIni(cProduto,cDesc,cLocal,oSection,oReport)
Local aArea   := GetArea()
Local nSldIni := 0
Local cQuery  := ""
Local cAliSld := GetNextAlias() 
Local lPrint  := .F.

	// Devido a SBF ser apagada quando o saldo do Endereco eh zero, eh necessario
	// verificar na SDB  quais Enderecos do Armazem o Produto ja movimentou para
	// entao apresentar obter o saldo dos Enderecos onde o Produto possui saldo
	cQuery := "SELECT DISTINCT"
	cQuery +=       " D13.D13_LOCAL,"
	cQuery +=       " D13.D13_ENDER,"
	cQuery +=       " D13.D13_PRDORI,"
	cQuery +=       " D13.D13_PRODUT,"
	cQuery +=       " D13.D13_LOTECT,"
	cQuery +=       " D13.D13_NUMLOT,"
	cQuery +=       " D13.D13_NUMSER"
	cQuery +=  " FROM "+RetSqlName("D13")+" D13"
	cQuery += " WHERE D13.D13_FILIAL = '"+xFilial('D13')+"'"
	cQuery +=   " AND D13.D13_PRDORI = '"+cProduto+"'"
	cQuery +=   " AND D13.D13_LOCAL = '"+cLocal+"'"
	cQuery +=   " AND D13.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY 1,2,3,4"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliSld,.T.,.T.)
	
	oSection:Cell("D13_PRODUT"):Show()
	oSection:Cell("D13_LOCAL" ):Show()
	oSection:Cell("B1_DESC"   ):Show()
	oSection:Cell("D13_ENDER" ):Show()
	oSection:Cell("D13_LOTECT"):Show()
	oSection:Cell("D13_NUMLOT"):Show()
	oSection:Cell("nSaldoIni" ):Show()
	oSection:Cell("nSaldo"    ):Show()
	oSection:Cell("nEntrada"  ):Hide()
	oSection:Cell("D13_DTESTO"):Hide()
	
	While !(cAliSld)->(Eof())
		D15->(dbSetOrder(1)) // D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)
		If D15->(dbSeek(xFilial("D15")+xFilial("D15")+(cAliSld)->(D13_LOCAL+D13_ENDER+D13_PRDORI+D13_PRODUT+D13_LOTECT+D13_NUMLOT+D13_NUMSER+DTOS(GetMv("MV_ULMES")))))
			nSldIni := D15->D15_QINI
		EndIf
		// So imprime o saldo caso seja maior de 0 (zero)
		If nSldIni > 0
			lPrint := .T.
			oSection:Cell("D13_PRODUT"):SetValue(cProduto)
			oSection:Cell("B1_DESC"   ):SetValue(cDesc)
			oSection:Cell("D13_LOCAL" ):SetValue(cLocal)
			oSection:Cell("D13_ENTER" ):SetValue((cAliSld)->D13_ENDER)
			oSection:Cell("D13_LOTECT"):SetValue((cAliSld)->D13_LOTECT)
			oSection:Cell("D13_NUMLOT"):SetValue((cAliSld)->D13_NUMLOT)
			oSection:Cell("nSaldoIni" ):SetValue(nSldIni)
			oSection:Cell("nSaldo"    ):SetValue(nSldIni)
			oSection:PrintLine()
		EndIf
		(cAliSld)->(dbSkip())
	EndDo
	(cAliSld)->(DbCloseArea())
	
	If lPrint 
		// So imprime o rodape com as informacoes que o produto nao possui
		// movimento se imprimiu alguma linha de saldo no relatorio
		oReport:SkipLine(1)
		oReport:PrintText(STR0017)
		oReport:SkipLine(1)
		oReport:ThinLine()
	EndIf
	RestArea(aArea)
Return Nil