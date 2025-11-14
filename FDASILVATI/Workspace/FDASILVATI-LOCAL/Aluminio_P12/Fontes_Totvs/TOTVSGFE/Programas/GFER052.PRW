#INCLUDE "PROTHEUS.CH"


/*---------------------------------------------------------
{Protheus.doc} GFER052
	
@author siegklenes.beulke
@since 02/07/2013
@version 1.0

@description
Relatório Cargo e Frete por Romaneio
Mostra indices do Valor Do Frete Calculado sob informações de Valor da carga,
Peso da carga, Volume da carga, Distancia percorrida e por quantidade de volumes  

-------------------------------------------------------------*/

Function GFER052()
	Local oReport
	Local aArea := GetArea()
	Private cTabAlGWN // Consulta SQL 
	Private cTabTot  // Totalizadores
	//--------- Indices de cálculo
	
	Private nFretePes := 0// Valor do Frete por tonelada
	Private nFretPecVal := 0 // Valor do frete por valor da carga
	Private nFreteVol := 0//Valor do Frete por m3
	Private nFreteDist := 0 // Valor do frete por km
	Private nFreteQtdVol := 0 // Valor do frete por Quantidade de volumes
	
	Private nSomaFret := 0
	Private nSomaTon :=0
	Private nSomaVCar :=0
	Private nSomaVol :=0
	Private nSomaDist :=0
	Private nSomaQVol :=0
	Private aSomaIndice := {0,0,0,0,0}
	
	Private cFiltro := '' //Filtro SQL
	Private cFiltroItens := '' //Filtro SQL
	Private cFiltroCalculos := '' //Filtro SQL
	
	Private oSection,oSection2
	
	If FindFunction("TRepInUse") .And. TRepInUse()
		//+------------------------------------------------------------------------+
		//|Interface de impressao                                                  |
		//+------------------------------------------------------------------------+
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf
	GFEDelTab(cTabTot) 
	RestArea(aArea)	
	
Return



//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReporteDef
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario. 

@author siegklenes.beulke
@version 1.0
@since 02/07/2013
@return oReport Objeto do Relatorio.

/*/
//--------------------------------------------------------------------------------------------------------
Static Function ReportDef()
	Local oReport, aCampos, cTotal := "Total"
	
//+------------------------------------------------------------------------+
//|Criacao do componente de impressao                                      |
//|                                                                        |
//|TReport():New                                                           |
//|ExpC1 : Nome do relatorio                                               |
//|ExpC2 : Titulo                                                          |
//|ExpC3 : Pergunte                                                        |
//|ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  |
//|ExpC5 : Descricao                                                       |
//|                                                                        |
//+------------------------------------------------------------------------+
	oReport := TReport():New("GFER052","Carga e Frete por Romaneio","GFER052", {|oReport| ReportPrint(oReport)},"Emite relatório de Cargo e Frete por Romaneio conforme os parâmetros informados."/*Descricao do relatório*/)
	//configura a tela de paramêtros para vir selecionado a opção planilha
	oReport:NDEVICE := 4
	oReport:NENVIRONMENT := 1
	oReport:NEXCEL := 7
	
	oReport:SetLandscape(.T.)   //Define a orientação de página do relatório como paisagem  ou retrato. .F.=Retrato; .T.=Paisagem
	oReport:SetTotalInLine(.T.) //Define se os totalizadores serão impressos em linha ou coluna 
	oReport:HideParamPage()
	If !Empty(oReport:uParam)
	    Pergunte(oReport:uParam,.F.)  
	EndIf 
	
	
	
//+------------------------------------------------------------------------+
//|Criacao da secao utilizada pelo relatorio                               |
//|                                                                        |
//|TRSection():New                                                         |
//|ExpO1 : Objeto TReport que a secao pertence                             |
//|ExpC2 : Descricao da seçao                                              |
//|ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   |
//|        sera considerada como principal para a seção.                   |
//|ExpA4 : Array com as Ordens do relatório                                |
//|ExpL5 : Carrega campos do SX3 como celulas                              |
//|        Default : False                                                 |
//|ExpL6 : Carrega ordens do Sindex                                        |
//|        Default : False                                                 |
//|                                                                        |
//+------------------------------------------------------------------------+


	oSection := TRSection():New(oReport,"Cálculos de Romaneio",{"(cTabAlGWN)"},{"Carga e Frete por Romaneio"}/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
//Exemplo utilizando a tabela de clientes.
//oSection := TRSection():New(oReport,"Clientes",{"SA1"})
	oSection:SetTotalInLine(.T.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha
	
//+------------------------------------------------------------------------+
//|Criacao da celulas da secao do relatorio                                |
//|                                                                        |
//|TRCell():New                                                            |
//|ExpO1 : Objeto TSection que a secao pertence                            |
//|ExpC2 : Nome da celula do relatório. O SX3 será consultado              |
//|ExpC3 : Nome da tabela de referencia da celula                          |
//|ExpC4 : Titulo da celula                                                |
//|        Default : X3Titulo()                                            |
//|ExpC5 : Picture                                                         |
//|        Default : X3_PICTURE                                            |
//|ExpC6 : Tamanho                                                         |
//|        Default : X3_TAMANHO                                            |
//|ExpL7 : Informe se o tamanho esta em pixel                              |
//|        Default : False                                                 |
//|ExpB8 : Bloco de código para impressao.                                 |
//|        Default : ExpC2                                                 |
//|                                                                        |
//+------------------------------------------------------------------------+
	//TRCell():New(oSection,/*X3_CAMPO*/,/*Tabela*/,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection,"(cTabAlGWN)->GWN_FILIAL"	, "(cTabAlGWN)"	, "Filial", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_NRROM"	, "(cTabAlGWN)"	, "Nr. Romaneio", 						, , , )                                                                    //Stod ou cTod apresentou problemas com Excel 2010
	TRCell():New(oSection,"(cTabAlGWN)->GWN_DTIMPL"	, "(cTabAlGWN)"	, "Data Criação",						, , ,{||If(Vazio((cTabAlGWN)->GWN_DTIMPL),(cTabAlGWN)->GWN_DTIMPL,SubStr((cTabAlGWN)->GWN_DTIMPL,7,2) + '/' + SubStr((cTabAlGWN)->GWN_DTIMPL,5,2) + '/' + SubStr((cTabAlGWN)->GWN_DTIMPL,1,4))} )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_DTSAI"	, "(cTabAlGWN)"	, "Data Liberação", 						, , ,{||If(Vazio((cTabAlGWN)->GWN_DTSAI),(cTabAlGWN)->GWN_DTSAI, SubStr((cTabAlGWN)->GWN_DTSAI,7,2) + '/' + SubStr((cTabAlGWN)->GWN_DTSAI,5,2) + '/' + SubStr((cTabAlGWN)->GWN_DTSAI,1,4))} )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_CDTRP"	, "(cTabAlGWN)"	, "Cód. Tranportadora", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GU3_NMEMIT"	, "(cTabAlGWN)"	, "Tranportadora", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_PLACAD"	, "(cTabAlGWN)"	, "Placa", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_CDMTR"	, "(cTabAlGWN)"	, "Cód. Motorista", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_CDTPVC"	, "(cTabAlGWN)"	, "Cód. Tipo Veículo",						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_TOTENTR"	, "(cTabAlGWN)"	, "Qtde Entregas","@E 99999"			, 5, , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_TOTDC"	, "(cTabAlGWN)"	, "Qtde Documentos","@E 99999"			, 5, , )
	TRCell():New(oSection,"(cTabAlGWN)->GW8_PESOR"	, "(cTabAlGWN)"	, "Peso Carga", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GW8_VOLUME"	, "(cTabAlGWN)"	, "Volume Carga m3", 						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GW8_VALOR"	, "(cTabAlGWN)"	, "Valor Carga",						, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GW1_QTVOL"	, "(cTabAlGWN)"	, "Qtde Volumes", "@E 99999"			, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_DISTAN"	, "(cTabAlGWN)"	, "Percurso Estimado", "@E 99999"			, , , )
	TRCell():New(oSection,"(cTabAlGWN)->GWN_CALC"		, "(cTabAlGWN)"	, "Situação Cálculo", 						, 30, , )
	TRCell():New(oSection,"(cTabAlGWN)->GWI_VLFRET"	, "(cTabAlGWN)"	, "Val Frete Calculado", 						, , , )
	TRCell():New(oSection,"nFretePes"					, ""				, "Frete por Ton","@E 999,999,999.99" , , ,{||nFretePes} )
	TRCell():New(oSection,"nFretPecVal"				, ""				, "% Frete Valor Carga","@E 999999999.99"	, , ,{||nFretPecVal} )
	TRCell():New(oSection,"nFreteVol"					, ""				, "Frete por m³","@E 999,999,999.99" , , ,{||nFreteVol} )
	TRCell():New(oSection,"nFreteQtdVol"				, ""				, "Frete por Volume","@E 999,999,999.99" , , ,{||nFreteQtdVol})
	TRCell():New(oSection,"nFreteDist"					, ""				, "Frete por km","@E 999,999,999.99" , , ,{||nFreteDist} )
	
	CriaTabela() // cria tabela totalizadores
		
	oSection2 := TRSection():New(oSection,"Totalizadores",{"(cTabTot)"}) //  //"Totalizadores"
	oSection2:SetTotalInLine(.T.)
	oSection2:SetHeaderSection(.T.)
	TRCell():New(oSection2,"cTotal","","Totalizadores",,2,,{||cTotal})
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"(cTabTot)->GWN_TOTENT"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GWN_TOTDC"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GW8_PESOR"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GW8_VOLUME"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GW8_VALOR"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GW1_QTVOL"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->GWN_DISTAN"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"cTotal","","",,2)
	TRCell():New(oSection2,"(cTabTot)->GWI_VLFRET"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->FRETPES"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->FRETPECVAL"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->FRETEVOL"		, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->FRETEQTDVO"	, "(cTabTot)"	, "", , , , )
	TRCell():New(oSection2,"(cTabTot)->FRETEDIS"		, "(cTabTot)"	, "", , , , )
	
	//TRFunction():New(oSection:Cell(/*X3_CAMPO*/),/* cID */,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)


	//Exemplo para imprimir as colunas abaixo do cadastro de cliente totalizando pela quantidade de registros da coluna A1_COD.
	//TRCell():New(oSection,"A1_COD","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_LOJA","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_NOME","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_END","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_BAIRRO","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_MUN","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oSection,"A1_EST","SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	//TRFunction():New(oSection:Cell("A1_COD"),,"COUNT")

Return(oReport)


//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReportPrint
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario.  

@param oReport Objeto do relatório  
@author Siegklenes.beulke
@version 1.0
@since 02/07/2013
@return Nil
/*/
//--------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport)
	Local oSection  := oReport:Section(1)

	CarregaDados(oReport)
	
	oReport:SetMeter((cTabAlGWN)->(LastRec()))
	oSection:Init()
	
	RecLock((cTabTot), .T.)
	While !oReport:Cancel() .AND. !(cTabAlGWN)->( Eof() )
		oReport:IncMeter()
		
		//--------- Indices de cálculo
		nFretePes 		:= (cTabAlGWN)->GWI_VLFRET/(((cTabAlGWN)->GW8_PESOR/1000))
		nFretPecVal 	:= ((cTabAlGWN)->GWI_VLFRET/(cTabAlGWN)->GW8_VALOR)*100
		nFreteVol		:= (cTabAlGWN)->GWI_VLFRET/(cTabAlGWN)->GW8_VOLUME
		nFreteQtdVol	:= (cTabAlGWN)->GWI_VLFRET/(cTabAlGWN)->GW1_QTVOL
		nFreteDist		:= (cTabAlGWN)->GWI_VLFRET/(cTabAlGWN)->GWN_DISTAN
		
		(cTabTot)->GWN_TOTENTR	+= (cTabAlGWN)->GWN_TOTENTR
		(cTabTot)->GWN_TOTDC		+= (cTabAlGWN)->GWN_TOTDC
		(cTabTot)->GW8_PESOR		+= (cTabAlGWN)->GW8_PESOR
		(cTabTot)->GW8_VOLUME	+= (cTabAlGWN)->GW8_VOLUME
		(cTabTot)->GW8_VALOR		+= (cTabAlGWN)->GW8_VALOR
		(cTabTot)->GW1_QTVOL		+= (cTabAlGWN)->GW1_QTVOL
		(cTabTot)->GWN_DISTAN	+= (cTabAlGWN)->GWN_DISTAN
		(cTabTot)->GWI_VLFRET	+= (cTabAlGWN)->GWI_VLFRET
		
		oSection:PrintLine()
		(cTabAlGWN)->(dbskip())
	Enddo

	(cTabTot)->FRETPES		:= (cTabTot)->GWI_VLFRET/((cTabTot)->GW8_PESOR/1000)
	(cTabTot)->FRETPECVAL	:= ((cTabTot)->GWI_VLFRET/(cTabTot)->GW8_VALOR)*100
	(cTabTot)->FRETEVOL		:= (cTabTot)->GWI_VLFRET/(cTabTot)->GW8_VOLUME
	(cTabTot)->FRETEQTDVOL	:= (cTabTot)->GWI_VLFRET/(cTabTot)->GW1_QTVOL
	(cTabTot)->FRETEDIS		:= (cTabTot)->GWI_VLFRET/(cTabTot)->GWN_DISTAN
	MsUnlock((cTabTot))	
	
	oSection2:Init()
	oSection2:PrintLine()
	oSection2:Finish()
		
	oSection:Finish()

	
Return


Static Function CarregaDados(oReport)
	Local cQuery := ''
	Local cFilialde, cFilialate, cNrRomDe, cNrRomAte, cSitRom, dCriacaoDe, dCriacaoAte, dDataLibDe
	Local dDataLibAte, cTranspDeRoman, cTranspAteRoman, cTipoTransp, cTipoVeiDe, cTipoVeiAte, cClasFretDe, cClasFretAte
	/*
		01 Filial de
		02 Filial ate
		03 Nr Romaneio de
		04 Nr Romaneio ate
		05 Situacao Romaneio
		06 Data Criacao de
		07 Data Criacao ate
		08 Data Liberacao de
		09 Data Liberacao ate
		10 Tranportadora Romaneio de
		11 Tranportadora Romaneio ate
		12 Tipo Transportadora Romaneio
		13 Tipo Veiculo de
		14 Tipo Veiculo ate
		15 Classificacao Frete de
		16 Classificacao Frete ate
	*/ 
		
	cFilialde := MV_PAR01
	cFilialate := MV_PAR02
	cNrRomDe := MV_PAR03
	cNrRomAte := MV_PAR04
	nSitRom := MV_PAR05 // 1 Todos, 2 A liberar(Digitado/Emitido), 3 Em Transito(Liberado), 4 Encerrado 5 Exceto encerrado
	dCriacaoDe := MV_PAR06
	dCriacaoAte := MV_PAR07
	dDataLibDe := MV_PAR08
	dDataLibAte := MV_PAR09
	cTranspDeRoman := MV_PAR10
	cTranspAteRoman := MV_PAR11
	nTipoTransp := MV_PAR12 // 1 Todos, 2 Execeto Autonomos, 3 Autonomos
	cTipoVeiDe := MV_PAR13
	cTipoVeiAte := MV_PAR14
	cClasFretDe := MV_PAR15
	cClasFretAte := MV_PAR16
	
	
	cFiltro += " AND GWN_FILIAL >='" +  cFilialde + "'"
	cFiltroItens += " AND GW1_FILIAL >='" +   cFilialde + "'"
	cFiltroCalculos += " AND GWF_FILIAL >='" +   cFilialde + "'"

	cFiltro += " AND GWN_FILIAL <='" +   cFilialate + "'"
	cFiltroItens += " AND GW1_FILIAL <='" +   cFilialate + "'"
	cFiltroCalculos += " AND GWF_FILIAL <='" +   cFilialate + "'"

	cFiltro += " AND GWN_NRROM >='" +   cNrRomDe + "'"
	cFiltroItens += " AND GW1_NRROM >='" +   cNrRomDe + "'"
	cFiltroCalculos += " AND GWF_NRROM >='" +   cNrRomDe + "'"

	cFiltro += " AND GWN_NRROM <='" +   cNrRomAte + "'"
	cFiltroItens += " AND GW1_NRROM <='" +   cNrRomAte + "'"
	cFiltroCalculos += " AND GWF_NRROM <='" +   cNrRomAte + "'"
	
	Do Case
		Case nSitRom == 1
			cFiltro += " AND GWN_SIT IN('1','2','3','4')"
		Case nSitRom == 2
			cFiltro += " AND GWN_SIT IN('1','2')"
		Case nSitRom == 3 
			cFiltro += " AND GWN_SIT = '3'"
		Case nSitRom == 4
			cFiltro += " AND GWN_SIT = '4'"
		Case nSitRom == 5
			cFiltro += " AND GWN_SIT != '4'"
	EndCase
	
	cFiltro += " AND GWN_DTIMPL >='" + DTOS(dCriacaoDe) + "' AND GWN_DTIMPL <='" + DTOS(dCriacaoAte) + "'"
	cFiltro += "AND (GWN_DTSAI >='" + DTOS(dDataLibDe) + "' AND GWN_DTSAI <='" + DTOS(dDataLibAte) + "'"
	
	If CVALTOCHAR(nSitRom) $ '125'
		cFiltro += " OR GWN_DTSAI ='" + Replicate(" ",8) + "'"
	EndIf
	
	cFiltro += ") AND GWN_CDTRP >='" + cTranspDeRoman + "' AND GWN_CDTRP <='" + cTranspAteRoman + "'"
	
	Do Case
		Case nTipoTransp == 1
			cFiltro += " AND GU3_AUTON IN('1','2')"
		Case nTipoTransp == 2
			cFiltro += " AND GU3_AUTON !='1'"
		Case nTipoTransp == 3
			cFiltro += " AND GU3_AUTON ='1'"
	EndCase
	
	cFiltro += " AND GWN_CDTPVC >='" + cTipoVeiDe + "' AND GWN_CDTPVC <='" + cTipoVeiAte + "'"
	cFiltro += " AND GWN_CDCLFR >='" + cClasFretDe + "' AND GWN_CDCLFR <='" + cClasFretAte + "'"
	
	cTabAlGWN := 	GetNextAlias()
	
	cQuery += "SELECT "
	cQuery += "	GWN_FILIAL, GWN_NRROM, GWN_DTIMPL, GWN_DTSAI, GWN_CDTRP, GU3_NMEMIT, GWN_PLACAD, GWN_CDMTR, GWN_CDTPVC," 
	cQuery += "	(SELECT COUNT(GW1_NRDC)"
	cQuery += "		FROM " + RetSQLName("GW1") + " INNER JOIN"
	cQuery += "		" + RetSQLName("GWU") + " ON GW1_FILIAL = GWU_FILIAL AND GW1_CDTPDC = GWU_CDTPDC AND "
	cQuery += "		GW1_EMISDC = GWU_EMISDC AND GW1_SERDC = GWU_SERDC AND GW1_NRDC = GWU_NRDC INNER JOIN"
	cQuery += "		" + RetSQLName("GU3") + " ON GW1_CDDEST = GU3_CDEMIT"
	cQuery += "			WHERE (" + RetSQLName("GWU") + ".D_E_L_E_T_ != '*') AND (" + RetSQLName("GW1") + ".D_E_L_E_T_ != '*') AND " + RetSQLName("GU3") + ".D_E_L_E_T_ !='*' AND"
	cQuery += "		GWU_NRCIDD != GU3_NRCID AND GW1_NRROM = GWN_NRROM AND GW1_FILIAL = GWN_FILIAL) GWN_TOTENTR,"
	cQuery += "	(SELECT COUNT(GW1_NRDC)" 
	cQuery += "		FROM " + RetSQLName("GW1") 
	cQuery += "			WHERE " + RetSQLName("GW1") + ".D_E_L_E_T_ != '*' AND GW1_NRROM = GWN_NRROM AND GW1_FILIAL = GWN_FILIAL ) GWN_TOTDC,"
	cQuery += "	GW8_PESOR,GW8_VOLUME,GW8_VALOR,"
	cQuery += "	(SELECT SUM(GW1_QTVOL)"
	cQuery += "		FROM " + RetSQLName("GW1") 
	cQuery += "			WHERE " + RetSQLName("GW1") + ".D_E_L_E_T_ != '*' AND GW1_NRROM = GWN_NRROM AND GW1_FILIAL = GWN_FILIAL ) GW1_QTVOL,"
	cQuery += "	GWN_DISTAN, (CASE GWN_CALC"
	cQuery += "					WHEN '1' THEN	'Calculado com Sucesso'"
	cQuery += "					WHEN '2' THEN	'Não Calculado'"
	cQuery += "					WHEN '3' THEN	'Tentativa sem Sucesso'"
	cQuery += "					WHEN '4' THEN	'Necessita Recálculo'"
	cQuery += "					ELSE 'Não Informado'"
	cQuery += "				END) GWN_CALC,"
	cQuery += "	GWI_VLFRET"
	cQuery += "	FROM (SELECT GW1_NRROM, GW1_FILIAL, SUM(GW8_PESOR) GW8_PESOR, SUM(GW8_VOLUME) GW8_VOLUME ,SUM(GW8_VALOR) GW8_VALOR"
	cQuery += "			FROM " + RetSQLName("GW1") + " INNER JOIN"
	cQuery += "			" + RetSQLName("GW8") + " ON GW1_FILIAL = GW8_FILIAL AND GW1_CDTPDC = GW8_CDTPDC AND "
	cQuery += "			GW1_EMISDC = GW8_EMISDC AND GW1_SERDC = GW8_SERDC AND GW1_NRDC = GW8_NRDC"
	cQuery += "				WHERE " + RetSQLName("GW1") + ".D_E_L_E_T_ != '*' AND " + RetSQLName("GW8") + ".D_E_L_E_T_ != '*'" + cFiltroItens
	cQuery += "			GROUP BY GW1_NRROM, GW1_FILIAL) ITENS LEFT OUTER JOIN"
	cQuery += "		(SELECT GWF_NRROM, GWF_FILIAL, SUM(GWI_VLFRET) GWI_VLFRET"
	cQuery += "			FROM " + RetSQLName("GWF") + " INNER JOIN " + RetSQLName("GWI") + " ON GWF_FILIAL = GWI_FILIAL AND GWF_NRCALC = GWI_NRCALC"
	cQuery += "				WHERE " + RetSQLName("GWF") + ".D_E_L_E_T_ != '*' AND " + RetSQLName("GWI") + ".D_E_L_E_T_ != '*' AND GWI_TOTFRE = '1' AND GWF_TPCALC != '8'" + cFiltroCalculos
	cQuery += "			GROUP BY GWF_NRROM, GWF_FILIAL ) CALCULOS ON CALCULOS.GWF_FILIAL = ITENS.GW1_FILIAL AND CALCULOS.GWF_NRROM = ITENS.GW1_NRROM  INNER JOIN"
	cQuery += "	" + RetSQLName("GWN") + " ON GWN_NRROM = ITENS.GW1_NRROM AND GWN_FILIAL = ITENS.GW1_FILIAL INNER JOIN"
	cQuery += "	" + RetSQLName("GU3") + " ON GWN_CDTRP = GU3_CDEMIT"
	cQuery += "		WHERE " + RetSQLName("GWN") + ".D_E_L_E_T_ != '*' AND " + RetSQLName("GU3") + ".D_E_L_E_T_ != '*'" + cFiltro
			
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cTabAlGWN, .F., .T.)
	dbSelectArea((cTabAlGWN))
	(cTabAlGWN)->( dbGoTop() )	
	
Return Nil

Static Function CriaTabela()
	Local aTotalTb
	
	aTotalTb := {	   {"GWN_TOTENT","N",TamSX3("GW1_NRDC" )[1],TamSX3("GW1_NRDC" )[2]},;
					   {"GWN_TOTDC","N",TamSX3("GW1_NRDC" )[1],TamSX3("GW1_NRDC" )[2]},;
					   {"GW8_PESOR","N",TamSX3("GW8_PESOR" )[1]+5,TamSX3("GW8_PESOR" )[2]},;
					   {"GW8_VOLUME","N",TamSX3("GW8_VOLUME" )[1]+5,TamSX3("GW8_VOLUME" )[2]},;
					   {"GW8_VALOR","N",TamSX3("GW8_VALOR" )[1]+5,TamSX3("GW8_VALOR" )[2]},;
					   {"GW1_QTVOL","N",TamSX3("GW1_QTVOL" )[1]+5,TamSX3("GW1_QTVOL" )[2]},;
					   {"GWN_DISTAN","N",TamSX3("GWN_DISTAN" )[1]+5,TamSX3("GWN_DISTAN" )[2]},;
					   {"GWI_VLFRET","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]},;
					   {"FRETPES","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]},;
					   {"FRETPECVAL","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]},;
					   {"FRETEVOL","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]},;
					   {"FRETEQTDVO","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]},;
					   {"FRETEDIS","N",TamSX3("GWI_VLFRET" )[1]+5,TamSX3("GWI_VLFRET" )[2]}}
	
	cTabTot := GFECriaTab({aTotalTb, {"GWN_TOTENTR"}})

Return Nil