#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH" 

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR330()
	Relatório de agendas dos atendentes
@since		23/02/2015
@version	P11.90
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TECR330()

Local cPerg   	:= "TECR330"
Local oReport 	:= Nil
Local oAtend 	:= Nil
Local oAgenda 	:= Nil
Local cQryTmp 	:= "QRYTECR330"

AjustaSx1(cPerg)

Pergunte(cPerg,.F.)

DEFINE REPORT oReport NAME "TECR330" TITLE "Agenda/Alocação" PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)}
	
	oReport:SetLandscape() //Escolher o padrão de Impressao como Paisagem 
	DEFINE SECTION oAtend 	OF oReport TITLE "Atendente" TABLES "AA1","SRA"
	
	DEFINE CELL NAME "AA1_CODTEC" 	OF oAtend ALIAS "AA1" // Código do Técnico
	DEFINE CELL NAME "AA1_NOMTEC" 	OF oAtend ALIAS "AA1" // Nome do Técnico
	
		DEFINE SECTION oAgenda 	OF oAtend TITLE "Agendas" TABLES "ABB", "ABQ", "TDW", "TDV", "TGY", "TFF"
		
		DEFINE CELL NAME "DIA" 			OF oAgenda TITLE "Dia da Semana" SIZE 10 BLOCK {|| At330RDia( (cQryTmp)->ABB_DTINI ) } ALIAS "ABB"  // Dia da Semana
		DEFINE CELL NAME "ABB_DTINI" 	OF oAgenda ALIAS "ABB"  // Data Inicial
		DEFINE CELL NAME "ABB_HRINI" 	OF oAgenda ALIAS "ABB"  // Hora Inicial
		DEFINE CELL NAME "ABB_DTFIM" 	OF oAgenda ALIAS "ABB"  // Data Final
		DEFINE CELL NAME "ABB_HRFIM" 	OF oAgenda ALIAS "ABB"  // Hora Final
		
		DEFINE CELL NAME "ABS_LOCAL" 	OF oAgenda ALIAS "ABS"  // Local
		DEFINE CELL NAME "ABS_DESCRI" 	OF oAgenda ALIAS "ABS"  // Desc. Local 
		
		DEFINE CELL NAME "TDW_COD" 		OF oAgenda ALIAS "TDW"  // Escala
		DEFINE CELL NAME "TDW_DESC" 	OF oAgenda ALIAS "TDW"  // Desc. Escala

		DEFINE CELL NAME "TFF_CONTRT" 	OF oAgenda ALIAS "TFF"  // Contrato
		
oReport:PrintDialog()


Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport()
	Realiza o processamento e seleção dos dados para exibição das informações dos atendentes
@since		23/02/2015
@version	P11.90
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function PrintReport(oReport)
Local cPerg   	:= "TECR330"
Local cQryTmp 	:= "QRYTECR330"

MakeSqlExp(cPerg)

BEGIN REPORT QUERY oReport:Section(1)

BeginSql Alias cQryTmp

	SELECT AA1_CODTEC
		, AA1_NOMTEC
		, ABB_DTINI
		, ABB_HRINI
		, ABB_DTFIM
		, ABB_HRFIM
		, COALESCE( TDW_COD, ' ' ) TDW_COD
		, COALESCE( TDW_DESC, ' ' ) TDW_DESC
		, ABS_LOCAL
		, ABS_DESCRI
		, TFF_CONTRT
	FROM 
		%Table:AA1% AA1 
		INNER JOIN %Table:ABB% ABB ON
			ABB.%NotDel% AND ABB_FILIAL = %xFilial:ABB% AND ABB_CODTEC = AA1_CODTEC
	
		INNER JOIN %Table:ABQ% ABQ ON
			ABQ.%NotDel% AND ABQ_FILIAL = %xFilial:ABQ% AND ABQ_CONTRT+ABQ_ITEM+ABQ_ORIGEM = ABB_IDCFAL
	
		INNER JOIN %Table:TFF% TFF ON
			TFF.%NotDel% AND TFF_FILIAL = %xFilial:TFF% AND TFF_COD = ABQ_CODTFF AND TFF_PRODUT = ABQ_PRODUT 
			AND TFF_FUNCAO = ABQ_FUNCAO AND TFF_LOCAL = ABQ_LOCAL
	
		INNER JOIN %Table:ABS% ABS ON
			ABS.%NotDel% AND ABS_FILIAL = %xFilial:ABS% AND ABS_LOCAL = TFF_LOCAL
	
		LEFT JOIN %Table:TDW% TDW ON
			TDW.%NotDel% AND TDW_FILIAL = %xFilial:TDW% AND TDW_COD = TFF_ESCALA
	
	WHERE 
		AA1.%NotDel% AND AA1_FILIAL = %xFilial:AA1%
		//-- DATA INICIAL E FINAL
		AND ABB_DTINI BETWEEN %exp:mv_par01% AND %exp:mv_par02%
		//-- ATENDENTE
		AND AA1_CODTEC BETWEEN %exp:mv_par03% AND %exp:mv_par04%
		//-- LOCAL
		AND ABS_LOCAL BETWEEN %exp:mv_par05% AND %exp:mv_par06%
		//-- CONTRATO
		AND TFF_CONTRT BETWEEN %exp:mv_par07% AND %exp:mv_par08%
		//-- ESCALA
		AND COALESCE( TFF_ESCALA, ' ') BETWEEN %exp:mv_par09% AND %exp:mv_par10%
	
	ORDER BY 
		AA1_NOMTEC, ABB_DTINI, ABB_HRINI

EndSql

END REPORT QUERY oReport:Section(1)

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({|cParam| (cQryTmp)->AA1_CODTEC == cParam},{|| (cQryTmp)->AA1_CODTEC})

oReport:Section(1):Print()

Return

/*/{Protheus.doc} At330RDia()
	Retorna a descrição do dia inicial da agenda(ou parte da agenda)
@since		23/02/2015
@version	P11.90
@param 		dIni, data, dia a ser avaliado
/*/
Function At330RDia( dIni )

Local aDias := { "DOMINGO", "SEGUNDA-FEIRA", "TERÇA-FEIRA", "QUARTA-FEIRA", "QUINTA-FEIRA", "SEXTA-FEIRA", "SÁBADO" }

Return ( aDias[DOW(dIni)] )

/*/{Protheus.doc} AjustaSx1()
	Cria o pergunte para ser utilizado no relatório
@since		23/02/2015
@version	P11.90
@param 		cPerg, caracter, código da pergunta a ser inserida no dicionário
/*/
Static Function AjustaSx1(cPerg)

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

aHelpPor := {"Informe a data inicial"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"01","Data De","Data De","Data De","mv_ch1","D",8,0,0,"G","","","","","mv_par01",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {"Informe a data final"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"02","Data Até","Data até","Data Até","mv_ch2","D",8,0,0,"G","","","","","mv_par02",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor := {"Atendente inicial para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"03","Atendente de","Atendente de","Atendente de","mv_ch3","C",6,0,0,"G","","","","","mv_par03",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {"Atendente final para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"04","Atendente até","Atendente até","Atendente até","mv_ch4","C",6,0,0,"G","","","","","mv_par04",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor := {"Código do local inicial para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"05","Local de","Local de","Local de","mv_ch5","C",8,0,0,"G","","","","","mv_par05",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor := {"Código do local final para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"06","Local até","Local até","Local até","mv_ch6","C",8,0,0,"G","","","","","mv_par06",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {"Número do contrato inicial para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"07","Contrato de","Contrato de","Contrato de","mv_ch7","C",15,0,0,"G","","","","","mv_par07",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor := {"Número do contrato final para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"08","Contrato até","Contrato até","Contrato até","mv_ch8","C",15,0,0,"G","","","","","mv_par08",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
aHelpPor := {"Código da escala inicial para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"09","Escala de","Escala de","Escala de","mv_ch9","C",6,0,0,"G","","","","","mv_par09",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor := {"Código da escala final para filtro no relatório"}
aHelpEng := aHelpPor
aHelpSpa := aHelpEng
PutSX1(cPerg,"10","Escala até","Escala até","Escala até","mv_ch10","C",6,0,0,"G","","","","","mv_par10",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return