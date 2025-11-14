#Include "Rwmake.ch"
#Include "Protheus.ch"      
#Include "TOPCONN.CH" 
#Include "TECR050.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TECR050
Relatorio de Alocacoes de Atendentes, por Local e por Recurso

@author filipe.goncalves
@since 21/01/2016
@version P12.1.11
/*/
//-------------------------------------------------------------------

Function TECR050()

Local oReport     
Private cPerg := "TECR050"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Data de ?                                                   ³
//³ MV_PAR02 : Data ate?                                                   ³
//³ MV_PAR03 : Atendente de ?                                              ³
//³ MV_PAR04 : Atendente ate ?                                             ³
//³ MV_PAR05 : Local de ?                                                  ³
//³ MV_PAR06 : Local ate ?                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

If !Pergunte(cPerg,.T.)
	Return
EndIf

oReport := ReportDef()
oReport:PrintDialog()
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Monta as definições do relatorio de Atendentes Alocados (Agenda)

@author  filipe.goncalves
@version P12.1.11
@since 	 21/01/2016
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Static Function ReportDef()

Local cTitulo 	:= STR0031	
Local oReport	:= TReport():New(cPerg, cTitulo, cPerg , {|oReport| PrintReport(oReport)},STR0030)
Local oSection1 := TRSection():New(oReport,"Locais de Atendimento",{"ABS","ABB","SRA"})

oReport:SetPortrait()
oReport:ShowHeader()
oReport:SetTotalInLine(.F.)
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1, STR0007	, "SRA", STR0015 ,PesqPict('SRA',"RA_NOME")		,TamSX3("RA_NOME")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)	 
TRCell():New(oSection1, STR0008	, "ABS", STR0016 ,"@!"							,20						,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0009	, "ABB", STR0017 ,PesqPict('ABB',"ABB_DTINI")	,13						,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1, STR0010	, "ABB", STR0018 ,PesqPict('ABB',"ABB_HRINI")	,13						,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, STR0011	, "ABB", STR0019 ,PesqPict('ABB',"ABB_DTFIM")	,13						,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, STR0012	, "ABB", STR0020 ,PesqPict('ABB',"ABB_DTFIM")	,13					 	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, STR0013	, "ABS", STR0021 ,PesqPict('ABS',"ABS_LOCAL")	,TamSX3("ABS_LOCAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1, STR0014	, "ABS", STR0022 ,PesqPict('ABS',"ABS_DESCRI")	,TamSX3("ABS_DESCRI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

oSection1:Cell(STR0007):SetAlign("LEFT")
oSection1:Cell(STR0008):SetAlign("LEFT")
oSection1:Cell(STR0009):SetAlign("LEFT")
oSection1:Cell(STR0010):SetAlign("LEFT")
oSection1:Cell(STR0011):SetAlign("LEFT")
oSection1:Cell(STR0012):SetAlign("LEFT")
oSection1:Cell(STR0013):SetAlign("LEFT")
oSection1:Cell(STR0014):SetAlign("LEFT")

//Totalizadores
oBreak := TRBreak():New(oSection1,oSection1:Cell(STR0007),,.F.)
TRFunction():New(oSection1:Cell(STR0007),STR0015,"COUNT",oBreak,,"",,.F.,.F.)
TRFunction():New(oSection1:Cell(STR0007),STR0015,"COUNT",,,"",,.F.,.T.)	

Return (oReport)


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport
Gera o Relatorio de Alocacoes de Atendentes, por Local e por Recurso	

@author  filipe.goncalves
@version P12.1.11
@since 	 21/01/2016
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Static Function PrintReport(oReport)

#IFDEF TOP
	Local oSection1	:= oReport:Section(1)
	Local cDia		:= ""
	Local nDia		:= 0
	Local cSql		:= ""

	MakeSqlExp("TECR050")

	cSql += "AND ABB.ABB_DTINI BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"
	cSql += "AND ABB.ABB_CODTEC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
	cSql += "AND ABS.ABS_LOCAL BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
	cSql := "%"+cSql+"%" // Tem que passar o % para utilizar na query

	BEGIN REPORT QUERY oReport:Section(1)

		BeginSql alias "QRY"

		   SELECT ABS.ABS_DESCRI, ABS.ABS_LOCAL, ABS.ABS_DESCRI, ABB.ABB_DTINI, ABB.ABB_HRINI, ABB.ABB_DTFIM, ABB.ABB_HRFIM, AA1.AA1_NOMTEC

		     FROM %table:ABS% ABS
		    INNER JOIN %table:ABB% ABB ON ABB_LOCAL = ABS.ABS_LOCAL
		    INNER JOIN %table:AA1% AA1 ON AA1_CODTEC = ABB.ABB_CODTEC
		    INNER JOIN %table:SRA% SRA ON SRA.RA_MAT = AA1.AA1_CDFUNC

		    WHERE ABS_FILIAL = %xfilial:ABS%
		      AND ABB_FILIAL = %xfilial:ABB%
		      AND AA1_FILIAL = %xfilial:AA1%
		      AND SRA.RA_FILIAL = %xfilial:SRA%
		      AND ABS.%notDel%
		      AND ABB.%notDel%
		      AND AA1.%notDel%
		      AND SRA.%notDel%
		      %exp:cSql%

		    ORDER BY ABB_CODTEC, ABB_DTINI

		EndSql

	END REPORT QUERY oReport:Section(1)

	//Define tamanho da regua
	oReport:SetMeter(QRY->(RecCount()))

	oSection1:Init()
	oSection1:SetHeaderSection(.T.)

	dbSelectArea('QRY')

	//Para cara registro de alocacao, pinta uma linha no relatorio
	While QRY->(!Eof())

		//Obtem o dia da semana
		nDia := DOW(QRY->ABB_DTINI)
		If nDia == 1
			cDia := STR0023 //Domingo
		ElseIf nDia == 2 
			cDia := STR0024 //Segunda
		ElseIf nDia == 3
			cDia := STR0025 //Terça
		ElseIf nDia == 4
			cDia := STR0026 //Quarta	
		ElseIf nDia == 5
			cDia := STR0027 //Quinta
		ElseIf nDia == 6
			cDia := STR0028 //Sexta
		ElseIf nDia == 7
			cDia := STR0029 //Sabado
		EndIf

		oSection1:Cell(STR0007):SetValue(QRY->AA1_NOMTEC)
		oSection1:Cell(STR0008):SetValue(cDia)
		oSection1:Cell(STR0009):SetValue(QRY->ABB_DTINI)
		oSection1:Cell(STR0010):SetValue(QRY->ABB_HRINI)
		oSection1:Cell(STR0011):SetValue(QRY->ABB_DTFIM)
		oSection1:Cell(STR0012):SetValue(QRY->ABB_HRFIM)
		oSection1:Cell(STR0013):SetValue(QRY->ABS_LOCAL)
		oSection1:Cell(STR0014):SetValue(AllTrim(QRY->ABS_DESCRI))
		oSection1:PrintLine()

		//Botao Cancelar
		If oReport:Cancel()
			Exit
		EndIf

		//Incrementa a regua de processamento
		oReport:IncMeter()

		//Proximo Registro
		QRY->(dbSkip())                                                          
	EndDo

	QRY->(dbCloseArea())
	oSection1:Finish()
#ENDIF

Return
