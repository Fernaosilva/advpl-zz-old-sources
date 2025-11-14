#INCLUDE "PROTHEUS.CH" 

Static cPicVlr := "@E 999,999,999,999,999.99"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER995
Relatório de Contabilização de Fretes Consolidados.
 
@author Elynton Fellipe Bazzo
@since 27/12/16
--------------------------------------------------------------------------------------------------/*/
Function GFER995()
	Static s_DSCTB   := SuperGetMv('MV_DSCTB',, '1')

	Local oReport
	
	If AllTrim(SuperGetMv('MV_TPEST',, '1')) == "1" //Se o parâmetro que define o tipo de estorno de provisão estiver setado como 'Estorno Total'.
		Alert( "Relatório disponível apenas para Provisão com Estorno Parcial." )
		Return .F.
	EndIf

	Pergunte( "GFER995",.F. )
	
	If FindFunction( "TRepInUse" ) .And. TRepInUse()
		//-- Interface de impressao
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf
	
Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatório de Contabilização de Fretes Consolidados.

@author Elynton Fellipe Bazzo
@since 27/12/16
--------------------------------------------------------------------------------------------------/*/
Static Function ReportDef()
	Local oReport
	Local oSection1
	
	oReport:= TReport():New("GFER995", "Contabilização Fretes Consolidados","GFER995", {|oReport| ReportPrint(oReport)}, "Contabilização Fretes Consolidados")
	oReport:HideParamPage()
	
	oSection1 := TRSection():New(oReport,"Contabilização Fretes Consolidados",{"cTabGWM"}, {"Contabilização Fretes Consolidados"})
	oSection1:SetHeaderSection(.T.)
	oSection1:lHeaderVisible := .F.
	
	TRCell():New(oSection1, "(cTabGWM)->GWM_CDTRP" , "(cTabGWM)", "Cod."+CHR(13)+CHR(10)+"Transp."							, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_DSTRP" , "(cTabGWM)", "Nm."+CHR(13)+CHR(10)+"Transp."							, "@!",20,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->FILIAL"    , "(cTabGWM)", "Fil."       	    										, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW1_NRROM" , "(cTabGWM)", "Romaneio"												, "@!",12,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_DTEMIS", "(cTabGWM)", "Data"+CHR(13)+CHR(10)+"Movto"							, "@!",16,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_NRDOC" , "(cTabGWM)", "Nr."+CHR(13)+CHR(10)+"Docto"								, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_SERDOC", "(cTabGWM)", "Serie"													, "@!",06,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW1_TPFRET", "(cTabGWM)", "Tipo"+CHR(13)+CHR(10)+"Frete"							, "@!",15,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_NRDC"  , "(cTabGWM)", "Nr."+CHR(13)+CHR(10)+"DC"								, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_SERDC" , "(cTabGWM)", "Serie"+CHR(13)+CHR(10)+"DC"								, "@!",06,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_DTEMDC", "(cTabGWM)", "Data"+CHR(13)+CHR(10)+"Emiss."+CHR(13)+CHR(10)+"DC"		, "@!",16,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_EMISDC", "(cTabGWM)", "Emiss."+CHR(13)+CHR(10)+"DC"								, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GWM_NMEMIT", "(cTabGWM)", "Nome"+CHR(13)+CHR(10)+"Emiss."							, "@!",20,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW1_CDDEST", "(cTabGWM)", "Dest."+CHR(13)+CHR(10)+"DC"								, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW1_NMDEST", "(cTabGWM)", "Nome"+CHR(13)+CHR(10)+"Dest."							, "@!",20,.T., /*{|| code-block de impressao }*/ )	
	TRCell():New(oSection1, "(cTabGWM)->GW1_ENTNRC", "(cTabGWM)", "UF"+CHR(13)+CHR(10)+"Dest."								, "@!",5,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW8_VALOR" , "(cTabGWM)", "Valor"+CHR(13)+CHR(10)+"DC"								, cPicVlr,22,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GWM_VLFRET", "(cTabGWM)", "Valor"+CHR(13)+CHR(10)+"Frete"							, cPicVlr,22,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GWM_PCRAT" , "(cTabGWM)", "% DC"+CHR(13)+CHR(10)+"Frete"							, cPicVlr,08,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GW1_NRREG" , "(cTabGWM)", "Regiao"+CHR(13)+CHR(10)+"DC"								, "@!",08,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->INDCFRETE" , "(cTabGWM)", "Indice"+CHR(13)+CHR(10)+"Frete"+CHR(13)+CHR(10)+"(R$/kg)", cPicVlr,08,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GW8_PESOR" , "(cTabGWM)", "Peso"+CHR(13)+CHR(10)+"DC"								, cPicVlr,12,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GW8_QTDALT", "(cTabGWM)", "Peso"+CHR(13)+CHR(10)+"Liq."								, cPicVlr,12,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GW8_PESOC" , "(cTabGWM)", "Peso"+CHR(13)+CHR(10)+"Cubado"							, cPicVlr,12,.T., /*{|| code-block de impressao }*/,,,"RIGHT" )
	TRCell():New(oSection1, "(cTabGWM)->GWM_CCFRET", "(cTabGWM)", "Centro"+CHR(13)+CHR(10)+"Custo"							, "@!",12,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW6_NRFAT" , "(cTabGWM)", "Nr."+CHR(13)+CHR(10)+"Fatura"							, "@!",12,.T., /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1, "(cTabGWM)->GW6_DTFIN" , "(cTabGWM)", "Data"+CHR(13)+CHR(10)+"Integr."+CHR(13)+CHR(10)+"AP"		, "@!",16,.T., /*{|| code-block de impressao }*/ )
	
	//Forçado a orientação em Paisagem
	oReport:LDISABLEORIENTATION	:= .T.	
	oReport:oPage:lPorTrait := .F.
	oReport:oPage:lLandscape := .T.
	
Return( oReport )

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatório de Contabilização de Fretes Consolidados.

@author Elynton Fellipe Bazzo
@since 27/12/16
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint( oReport )

	Local oSection1 := oReport:Section(1)
	
	Private cTabGWM
	
	cTabGWM := DefTabGWA()
	
	CarregaDado( oReport, MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04 )
	
	oSection1:Init()
	
	dbSelectArea( cTabGWM )
	( cTabGWM )->( dbGoTop() )
	While (cTabGWM)->( !Eof() ) .And. !oReport:Cancel()
		oSection1:PrintLine()
		( cTabGWM )->( dbSkip() )
	EndDo
	
	oSection1:Finish()
	
	GFEDelTab( cTabGWM )
	
Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} CarregaDado
Relatório de Contabilização de Fretes Consolidados.

@author Elynton Fellipe Bazzo
@since 27/12/16
--------------------------------------------------------------------------------------------------/*/
Static Function CarregaDado( oReport, cPeriodo, cFilialIni, cFilialFim, cModoPrint )

	Local cQuery  := ""
	Local nCont	  := 0
	Local aGCList := oReport:GetGCList()// Função retorna array com filiais que o usuário tem acesso
	Local cAnoMes := SUBSTR( cPeriodo, 4, 6 ) + SUBSTR( cPeriodo, 1, 2 )
	Local dPeriod := STOD( cAnoMes + "01")
	Local cGXEPeriod := SUBSTR( cPeriodo, 4, 6 ) + '/' + SUBSTR( cPeriodo, 1, 2 )
	
	// Faz a busca dos dados dos movimentos, movimentos contábeis e cálculo de frete
	cAliasQWM := GetNextAlias()
	cQuery := " SELECT GWM_FILIAL, GWM_CDTPDC, GWM_CDTRP, GWM_NRDC, GWM_SERDC, GWM_DTEMDC, GWM_EMISDC, SUM(GWM_VLFRET) AS GWM_VLFRET, "
	cQuery += " GWM_CCFRET, GWM_TPDOC, GWM_NRDOC, GWM_CDESP, GWM_DTEMIS, GWM_SERDOC "
	cQuery += " FROM " + RetSQLName( "GWM" ) + " GWM WHERE "
	If Empty(aGCList)
		cQuery += " GWM_FILIAL >= '"+cFilialIni+"'"
		cQuery += IIF(!Empty(cFilialFim)," AND GWM_FILIAL <= '"+cFilialFim+"'", "")
	Else
		cFiliais += '('
		For nCont := 1 To Len(aGCList)
			If nCont != 1
				cFiliais += ","
			EndIf
			cFiliais += "'"+aGCList[nCont]+"'" 
	 	Next nCont
		cFiliais += ")"
		cQuery += " GWM_FILIAL IN " + cFiliais 
	EndIf
	cQuery += " AND D_E_L_E_T_ <> '*'"
	cQuery += " GROUP BY GWM_FILIAL,GWM_CDTPDC,GWM_CDTRP,GWM_NRDC,GWM_SERDC,GWM_DTEMDC,GWM_EMISDC,GWM_VLFRET,GWM_CCFRET,GWM_TPDOC,"
	cQuery += " GWM_NRDOC,GWM_CDESP,GWM_DTEMIS,GWM_SERDOC" 
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQWM, .F., .T.)
	
	oReport:SetMeter((cAliasQWM)->(LastRec()))

	dbSelectArea((cAliasQWM))
	(cAliasQWM)->( dbGoTop() )
	While !oReport:Cancel() .AND. !(cAliasQWM)->( Eof() )
		oReport:IncMeter()
		
		lImprime := .F.
		
		//Se Todos ou Provisão
		If (cModoPrint == 1 .Or. cModoPrint == 2) .And. ((cAliasQWM)->GWM_TPDOC = '1' .Or. (cAliasQWM)->GWM_TPDOC = '4')
		
			cAliasPrv := GetNextAlias()
			cQuery := " SELECT GWA.GWA_FILIAL FROM " + RetSQLName( "GWA" ) + " GWA "
			cQuery += " INNER JOIN " + RetSQLName( "GXE" ) + " GXE ON GWA.GWA_FILIAL = GXE.GXE_FILIAL AND GWA.GWA_CODLOT = GXE.GXE_CODLOT " 
			cQuery += " WHERE GWA.GWA_FILIAL = '" + (cAliasQWM)->GWM_FILIAL + "' AND GWA.GWA_TPDOC = '" + (cAliasQWM)->GWM_TPDOC + "' AND "
			cQuery += " GWA.GWA_NRDOC = '" + (cAliasQWM)->GWM_NRDOC + "' AND GWA.GWA_CODEST = ' ' AND GWA.GWA_TPMOV = '2' AND "
			cQuery += " GXE.GXE_PERIOD <= '" + cGXEPeriod + "' AND "
			cQuery += " GXE.GXE_SIT <> '06' AND "
			cQuery += " GWA.D_E_L_E_T_ <> '*' AND "
			cQuery += " GXE.D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasPrv, .F., .T.)
			
			dbSelectArea((cAliasPrv))
			If !(cAliasPrv)->( Eof() )
				lImprime := .T.
			EndIf
			
			(cAliasPrv)->(dbCloseArea())
		EndIf
		
		//Se Todos ou Estorno
		If !lImprime .And. (cModoPrint == 1 .Or. cModoPrint == 3 ) .And. ((cAliasQWM)->GWM_TPDOC = '1' .Or. (cAliasQWM)->GWM_TPDOC = '4')
			
			cAliasPrv := GetNextAlias()
			cQuery := " SELECT GWA.GWA_FILIAL FROM " + RetSQLName( "GWA" ) + " GWA "
			cQuery += " INNER JOIN " + RetSQLName( "GXN" ) + " GXN ON GWA.GWA_FILIAL = GXN.GXN_FILIAL AND GWA.GWA_CODLOT = GXN.GXN_CODLOT  AND GWA.GWA_CODEST = GXN.GXN_CODEST "
			cQuery += " WHERE GWA.GWA_FILIAL = '" + (cAliasQWM)->GWM_FILIAL + "' AND GWA.GWA_TPDOC = '" + (cAliasQWM)->GWM_TPDOC + "' AND "
			cQuery += " GWA.GWA_NRDOC = '" + (cAliasQWM)->GWM_NRDOC + "' AND GXN.GXN_PERIES = '" + cGXEPeriod + "' AND GXN.GXN_SIT IN('2','4') AND "
			cQuery += " GWA.D_E_L_E_T_ <> '*' AND "
			cQuery += " GXN.D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasPrv, .F., .T.)
			
			dbSelectArea((cAliasPrv))
			If !(cAliasPrv)->( Eof() )
				lImprime := .T.
			EndIf
			
			(cAliasPrv)->(dbCloseArea())
		EndIf
		
		//Se Todos ou Realizado
		If !lImprime .And. (cModoPrint == 1 .Or. cModoPrint == 4) .And. (cAliasQWM)->GWM_TPDOC == '2' .And. AT(cAnoMes,(cAliasQWM)->GWM_DTEMIS) > 0
			If s_DSCTB == "1"
				dbSelectArea( "GW3" )
				dbSetOrder( 01 ) // GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)
				If dbSeek( (cAliasQWM)->GWM_FILIAL + (cAliasQWM)->GWM_CDESP + (cAliasQWM)->GWM_CDTRP + (cAliasQWM)->GWM_SERDOC + (cAliasQWM)->GWM_NRDOC + (cAliasQWM)->GWM_DTEMIS )
					dbSelectArea( "GW6" )
					dbSetOrder( 01 ) // GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT+GW6_DTEMIS
					If dbSeek( GW3->GW3_FILFAT + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DTOS(GW3->GW3_DTEMFA) ) .And. GW6->GW6_SITFIN == '4'
						lImprime := .T.
					EndIf
				EndIf
			Else
				dbSelectArea( "GW3" )
			   	dbSetOrder( 01 ) // GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)
			  	If dbSeek( (cAliasQWM)->GWM_FILIAL + (cAliasQWM)->GWM_CDESP + (cAliasQWM)->GWM_CDTRP + (cAliasQWM)->GWM_SERDOC + (cAliasQWM)->GWM_NRDOC + (cAliasQWM)->GWM_DTEMIS ) .And. GW3->GW3_SITFIS == '4'
			  		lImprime := .T.
			  	EndIf
			EndIf
		EndIf
		
		If lImprime
			cAliasGW1 := GetNextAlias()
			cQuery := ""
			cQuery += " SELECT GW1_NRROM, GW1_NRDC, GW1_SERDC, GW1_TPFRET, GW1_CDDEST, GW1_DTEMIS, GW1_ENTNRC, GW1_NRREG, GW1_CDTPDC, GW1_EMISDC FROM " + RetSQLName( "GW1" )
			cQuery += " WHERE GW1_CDTPDC = '" + (cAliasQWM)->GWM_CDTPDC + "' AND GW1_EMISDC = '" + (cAliasQWM)->GWM_EMISDC + "' AND "
			cQuery += " GW1_SERDC = '" + (cAliasQWM)->GWM_SERDC + "' AND GW1_NRDC = '" + (cAliasQWM)->GWM_NRDC + "' AND GW1_FILIAL = '" + (cAliasQWM)->GWM_FILIAL + "' AND "
			cQuery += " D_E_L_E_T_ <> '*'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
			
			cAliasGW8 := GetNextAlias()
			cQuery := ""
			cQuery += " SELECT SUM(GW8_PESOR) AS GW8_PESOR, SUM(GW8_QTDALT) AS GW8_QTDALT, SUM(GW8_PESOC) AS GW8_PESOC, SUM(GW8_VALOR) AS GW8_VALOR "
			cQuery += " FROM " + RetSQLName( "GW8" )
			cQuery += " WHERE GW8_CDTPDC = '" + (cAliasQWM)->GWM_CDTPDC + "' AND GW8_EMISDC = '" + (cAliasQWM)->GWM_EMISDC + "' AND "
			cQuery += " GW8_SERDC = '" + (cAliasQWM)->GWM_SERDC + "' AND GW8_NRDC = '" + (cAliasQWM)->GWM_NRDC + "' AND GW8_FILIAL = '" + (cAliasQWM)->GWM_FILIAL + "' AND "
			cQuery += " D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW8, .F., .T.)
			
			dbSelectArea( cTabGWM )
			dbSetOrder( 01 )
			If !dbSeek( (cAliasQWM)->GWM_FILIAL + (cAliasQWM)->GWM_CDTPDC + (cAliasQWM)->GWM_EMISDC + (cAliasQWM)->GWM_SERDC  + (cAliasQWM)->GWM_NRDC )
		    	RecLock( cTabGWM, .T. )
		    	(cTabGWM)->FILIAL     := AllTrim((cAliasQWM)->GWM_FILIAL)
		    	(cTabGWM)->GWM_CDTRP  := AllTrim((cAliasQWM)->GWM_CDTRP)
				(cTabGWM)->GWM_DSTRP  := POSICIONE("GU3",1,XFILIAL("GU3")+(cTabGWM)->GWM_CDTRP,"GU3_NMEMIT")
				(cTabGWM)->GWM_NRDC   := AllTrim((cAliasQWM)->GWM_NRDC)
				(cTabGWM)->GWM_SERDC  := AllTrim((cAliasQWM)->GWM_SERDC)
				(cTabGWM)->GWM_DTEMDC := STOD((cAliasQWM)->GWM_DTEMDC)
				(cTabGWM)->GWM_EMISDC := AllTrim((cAliasQWM)->GWM_EMISDC)
				(cTabGWM)->GWM_NMEMIT := POSICIONE("GU3",1,XFILIAL("GU3")+(cTabGWM)->GWM_EMISDC,"GU3_NMEMIT")
				(cTabGWM)->GWM_VLFRET := (cAliasQWM)->GWM_VLFRET
				(cTabGWM)->GWM_CCFRET := (cAliasQWM)->GWM_CCFRET
				(cTabGWM)->GW1_NRROM  := (cAliasGW1)->GW1_NRROM
				(cTabGWM)->GWM_DTEMIS := STOD((cAliasQWM)->GWM_DTEMIS)
				(cTabGWM)->GWM_NRDOC  := (cAliasQWM)->GWM_NRDOC
				(cTabGWM)->GWM_SERDOC := (cAliasQWM)->GWM_SERDOC
				If (cAliasQWM)->GWM_TPDOC == '1' .Or. (cAliasQWM)->GWM_TPDOC == '4' .Or. (cAliasQWM)->GWM_TPDOC == '3'
					dbSelectArea( "GWF" )
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek( (cAliasQWM)->GWM_FILIAL + (cAliasQWM)->GWM_NRDOC ) )
						If GWF->GWF_TPCALC == '1'
							(cTabGWM)->GW1_TPFRET := "Normal"
						ElseIf GWF->GWF_TPCALC == '2'
							(cTabGWM)->GW1_TPFRET := "Compl Valor"
						ElseIf GWF->GWF_TPCALC == '3'
							(cTabGWM)->GW1_TPFRET := "Compl Imposto"
						ElseIf GWF->GWF_TPCALC == '4'
							(cTabGWM)->GW1_TPFRET := "Reentrega"
						ElseIf GWF->GWF_TPCALC == '5'
							(cTabGWM)->GW1_TPFRET := "Devolução"
						ElseIf GWF->GWF_TPCALC == '6'
							(cTabGWM)->GW1_TPFRET := "Redespacho"
						ElseIf GWF->GWF_TPCALC == '7'
							(cTabGWM)->GW1_TPFRET := "Serviço"
						ElseIf GWF->GWF_TPCALC == '8'
							(cTabGWM)->GW1_TPFRET := "Estimativa"
						EndIf
					EndIf
				Else
					dbSelectArea( "GW3" )
					GW3->( dbSetOrder( 01 ) )
					If GW3->(dbSeek( PADR((cAliasQWM)->GWM_FILIAL,TamSX3("GW3_FILIAL")[1]) + PADR((cAliasQWM)->GWM_CDESP,TamSX3("GW3_CDESP")[1]) + PADR((cAliasQWM)->GWM_CDTRP,TamSX3("GW3_EMISDF")[1]) + PADR((cAliasQWM)->GWM_SERDOC,TamSX3("GW3_SERDF")[1]) + PADR((cAliasQWM)->GWM_NRDOC,TamSX3("GW3_NRDF")[1])))
						If GW3->GW3_TPDF == '1'
							(cTabGWM)->GW1_TPFRET := "Normal"
						ElseIf GW3->GW3_TPDF == '2'
							(cTabGWM)->GW1_TPFRET := "Compl Valor"
						ElseIf GW3->GW3_TPDF == '3'
							(cTabGWM)->GW1_TPFRET := "Compl Imposto"
						ElseIf GW3->GW3_TPDF == '4'
							(cTabGWM)->GW1_TPFRET := "Reentrega"
						ElseIf GW3->GW3_TPDF == '5'
							(cTabGWM)->GW1_TPFRET := "Devolução"
						ElseIf GW3->GW3_TPDF == '6'
							(cTabGWM)->GW1_TPFRET := "Redespacho"
						ElseIf GW3->GW3_TPDF == '7'
							(cTabGWM)->GW1_TPFRET := "Serviço"
						EndIf
					EndIf
				EndIf 
				(cTabGWM)->GW1_CDDEST := (cAliasGW1)->GW1_CDDEST
				(cTabGWM)->GW1_NMDEST := POSICIONE("GU3",1,XFILIAL("GU3")+(cTabGWM)->GW1_CDDEST,"GU3_NMEMIT")
				If !Empty((cAliasGW1)->GW1_ENTNRC)
					(cTabGWM)->GW1_ENTNRC := POSICIONE("GU7",1,XFILIAL("GU7")+(cAliasGW1)->GW1_ENTNRC,"GU7_CDUF")
				Else
				 	(cTabGWM)->GW1_ENTNRC := POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDUF")
				EndIf
				(cTabGWM)->GW1_NRREG  := (cAliasGW1)->GW1_NRREG
				If (cAliasQWM)->GWM_TPDOC == '2'
				
					dbSelectArea( "GW3" )
					dbSetOrder( 01 ) // GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)
					If dbSeek( (cAliasQWM)->GWM_FILIAL + (cAliasQWM)->GWM_CDESP + (cAliasQWM)->GWM_CDTRP + (cAliasQWM)->GWM_SERDOC + (cAliasQWM)->GWM_NRDOC + (cAliasQWM)->GWM_DTEMIS )
						dbSelectArea( "GW6" )
						dbSetOrder( 01 ) // GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT+GW6_DTEMIS
						If dbSeek( GW3->GW3_FILFAT + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DTOS(GW3->GW3_DTEMFA) )
							(cTabGWM)->GW6_NRFAT  := GW6->GW6_NRFAT
							(cTabGWM)->GW6_DTFIN  := GW6->GW6_DTFIN
						EndIf
					EndIf
					
				Else
					(cTabGWM)->GW6_NRFAT  := ""
					(cTabGWM)->GW6_DTFIN  := Ctod("")
				EndIf
				(cTabGWM)->GW8_VALOR  := (cAliasGW8)->GW8_VALOR //SOMA DE TODOS OS VALORES
				(cTabGWM)->GW8_PESOR  := (cAliasGW8)->GW8_PESOR
				(cTabGWM)->GW8_QTDALT := (cAliasGW8)->GW8_QTDALT
				(cTabGWM)->GW8_PESOC  := (cAliasGW8)->GW8_PESOC
				(cTabGWM)->GWM_PCRAT  := (cTabGWM)->GW8_VALOR / (cTabGWM)->GWM_VLFRET
				(cTabGWM)->INDCFRETE  := (cTabGWM)->GWM_VLFRET / (cTabGWM)->GW8_PESOR
				MsUnLock( cTabGWM )
			EndIf
			
		(cAliasGW1)->(dbCloseArea())
		(cAliasGW8)->(dbCloseArea())
		
		EndIf
		
    	(cAliasQWM)->(dbSkip())
    	
    EndDo
    
    (cAliasQWM)->(dbCloseArea())
    
Return

/*/------------------------------------------------------------
DefTabGWA

Retorna a definição da tabela temporária.
--------------------------------------------------------------/*/
Static Function DefTabGWA()

	Local aTT := {}
	
	aTT   :=  { {"GWM_CDTRP" , "C", TamSX3( "GWM_CDTRP"  )[1],TamSX3( "GWM_CDTRP"  )[2]},; //Cod.Transp
				{"GWM_DSTRP" , "C", TamSX3( "GWM_DSTRP"  )[1],TamSX3( "GWM_DSTRP"  )[2]},; //Nm. Transp.
				{"FILIAL"    , "C", TamSX3( "GWA_FILIAL" )[1],TamSX3( "GWA_FILIAL" )[2]},; //Filial
				{"GW1_NRROM" , "C", TamSX3( "GW1_NRROM"  )[1],TamSX3( "GW1_NRROM"  )[2]},; //Nr.Embarque
				{"GWM_DTEMIS", "D", TamSX3( "GWM_DTEMIS" )[1],TamSX3( "GWM_DTEMIS" )[2]},; //Dt.Movto
				{"GWM_NRDOC" , "C", TamSX3( "GWM_NRDOC"  )[1],TamSX3( "GWM_NRDOC"  )[2]},; //Nr.Docto
				{"GWM_SERDOC", "C", TamSX3( "GWM_SERDOC" )[1],TamSX3( "GWM_SERDOC" )[2]},; //Série
				{"GW1_TPFRET", "C", 20,TamSX3( "GW1_TPFRET" )[2]},; //Tp.Frete
				{"GWM_NRDC"  , "C", TamSX3( "GWM_NRDC"   )[1],TamSX3( "GWM_NRDC"   )[2]},; //Nr.DC
				{"GWM_SERDC" , "C", TamSX3( "GWM_SERDC"  )[1],TamSX3( "GWM_SERDC"  )[2]},; //Série DC
				{"GWM_DTEMDC", "D", TamSX3( "GWM_DTEMDC" )[1],TamSX3( "GWM_DTEMDC" )[2]},; //Data Emis DC
				{"GWM_EMISDC", "C", TamSX3( "GWM_EMISDC" )[1],TamSX3( "GWM_EMISDC" )[2]},; //Emissor DC
				{"GWM_NMEMIT", "C", TamSX3( "GWM_NMEMIT" )[1],TamSX3( "GWM_NMEMIT" )[2]},; //Nome Emissor
				{"GW1_CDDEST", "C", TamSX3( "GW1_CDDEST" )[1],TamSX3( "GW1_CDDEST" )[2]},; //Destinatário DC
				{"GW1_NMDEST", "C", TamSX3( "GW1_NMDEST" )[1],TamSX3( "GW1_NMDEST" )[2]},; //Nome Destinatário
				{"GW1_ENTNRC", "C", TamSX3( "GW1_ENTNRC" )[1],TamSX3( "GW1_ENTNRC" )[2]},; //UF Dest
				{"GW8_VALOR" , "N", TamSX3( "GW8_VALOR"  )[1],TamSX3( "GW8_VALOR"  )[2]},; //Valor NF
				{"GWM_VLFRET", "N", TamSX3( "GWM_VLFRET" )[1],TamSX3( "GWM_VLFRET" )[2]},; //Valor Frete
				{"GWM_PCRAT" , "N", TamSX3( "GWM_PCRAT"  )[1],TamSX3( "GWM_PCRAT"  )[2]},; //% NF/Frete
				{"GW1_NRREG" , "C", TamSX3( "GW1_NRREG"  )[1],TamSX3( "GW1_NRREG"  )[2]},; //Região DC
				{"INDCFRETE" , "N", TamSX3( "GWM_VLFRET" )[1],TamSX3( "GWM_VLFRET" )[2]},; //Indice Frete(R$/kg)  GWM_VLFRET / GW8_PESOR
				{"GW8_PESOR" , "N", TamSX3( "GW8_PESOR"  )[1],TamSX3( "GW8_PESOR"  )[2]},; //Peso NF
				{"GW8_QTDALT", "N", TamSX3( "GW8_QTDALT" )[1],TamSX3( "GW8_QTDALT" )[2]},; //Peso Liq.
				{"GW8_PESOC" , "N", TamSX3( "GW8_PESOC"  )[1],TamSX3( "GW8_PESOC"  )[2]},; //Peso Cubado
				{"GWM_CCFRET", "C", TamSX3( "GWM_CCFRET" )[1],TamSX3( "GWM_CCFRET" )[2]},; //CCusto
				{"GW6_NRFAT" , "C", TamSX3( "GW6_NRFAT"  )[1],TamSX3( "GW6_NRFAT"  )[2]},; //Nr. Fatura
				{"GW6_DTFIN" , "D", TamSX3( "GW6_DTFIN"  )[1],TamSX3( "GW6_DTFIN"  )[2]}}  //Dt.Integr.AP
				
Return GFECriaTab({ aTT,{"FILIAL+GWM_NRDC+GWM_SERDC+GWM_EMISDC+"} })