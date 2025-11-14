#INCLUDE "PROTHEUS.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER087
Relatorio de Despesa de Frete por Representante e Destinatário 

@sample


@author Gustavo H. Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER087()

	Local oReport
	Local aArea := GetArea()
	
	Private cDados
	Private cFilialIni
	Private cFilialFim
	Private dDataIni
	Private dDataFim
	Private cRepIni := ""
	Private cRepFim := ""
	Private cImpRecup
	Private cImpAuton
	Private cDctSemDesp
	Private cTipDesp
	Private aTotais[10]
	Private cSeek
	Private cCritRat
	Private nVlFret
	Private nVlIss 
	Private nVlIrrf
	Private nVlInau
	Private nVlInem 
	Private nVlSest
	Private nVlIcms 
	Private nVlCofi
	Private nVlPis

	Private cAliasRel, cAliasTot, cAliasRepr
	/*
	If !Pergunte("GFER087")
		Return Nil
	EndIf
	*/
	CriaTabela()

	/*
  	aParam[1] - Filial de
	aParam[2] - Filial até
	aParam[3] - Data Emis de
	aParam[4] - Data Emis até
	aParam[5] - Representante Inicial 
	aParam[6] - Representante Final.
	aParam[7] - Impost Recup
	aParam[8] - Impost Auton
	aParam[9] - Documento sem Despesa
	aParam[10] - Tipo Despesa
	aParam[11] - Critério de Rateio
	*/	
	
	aTotais[1] := 0
	aTotais[2] := 0
	aTotais[3] := 0
	aTotais[4] := 0	
	aTotais[5] := 0
	aTotais[6] := 0
	aTotais[7] := 0
	aTotais[8] := 0
	aTotais[9] := 0
	aTotais[10] := 0

	If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
		//-- Interface de impressao
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf

	GFEDelTab(cAliasTot)
	GFEDelTab(cAliasRel)  
	GFEDelTab(cAliasRepr)
	RestArea( aArea )	

Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} CriaTabela
Cria tabelas auxiliares para a geração do relatório.

@sample


@author Gustavo Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Static Function CriaTabela()

	// Criacao da tabela temporaria p/ imprimir o relat
	
	aTTREP:={{"REPRES ","C",TamSX3("GW1_REPRES" )[1],0}}
	
	cAliasRepr := GFECriaTab({aTTREP, {"REPRES"}})
	
	
	aTT :={{"REPDEST","C",TamSX3("GW1_CDDEST" )[1]+TamSX3("GW1_REPRES" )[1],0},;
			{"REPRES","C",TamSX3("GW1_REPRES" )[1],0},;			
			{"CDDEST","C",TamSX3("GW1_CDDEST" )[1],0},;
			{"DSDEST","C",TamSX3("GU3_NMEMIT" )[1],0},;			
			{"PESO","N",TamSX3("GW8_PESOR" )[1]+5,TamSX3("GW8_PESOR" )[2]},;
			{"VALOR","N",TamSX3("GW8_VALOR" )[1]+5,TamSX3("GW8_VALOR" )[2]},;
			{"VOLUME","N",TamSX3("GW8_VOLUME"  )[1]+5,TamSX3("GW8_VOLUME"  )[2]},;
			{"QTDE","N",TamSX3("GW8_QTDE" )[1]+5,TamSX3("GW8_QTDE" )[2]},;
			{"DESPFRETE","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
			{"FRPESO","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
			{"FRVAL","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
			{"FRVOL","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
			{"FRQTD","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
			{"QTDDC","N",7,0}}
			 
	cAliasRel := GFECriaTab({aTT, {"REPRES","REPDEST"}})

	aTotalTable := { {"REPRES","C",TamSX3("GW1_REPRES" )[1],0},;
					   {"TPESO","N",TamSX3("GW8_PESOR" )[1]+5,TamSX3("GW8_PESOR" )[2]},;
					   {"TVAL","N",TamSX3("GW8_VALOR" )[1]+5,TamSX3("GW8_VALOR" )[2]},;
					   {"TVOL","N",TamSX3("GW8_VOLUME" )[1]+5,TamSX3("GW8_VOLUME" )[2]},;
					   {"TQTD","N",TamSX3("GW8_QTDE" )[1]+5,TamSX3("GW8_QTDE" )[2]},;
					   {"TFRETE","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
					   {"TFRPESO","N",TamSX3("GWM_VLFRET" )[1]+5,TamSX3("GWM_VLFRET" )[2]},;
					   {"TFRVAL","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
					   {"TFRVOL","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
					   {"TFRQTD","N",TamSX3("GWM_VLFRET" )[1],TamSX3("GWM_VLFRET" )[2]},;
					   {"TQTDDC","N",7,0}}

	cAliasTot := GFECriaTab({aTotalTable, {"REPRES"}})

Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Monta a estrutura do relatório

@sample


@author Gustavo Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportDef()
	Local oReport	 := TReport():New("GFER087","Despesa de Frete por Representante e Destinatário ","GFER087", {|oReport| ReportPrint(oReport)},"Despesa de Frete por Representante e Destinatário ")
	Local aOrdem   := {}
	Local cTotparc :="Total Parcial: "
	Local cTotfin  :="Total Final: "
	
	oReport:SetLandscape()   // define se o relatorio saira deitado
	oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
	oReport:SetTotalInLine(.F.)
	//oReport:nFontBody	:= 10 // Define o tamanho da fonte.
	//oReport:nLineHeight	:= 50 // Define a altura da linha.    
	oReport:NDEVICE := 4     

	Pergunte("GFER087",.F.)

	Aadd( aOrdem, "Despesa de Frete por Representante e Destinatário " )

	oSection1 := TRSection():New(oReport,"Despesa de Frete por Representante e Destinatário ",{"(cAliasRepr)"},aOrdem) 
	oSection1:SetTotalInLine(.F.)
	oSection1:SetHeaderSection(.T.)

	TRCell():New(oSection1,"(cAliasRepr)->REPRES" 	,(cAliasRepr),"Representante"				,"@!", 40,/*lPixel*/, )

	oSection2 := TRSection():New(oSection1,"Despesa de Frete por Representante e Destinatário ",{(cAliasRel)},aOrdem) //  //"Total Parcial"
	oSection2 :SetTotalInLine(.F.)
	oSection2:SetHeaderSection(.T.)
	TRCell():New(oSection2,"(cAliasRel)->DSDEST" 	,(cAliasRel),"Destinatário" 			,"@!", 40,/*lPixel*/)
	TRCell():New(oSection2,"(cAliasRel)->QTDDC" 	,(cAliasRel),"Qtde Documentos "			,"@E 9999999", 7,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->PESO" 		,(cAliasRel),"Peso Total"				,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->VALOR" 	,(cAliasRel),"Valor Total"				,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->VOLUME" 	,(cAliasRel),"Volume Total"				,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->QTDE" 		,(cAliasRel),"Qtde Total"				,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->DESPFRETE" ,(cAliasRel),"Despesa Frete"			,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->FRPESO" 	,(cAliasRel),"$ Frete x Peso"			,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->FRVAL" 	,(cAliasRel),"% Frete x Valor"			,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->FRVOL" 	,(cAliasRel),"$ Frete x Volume"			,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection2,"(cAliasRel)->FRQTD" 	,(cAliasRel),"$ Frete x Quantidade"		,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	

	oSection3 := TRSection():New(oSection1,"Total Parcial",{"cAliasTot"},aOrdem) //  //"Total Parcial"
	oSection3 :SetTotalInLine(.F.)
	oSection3:SetHeaderSection(.F.)
	TRCell():New(oSection3,"cTotparc"    			,""			," "   			    ,"@!"			   ,40,/*lPixel*/, {||cTotparc})
	TRCell():New(oSection3,"(cAliasTot)->TQTDDC" 	,(cAliasTot),"Qtde Documentos"	,"@E 9999999"	   , 7,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TPESO" 	,(cAliasTot),"Peso"				,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TVAL" 		,(cAliasTot),"Valor"			,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TVOL" 		,(cAliasTot),"Volume"			,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TQTD" 		,(cAliasTot),"Quantidade"		,"@E 99,999,999.99", 20,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TFRETE" 	,(cAliasTot),"Frete"			,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TFRPESO"	,(cAliasTot),"$ Frete x Peso"	,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TFRVAL" 	,(cAliasTot),"% Frete x Valor"	,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TFRVOL" 	,(cAliasTot),"$ Frete x Volume"	,"@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection3,"(cAliasTot)->TFRQTD" 	,(cAliasTot),"$ Frete x Quantidade","@E 99,999,999.99", 13,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/,"RIGHT")
	

	oSection4 := TRSection():New(oSection1,"Total Final",{"cAliasTot"},aOrdem) //  //"Total Final"
	oSection4:SetTotalInLine(.F.)
	oSection4:SetHeaderSection(.F.)
	TRCell():New(oSection4,"cTotfin"    	,"","Total Parcial ",		"@!",40,/*lPixel*/,{||cTotfin},/*cAlign*/,/*lLineBreak*/)
	TRCell():New(oSection4,"aTotais[10]"	,"","Qtde Documentos",		"@E 9999999",7,/*lPixel*/,{||aTotais[10]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[1]"	,"","Peso",					"@E 99,999,999.99",20,/*lPixel*/,{||aTotais[1]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[2]"	,"","Valor",					"@E 99,999,999.99",20,/*lPixel*/,{||aTotais[2]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[3]"  	,"","Volume",					"@E 99,999,999.99",20,/*lPixel*/,{||aTotais[3]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[4]"   	,"","Quantidade",				"@E 99,999,999.99",20,/*lPixel*/,{||aTotais[4]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[5]"   	,"","Frete",					"@E 99,999,999.99",13,/*lPixel*/,{||aTotais[5]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[6]"   	,"","$ Frete x Peso",		"@E 99,999,999.99",13,/*lPixel*/,{||aTotais[6]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[7]"   	,"","% Frete x Valor",		"@E 99,999,999.99",13,/*lPixel*/,{||aTotais[7]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[8]"   	,"","$ Frete x Volume",		"@E 99,999,999.99",13,/*lPixel*/,{||aTotais[8]},/*cAlign*/,/*lLineBreak*/,"RIGHT")
	TRCell():New(oSection4,"aTotais[9]"   	,"","$ Frete x Quantidade",	"@E 99,999,999.99",13,/*lPixel*/,{||aTotais[9]},/*cAlign*/,/*lLineBreak*/,"RIGHT")

Return(oReport)

Static Function ReportPrint(oReport)
	Local oSection1		:= oReport:Section(1)
	Local oSection2  	:= oReport:Section(1):Section(1)
	Local oSection3  	:= oReport:Section(1):Section(2)
	Local oSection4  	:= oReport:Section(1):Section(3)

	oReport:SetMeter(0)

	CarregaDados(oReport)

	dbSelectArea((cAliasRepr))
	(cAliasRepr)->( dbGoTop() )
	oReport:SetMeter((cAliasRel)->( LastRec() ))	

	While !((cAliasRepr)->( Eof() )	) // Para cada Representante
		oSection1:Init()
		oSection1:PrintLine()
		oSection1:Finish()
		oSection2:Init()
		dbSelectArea((cAliasRel))
		dbSetOrder(1)
		if dbSeek((cAliasRepr)->REPRES)
			While !(cAliasRel)->( Eof() ) .AND. ;
				   (cAliasRel)->REPRES== (cAliasRepr)->REPRES// Imprimir todas os Destinatários
				oSection2:PrintLine()	
				
				(cAliasRel)->( dbSkip() )		
			EndDo
		EndIf
		oSection2:Finish()
		
		oSection3:Init()
		dbSelectArea((cAliasTot))
		dbSetOrder(1)
		If dbSeek((cAliasRepr)->REPRES)
			While !(cAliasTot)->(Eof()).AND.						;
				   (cAliasTot)->REPRES == (cAliasRepr)->REPRES// Por Fim imprime o total do estado (total parcial)
	
				oSection3:PrintLine()
	
				//Faz a soma para gerar os totais finais			
				aTotais[1] 	+= (cAliasTot)->TPESO
				aTotais[2]	+= (cAliasTot)->TVAL
				aTotais[3] 	+= (cAliasTot)->TVOL
				aTotais[4]	+= (cAliasTot)->TQTD	
				aTotais[5] 	+= (cAliasTot)->TFRETE
				aTotais[6] 	+= (cAliasTot)->TFRPESO
				aTotais[7] 	+= (cAliasTot)->TFRVAL
				aTotais[8] 	+= (cAliasTot)->TFRVOL
				aTotais[9] 	+=	(cAliasTot)->TFRQTD
				aTotais[10] +=(cAliasTot)->TQTDDC
	
				(cAliasTot)->( dbSkip() )
	
			EndDo
		EndIf
		oSection3:Finish()

		//
		(cAliasRepr)->( dbSkip() )
	EndDo   

	oSection4:Init()
	oSection4:PrintLine()
	oSection4:Finish()

Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} CarregaDados
Realiza a busca dos dados da seleção e cria a tabela temporária de impressão
Generico.

@sample
CarregaDados()

@author Gustavo Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function CarregaDados(oReport)
	Local cAliasGW1 := ""
	Local cAliasGWM := ""
	Local lFrete    := 0
	Local cNRDCAnt  := ""
	Local cNRDFAnt  := ""
	
	cFilialIni  := MV_PAR01
	cFilialFim  := MV_PAR02
	dDataIni    := MV_PAR03
	dDataFim    := MV_PAR04
	cRepIni     := MV_PAR05
	cRepFim     := MV_PAR06
	cImpRecup   := MV_PAR07
	cImpAuton   := MV_PAR08
	cDctSemDesp := MV_PAR09
	cTipDesp    := MV_PAR10
	cCritRat    := MV_PAR11
	cDestIni    := MV_PAR12
	cDestFim    := MV_PAR13

	// Faz a busca dos dados dos movimentos, movimentos contábeis e cálculo de frete
	cQuery := "SELECT GW1_FILIAL,GW1_CDTPDC,GW1_EMISDC,GW1_SERDC,GW1_NRDC,GW1_REPRES,GW1_CDDEST"
	cQuery +=  " FROM "+RetSQLName("GW1")+" GW1"
	cQuery += " WHERE GW1.GW1_FILIAL >= '"+cFilialIni+"'"
	cQuery +=   " AND GW1.GW1_FILIAL <= '"+cFilialFim+"'"
	cQuery +=   " AND GW1.GW1_DTEMIS >= '"+DToS(dDataIni)+"'"
	cQuery +=   " AND GW1.GW1_DTEMIS <= '"+DToS(dDataFim)+"'"
	If Len(AllTrim(cRepIni)) > 0 
		cQuery += " AND GW1.GW1_REPRES >= '"+cRepIni +"'"
		cQuery += " AND GW1.GW1_REPRES <= '"+cRepFim +"'"
	EndIf
	cQuery +=   " AND GW1.GW1_CDDEST >= '"+cDestIni+"'"
	cQuery +=   " AND GW1.GW1_CDDEST <= '"+cDestFim+"'"
	cQuery +=   " AND GW1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasGW1 := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)

	While !oReport:Cancel() .AND. !(cAliasGW1)->( Eof() )
		
		cAliasGWM := GetNextAlias()
		oReport:IncMeter()

		cQuery := "SELECT * FROM " + RetSQLName("GWM") + " GWM WHERE"
		cQuery += " GWM.GWM_FILIAL = '"+(cAliasGW1)->GW1_FILIAL+"' AND "
		cQuery += " GWM.GWM_CDTPDC = '"+(cAliasGW1)->GW1_CDTPDC+"' AND "
		cQuery += " GWM.GWM_EMISDC = '"+(cAliasGW1)->GW1_EMISDC+"' AND "
		cQuery += " GWM.GWM_SERDC  = '"+(cAliasGW1)->GW1_SERDC+"' AND "
		cQuery += " GWM.GWM_NRDC   = '"+(cAliasGW1)->GW1_NRDC+"' AND "
		
		//cTipDesp     ->Tipo de Despesa 
		if cTipDesp == 1
			//considerar os registros de Rateios de Frete de Cálculo de Frete (GWM_TPDOC = 1)
			cQuery += " GWM.GWM_TPDOC = '1' AND"
			cQuery += " GWM.D_E_L_E_T_ <> '*'"		
			cQuery := ChangeQuery(cQuery)	
			cQuery += " ORDER BY GWM.GWM_FILIAL, GWM.GWM_TPDOC, GWM.GWM_CDESP, GWM.GWM_CDTRP, GWM.GWM_SERDOC, GWM.GWM_NRDOC,  "
			cQuery += " GWM.GWM_DTEMIS, GWM.GWM_CDTPDC, GWM.GWM_EMISDC, GWM.GWM_SERDC, GWM.GWM_NRDC, GWM.GWM_SEQGW8, GWM.GWM_DTEMDC, GWM.GWM_ITEM "
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGWM, .F., .T.)
			
		elseif cTipDesp == 2
			//considerar os registros de Rateios de Frete de Documento de Frete ou Contrato com Autônomo (GWM_TPDOC = 2 ou 3)
			cQuery += " (GWM.GWM_TPDOC = '2' OR GWM.GWM_TPDOC = '3') AND "
			cQuery += " GWM.D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY GWM.GWM_FILIAL, GWM.GWM_TPDOC, GWM.GWM_CDESP, GWM.GWM_CDTRP, GWM.GWM_SERDOC, GWM.GWM_NRDOC,  "
			cQuery += " GWM.GWM_DTEMIS, GWM.GWM_CDTPDC, GWM.GWM_EMISDC, GWM.GWM_SERDC, GWM.GWM_NRDC, GWM.GWM_SEQGW8, GWM.GWM_DTEMDC, GWM.GWM_ITEM "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGWM, .F., .T.)

		else
			//verificar primeiramente se o Documento de Carga possui Rateios de Frete de Documento de Frete 
			//ou Contrato com Autônomo (GWM_TPDOC = 2 ou 3) usando-o em caso positivo
			// e em caso negativo usando usar os Rateios de Frete de Cálculo de Frete (GWM_TPDOC = 1). 
			cQuery += " (GWM.GWM_TPDOC = '2' OR GWM.GWM_TPDOC = '3') AND "
			cQuery += " GWM.D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY GWM.GWM_FILIAL, GWM.GWM_TPDOC, GWM.GWM_CDESP, GWM.GWM_CDTRP, GWM.GWM_SERDOC, GWM.GWM_NRDOC,  "
			cQuery += " GWM.GWM_DTEMIS, GWM.GWM_CDTPDC, GWM.GWM_EMISDC, GWM.GWM_SERDC, GWM.GWM_NRDC, GWM.GWM_SEQGW8, GWM.GWM_DTEMDC, GWM.GWM_ITEM "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGWM, .F., .T.)

			if (cAliasGWM)->( Eof() )
			
				dbSelectArea((cAliasGWM))
				dbCloseArea()

				cAliasGWM :=GetNextAlias()
				cQuery := "SELECT * FROM " + RetSQLName("GWM") + " GWM WHERE"
				cQuery += " GWM.GWM_FILIAL = '"+(cAliasGW1)->GW1_FILIAL+"' AND "
				cQuery += " GWM.GWM_CDTPDC = '"+(cAliasGW1)->GW1_CDTPDC+"' AND "
				cQuery += " GWM.GWM_EMISDC = '"+(cAliasGW1)->GW1_EMISDC+"' AND "
				cQuery += " GWM.GWM_SERDC  = '"+(cAliasGW1)->GW1_SERDC+"' AND "
				cQuery += " GWM.GWM_NRDC   = '"+(cAliasGW1)->GW1_NRDC+"' AND "
				cQuery += " GWM.GWM_TPDOC = '1' AND"
				cQuery += " GWM.D_E_L_E_T_ <> '*'"
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGWM, .F., .T.)

			EndIf

		Endif

		//Se Documentos despesa = 2- Desconsiderar E documento de carga não tiver rateio (GWM), então não deve processar
		If (cAliasGWM)->( Eof() ) .AND. cDctSemDesp == 2
			(cAliasGW1)->(dbSkip())

			dbSelectArea((cAliasGWM))
			dbCloseArea()

			Loop
		ElseIf (cAliasGWM)->( Eof() ) .AND. cDctSemDesp == 1
			
			dbSelectArea("GW8")
			GW8->( dbSetOrder(2) )
			GW8->( dbSeek((cAliasGW1)->GW1_FILIAL + (cAliasGW1)->GW1_CDTPDC + (cAliasGW1)->GW1_EMISDC + (cAliasGW1)->GW1_SERDC + (cAliasGW1)->GW1_NRDC)  )
			While !GW8->( Eof() ) .And. GW8->GW8_FILIAL == (cAliasGW1)->GW1_FILIAL .And. GW8->GW8_CDTPDC == (cAliasGW1)->GW1_CDTPDC .And. ;
				  GW8->GW8_EMISDC == (cAliasGW1)->GW1_EMISDC .And. GW8->GW8_SERDC == (cAliasGW1)->GW1_SERDC .And. GW8->GW8_NRDC == (cAliasGW1)->GW1_NRDC
			
				//Cria um novo registro de estado
				dbSelectArea((cAliasRepr))
				dbSetOrder(1)
				If !dbSeek((cAliasGW1)->GW1_REPRES)
					// Cria um novo registro com o novo item
					RecLock((cAliasRepr), .T.)
						(cAliasRepr)->REPRES   	:= (cAliasGW1)->GW1_REPRES
					MsUnlock()
				EndIf
	
				// Cria um novo registro com o novo item
				dbSelectArea((cAliasRel))
				dbSetOrder(2)
				cSeek:= ((cAliasGW1)->GW1_REPRES)+((cAliasGW1)->GW1_CDDEST)
				If dbSeek(cSeek,.T.)
				    // Altera o registro corrente
				    RecLock((cAliasRel), .F.)
				Else
					// Cria um novo registro com o novo item
					RecLock((cAliasRel), .T.)
					(cAliasRel)->REPRES  := ((cAliasGW1)->GW1_REPRES)
					(cAliasRel)->REPDEST := ((cAliasGW1)->GW1_REPRES)+((cAliasGW1)->GW1_CDDEST)
					(cAliasRel)->CDDEST  := (cAliasGW1)->GW1_CDDEST
	
					dbSelectArea("GU3")
					dbSetOrder(1)
					If dbSeek(xFilial("GU3")+ (cAliasGW1)->GW1_CDDEST)
						(cAliasRel)->DSDEST 	:= GU3->GU3_NMEMIT
					EndIf
				EndIf
				
				If (cAliasGW1)->GW1_FILIAL+(cAliasGW1)->GW1_CDTPDC+(cAliasGW1)->GW1_EMISDC+(cAliasGW1)->GW1_SERDC+(cAliasGW1)->GW1_NRDC <> cNRDCAnt
					(cAliasRel)->QTDDC++
					cNRDCAnt := (cAliasGW1)->GW1_FILIAL+(cAliasGW1)->GW1_CDTPDC+(cAliasGW1)->GW1_EMISDC+(cAliasGW1)->GW1_SERDC+(cAliasGW1)->GW1_NRDC
				EndIf
							
				(cAliasRel)->PESO   += GW8->GW8_PESOR
				(cAliasRel)->VALOR  += GW8->GW8_VALOR
				(cAliasRel)->VOLUME += GW8->GW8_VOLUME
				(cAliasRel)->QTDE   += GW8->GW8_QTDE
				
				MSUnlock()
				
				GW8->( dbSkip() )
				
			EndDo
			
		EndIf

		cNRDFAnt := ""
		While !(cAliasGWM)->( Eof() ) .AND. ;
			   (cAliasGWM)->GWM_FILIAL == (cAliasGW1)->GW1_FILIAL .AND.	;
			   (cAliasGWM)->GWM_CDTPDC == (cAliasGW1)->GW1_CDTPDC .AND.	;
			   (cAliasGWM)->GWM_EMISDC == (cAliasGW1)->GW1_EMISDC .AND.	;
			   (cAliasGWM)->GWM_SERDC  == (cAliasGW1)->GW1_SERDC  .AND.	;
			   (cAliasGWM)->GWM_NRDC   == (cAliasGW1)->GW1_NRDC

			CarregaImpostos(cAliasGWM)

			//Cria um novo registro de estado
			dbSelectArea((cAliasRepr))
			dbSetOrder(1)
			If !dbSeek((cAliasGW1)->GW1_REPRES)
				// Cria um novo registro com o novo item
				RecLock((cAliasRepr), .T.)
					(cAliasRepr)->REPRES   	:= (cAliasGW1)->GW1_REPRES
				MsUnlock()
			EndIf

			// Cria um novo registro com o novo item
			dbSelectArea((cAliasRel))
			dbSetOrder(2)
			cSeek:= ((cAliasGW1)->GW1_REPRES)+((cAliasGW1)->GW1_CDDEST)
			If dbSeek(cSeek,.T.)
			    // Altera o registro corrente
			    RecLock((cAliasRel), .F.)
			Else
				// Cria um novo registro com o novo item
				RecLock((cAliasRel), .T.)
				(cAliasRel)->REPRES  := ((cAliasGW1)->GW1_REPRES)
				(cAliasRel)->REPDEST := ((cAliasGW1)->GW1_REPRES)+((cAliasGW1)->GW1_CDDEST)
				(cAliasRel)->CDDEST  := (cAliasGW1)->GW1_CDDEST

				dbSelectArea("GU3")
				dbSetOrder(1)
				If dbSeek(xFilial("GU3")+ (cAliasGW1)->GW1_CDDEST)
					(cAliasRel)->DSDEST 	:= GU3->GU3_NMEMIT
				EndIf
			EndIf
			
			If (cAliasGW1)->GW1_FILIAL+(cAliasGW1)->GW1_CDTPDC+(cAliasGW1)->GW1_EMISDC+(cAliasGW1)->GW1_SERDC+(cAliasGW1)->GW1_NRDC <> cNRDCAnt
				(cAliasRel)->QTDDC++
				cNRDCAnt := (cAliasGW1)->GW1_FILIAL+(cAliasGW1)->GW1_CDTPDC+(cAliasGW1)->GW1_EMISDC+(cAliasGW1)->GW1_SERDC+(cAliasGW1)->GW1_NRDC
			EndIf

			if (cAliasGWM)->GWM_FILIAL + (cAliasGWM)->GWM_CDESP + (cAliasGWM)->GWM_CDTRP + ;
			   (cAliasGWM)->GWM_SERDOC + (cAliasGWM)->GWM_NRDOC + (cAliasGWM)->GWM_DTEMIS == cNRDFAnt .OR. Empty(cNRDFAnt) 
				dbSelectArea("GW8")
				dbSetOrder(2)
				
				if dbSeek((cAliasGWM)->GWM_FILIAL+(cAliasGWM)->GWM_CDTPDC+(cAliasGWM)->GWM_EMISDC+(cAliasGWM)->GWM_SERDC+(cAliasGWM)->GWM_NRDC+(cAliasGWM)->GWM_SEQGW8)
				
				//if dbSeek(xFilial("GW8")+(cAliasGWM)->GWM_CDTPDC+(cAliasGWM)->GWM_EMISDC+(cAliasGWM)->GWM_SERDC+(cAliasGWM)->GWM_NRDC+(cAliasGWM)->GWM_SEQGW8)
					(cAliasRel)->PESO   += GW8->GW8_PESOR
					(cAliasRel)->VALOR  += GW8->GW8_VALOR
					(cAliasRel)->VOLUME += GW8->GW8_VOLUME
					(cAliasRel)->QTDE	+= GW8->GW8_QTDE
				EndIf			
				cNRDFAnt := (cAliasGWM)->GWM_FILIAL + (cAliasGWM)->GWM_CDESP + (cAliasGWM)->GWM_CDTRP + (cAliasGWM)->GWM_SERDOC + (cAliasGWM)->GWM_NRDOC + (cAliasGWM)->GWM_DTEMIS
			EndIf

			lFrete := nVlFret
			
			//cImpRecup    ->Impostos a recuperar
			If cImpRecup == 1 
				//1=Descontar, deve-se subtrair o valor de ICMS (GWM_VLICMS), PIS (GWM_VLPIS) do valor do frete (GWM_VLFRET)
				// 									e COFINS (GWM_VLCOFI) do valor do frete (GWM_VLFRET)
				If AllTrim((cAliasGWM)->GWM_TPDOC) == '1' 

					lFrete := FretePrevisto(lFrete,cAliasGWM)

				ElseIf AllTrim((cAliasGWM)->GWM_TPDOC) == '2'

					lFrete := FreteRealizado(lFrete,cAliasGWM)

				EndIf
				
			EndIf

			//cImpAuton    ->Impostos dos Autônomos
			if cImpAuton == 1 .AND. AllTrim((cAliasGWM)->GWM_TPDOC) == '3'

				lFrete +=nVlIss +nVlIrrf +nVlInau +nVlInem +nVlSest

			EndIf
			(cAliasRel)->DESPFRETE	+= lFrete

			MsUnlock()

			(cAliasGWM)->( dbSkip() )
		EndDo
		
		dbSelectArea((cAliasGWM))
		dbCloseArea()
		
		(cAliasGW1)->(dbSkip())
	EndDo
	
	//Atualiza a tabela com os valores que precisam ser calculados. 
	(cAliasRel)->( dbGoTop() )
	While !((cAliasRel)->( Eof() )	)
		RecLock((cAliasRel), .F.)
	    	(cAliasRel)->FRPESO	:= ((cAliasRel)->DESPFRETE / (cAliasRel)->PESO )
			(cAliasRel)->FRVAL	:= ((cAliasRel)->DESPFRETE / (cAliasRel)->VALOR ) * 100
			(cAliasRel)->FRVOL	:= ((cAliasRel)->DESPFRETE / (cAliasRel)->VOLUME )
			(cAliasRel)->FRQTD	:= ((cAliasRel)->DESPFRETE / (cAliasRel)->QTDE )
		MsUnlock()

		dbselectArea(cAliasTot)
		dbSetOrder(1)	
		if dbSeek((cAliasRel)->REPRES)
			RecLock((cAliasTot),.F.)
		else
			RecLock((cAliasTot),.T.)
			(cAliasTot)->REPRES := (cAliasRel)->REPRES
		endif

		//Gera totalizadores finais
		(cAliasTot)->TPESO		+= (cAliasRel)->PESO
		(cAliasTot)->TVAL		+= (cAliasRel)->VALOR
		(cAliasTot)->TVOL		+= (cAliasRel)->VOLUME
		(cAliasTot)->TQTD		+= (cAliasRel)->QTDE

		(cAliasTot)->TFRETE		+= (cAliasRel)->DESPFRETE
	   	(cAliasTot)->TFRPESO 	+= (cAliasRel)->FRPESO
	   	(cAliasTot)->TFRVAL		+= (cAliasRel)->FRVAL
		(cAliasTot)->TFRVOL		+= (cAliasRel)->FRVOL
		(cAliasTot)->TFRQTD		+= (cAliasRel)->FRQTD
		(cAliasTot)->TQTDDC		+= (cAliasRel)->QTDDC
		MsUnlock()

		(cAliasRel)->( dbSkip() )
	EndDo

	dbSelectArea((cAliasGW1))
	dbCloseArea()

Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} FretePrevisto
Efetua os descontos do frete previsto ( se for possível)

@sample

@author Gustavo H. Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Static Function FretePrevisto(lFrete,cAliasGWM)
	// Busca o cálculo de frete relacionado ao Movimento Contábil
	dbSelectArea("GWF")
	dbSetOrder(1)
	If dbSeek((cAliasGWM)->GWM_FILIAL + (cAliasGWM)->GWM_NRDOC)
		// Descontar impostos recuperáveis
		//Retira o ICMS
		If GWF->GWF_CRDICM == "1"
			lFrete -= nVlIcms
		EndIf

		//Retira o PIS e COFINS
		If GWF->GWF_CRDPC == "1"
			lFrete -= (nVlCofi + nVlPis)
		EndIf
	EndIf
Return lFrete

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} FreteRealizado
Efetua os descontos do frete realizado ( se for possível)

@sample


@author Gustavo H. Baptista
@since 18/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function FreteRealizado(lFrete,cAliasGWM)
	// Busca o cálculo de frete relacionado ao Movimento Contábil
	dbSelectArea("GW3")
	dbSetOrder(1)
	If dbSeek((cAliasGWM)->GWM_FILIAL + (cAliasGWM)->GWM_CDESP + (cAliasGWM)->GWM_CDTRP + (cAliasGWM)->GWM_SERDOC + (cAliasGWM)->GWM_NRDOC + (cAliasGWM)->GWM_DTEMIS)             
		// Descontar impostos recuperáveis
		// Retira o ICMS
		If GW3->GW3_CRDICM == "1"
			lFrete -= nVlIcms 
		EndIf
		
		//Retira o PIS e COFINS
		If GW3->GW3_CRDPC == "1"
			lFrete -= (nVlCofi + nVlPis)
		EndIf	    
	EndIf
Return lFrete

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} CarregaImpostos
Carrega os valores de impostos que devem ser considerados no cálculo do frete

@sample


@author Gustavo H. Baptista
@since 19/04/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function CarregaImpostos(cAliasGWM)

	if cCritRat == 1 //Peso Carga
		nVlFret 	:= (cAliasGWM)->GWM_VLFRET
		nVlIss 		:= (cAliasGWM)->GWM_VLISS 
		nVlIrrf 	:= (cAliasGWM)->GWM_VLIRRF
		nVlInau 	:= (cAliasGWM)->GWM_VLINAU
		nVlInem 	:= (cAliasGWM)->GWM_VLINEM 
		nVlSest 	:= (cAliasGWM)->GWM_VLSEST
		nVlIcms 	:= (cAliasGWM)->GWM_VLICMS 
		nVlCofi 	:= (cAliasGWM)->GWM_VLCOFI
		nVlPis 		:= (cAliasGWM)->GWM_VLPIS
	ElseIf cCritRat == 2 //Valor Carga
		nVlFret 	:= (cAliasGWM)->GWM_VLFRE1
		nVlIss 		:= (cAliasGWM)->GWM_VLISS1 
		nVlIrrf 	:= (cAliasGWM)->GWM_VLIRR1 
		nVlInau 	:= (cAliasGWM)->GWM_VLINA1 
		nVlInem 	:= (cAliasGWM)->GWM_VLINE1 
		nVlSest 	:= (cAliasGWM)->GWM_VLSES1
		nVlIcms 	:= (cAliasGWM)->GWM_VLICM1 
		nVlCofi 	:= (cAliasGWM)->GWM_VLCOF1
		nVlPis 		:= (cAliasGWM)->GWM_VLPIS1
	ElseIf cCritRat == 3 //Quantidade Itens
		nVlFret 	:= (cAliasGWM)->GWM_VLFRE2
		nVlIss 		:= (cAliasGWM)->GWM_VLISS2 
		nVlIrrf 	:= (cAliasGWM)->GWM_VLIRR2 
		nVlInau 	:= (cAliasGWM)->GWM_VLINA2 
		nVlInem 	:= (cAliasGWM)->GWM_VLINE2 
		nVlSest 	:= (cAliasGWM)->GWM_VLSES2
		nVlIcms 	:= (cAliasGWM)->GWM_VLICM2 
		nVlCofi 	:= (cAliasGWM)->GWM_VLCOF2
		nVlPis 		:= (cAliasGWM)->GWM_VLPIS2
	ElseIf cCritRat == 4 //Volume Carga
		nVlFret 	:= (cAliasGWM)->GWM_VLFRE3
		nVlIss 		:= (cAliasGWM)->GWM_VLISS3 
		nVlIrrf 	:= (cAliasGWM)->GWM_VLIRR3 
		nVlInau 	:= (cAliasGWM)->GWM_VLINA3 
		nVlInem 	:= (cAliasGWM)->GWM_VLINE3 
		nVlSest 	:= (cAliasGWM)->GWM_VLSES3
		nVlIcms 	:= (cAliasGWM)->GWM_VLICM3 
		nVlCofi 	:= (cAliasGWM)->GWM_VLCOF3
		nVlPis 		:= (cAliasGWM)->GWM_VLPIS3
	EndIf
Return