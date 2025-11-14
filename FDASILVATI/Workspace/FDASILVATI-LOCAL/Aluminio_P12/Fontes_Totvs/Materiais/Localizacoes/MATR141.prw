#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR141.CH"
#INCLUDE "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATR141  ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informe costeo de ítems de invoices de importacion          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR141()
Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³RerpotDef del TReport                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport
Local oProces
Local cNomeRel  := "MATR141"
Local cTitulo	:= STR0001
Local cPerg		:= "MTR141"

Private dDateConv	:= CTOD(" / / ")

AjustaSX1(cPerg)

oReport := TReport():New(cNomeRel,cTitulo,cPerg,{|oReport| ReportPrint(oReport,oProces)},STR0002)
oReport:SetLandscape() 
oReport:SetTotalInLine(.F.)

Pergunte("MTR141",.F.)

oProces := TRSection():New(oReport,STR0003,{"DBA","SF1","SD1","SB1"},{STR0003})
oProces:SetTotalInLine(.F.)

TRCell():New(oProces,"DBA_HAWB"     ,,STR0003 ,PesqPict("DBA","DBA_HAWB")   ,TamSx3("DBA_HAWB")[1]  ,,{|| TRBPRC->DBA_HAWB   })
TRCell():New(oProces,"D1_COD"       ,,STR0005 ,PesqPict("SD1","D1_COD")     ,TamSx3("D1_COD")[1]    ,,{|| TRBPRC->D1_COD     })
TRCell():New(oProces,"D1_UM"        ,,STR0006 ,PesqPict("SD1","D1_UM")      ,TamSx3("D1_UM")[1]     ,,{|| TRBPRC->D1_UM      })
TRCell():New(oProces,"D1_QUANT"     ,,STR0007 ,PesqPict("SD1","D1_QUANT")   ,TamSx3("D1_QUANT")[1]  ,,{|| TRBPRC->D1_QUANT   })
TRCell():New(oProces,"D1_CUSTO"     ,,STR0008 ,PesqPict("SD1","D1_CUSTO")   ,TamSx3("D1_CUSTO")[1]  ,,{|| TRBPRC->CUSTOUN1   })
TRCell():New(oProces,"D1_CUSTO1"    ,,STR0009 ,PesqPict("SD1","D1_CUSTO")   ,TamSx3("D1_CUSTO")[1]  ,,{|| TRBPRC->CUSTOT1    })
TRCell():New(oProces,"B1_CUSTD"     ,,STR0010 ,PesqPict("SB1","B1_CUSTD")   ,TamSx3("B1_CUSTD")[1]  ,,{|| TRBPRC->B1_CUSTD   })
TRCell():New(oProces,"B1_CUSTD1"    ,,STR0011 ,PesqPict("SB1","B1_CUSTD")   ,TamSx3("B1_CUSTD")[1]  ,,{|| TRBPRC->CUSTOSTDT  })

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impresion del Report                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport,oProces)
#IFDEF TOP
	Local cQry := ""
	Local cCust:= IIF(MV_PAR05==1,"D1_CUSTO","D1_CUSTO2")
	
	If Select("TRBPRC") > 0
		TRBPRC->(DbCloseArea())
	Endif
	
	cQry := " SELECT DBA_HAWB, D1_COD, D1_UM, SUM(D1_QUANT) As D1_QUANT, 0 As CUSTOUN, 0 AS CUSTOT, "+CRLF
	cQry += " SUM(B1_CUSTD*D1_QUANT)/SUM(D1_QUANT) as B1_CUSTD, "+CRLF
	cQry += " SUM(B1_CUSTD*D1_QUANT) AS CUSTOSTDT, "
	cQry += " Round(SUM(("+cCust+"+D1_DESPESA+D1_SEGURO+D1_VALFRE)*"+ CvalToChar(IIF(MV_PAR06==1,"F1_TXMOEDA",RecMoeda(dDataBase,MV_PAR05)))+")/SUM(D1_QUANT),2) AS CUSTOUN1, "
	cQry += " Round(SUM(("+cCust+"+D1_DESPESA+D1_SEGURO+D1_VALFRE)*"+ CvalToChar(IIF(MV_PAR06==1,"F1_TXMOEDA",RecMoeda(dDataBase,MV_PAR05)))+"),2) AS CUSTOT1 "
	cQry += " FROM "+RetSqlName("DBA")+" DBA "+CRLF
	cQry += " INNER JOIN "+RetSqlName("SF1")+" SF1 ON F1_FILIAL = '"+xFilial("SF1")+"' AND F1_HAWB = DBA_HAWB AND SF1.D_E_L_E_T_ = '' "+CRLF
	cQry += " INNER JOIN "+RetSqlName("SD1")+" SD1 ON D1_FILIAL = '"+xFilial("SD1")+"' AND D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE AND "+CRLF
	cQry += " D1_ESPECIE = F1_ESPECIE AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA AND SD1.D_E_L_E_T_ = '' "+CRLF
	cQry += " INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD = D1_COD AND SB1.D_E_L_E_T_ = '' "+CRLF
	cQry += " Where "+CRLF
	cQry += " DBA_FILIAL = '"+xFilial("DBA")+"' AND "+CRLF
	cQry += " DBA_HAWB BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "+CRLF
	cQry += " DBA_DT_ENC BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' AND "+CRLF
	cQry += " DBA_OK = '3' AND "+CRLF
	cQry += " DBA.D_E_L_E_T_ = '' "+CRLF
	cQry += " GROUP BY DBA_HAWB, D1_COD, D1_UM  "+CRLF
	cQry += " ORDER BY DBA_HAWB, D1_COD, D1_UM "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "TRBPRC"
	
	oReport:SetMeter(TRBPRC->(RecCount()))
	
	While TRBPRC->(!EOF())
	
		oReport:IncMeter(1)
	
		oProces:Init()
	
		oProces:PrintLine()
	
		TRBPRC->(DbSkip())
	EndDo
#ELSE
	Aviso(STR0001,STR0012,{STR0013})//"Relatório disponível apenas para ambiente TopConnect."

#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSx1ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Parametros del Reporte                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1(cPerg)
Local aHelpPor :={} 
Local aHelpEng :={} 
Local aHelpSpa :={} 
Local nTamPrc  := TamSX3("DBB_HAWB")[1]
//-------------------------------------------MV_PAR01--------------------------------------------
aHelpPor := {"Número inicial do processo a ser "  ,"considerado na filtragem do cadastro."}
aHelpEng := {"Initial number of the process to be","consider in the filtering of","file." }
aHelpSpa := {"Número inicial del proceso a ser"   ,"considerado en filtro del archivo."}
PutSX1(cPerg,"01","Processo de?","Proceso desde?","From Process?",;
		"mv_ch1","C",nTamPrc,;
		0,0,"G",;
		"","","",;
		"","mv_par01","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)
		
//-------------------------------------------MV_PAR02--------------------------------------------       
aHelpPor := {"Número final do processo a ser "    ,	"considerado na filtragem do cadastro."}
aHelpEng := {"Number end of the process to be"    ,"consider in the filtering of","file." }
aHelpSpa := {"Número de finales del proceso a ser",	"considerado en filtro del archivo."}
PutSX1(cPerg,"02","Processo Até?","Proceso hasta?","To Process?",;
		"mv_ch2","C",nTamPrc,;
		0,0,"G",;
		"","","",;
		"","mv_par02","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR03--------------------------------------------  
aHelpPor := {"Data de emissao inicial a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Initial issue date to ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision inicial a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"03","Data de processo de?","Fecha Proceso desde?","From Date Process?",;
		"mv_ch3","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par03","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR04--------------------------------------------
aHelpPor := {"Data de emissao final a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Date of issue to be final ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision final a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"04","Data de processo até?","Fecha Proceso hasta?","To Date Process?",;
		"mv_ch4","D",8,;
		0,0,"G",;
		"","","",;
		"","mv_par04","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR05--------------------------------------------  
aHelpPor := {"Moeda a ser considerada  "," na impressao do relatório."}
aHelpEng := {"Currency to consider   ","in report print." }
aHelpSpa := {"Moneda a ser considerada  ",	"en la impresiondel informe."}
PutSX1(cPerg,"05","Moedas?","Moneda?","Currency?",;
		"mv_ch5","C",1,;
		0,1,"C",;
		"","","",;
		"","mv_par05","1",;
		"1","1",,;
		"2","2","2",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR06--------------------------------------------
aHelpPor := {"Taxa de Cambio a ser ",	"considerada no cadastro."}
aHelpEng := {"Exchange rate to be ","consider in the file." }
aHelpSpa := {"Tasa Moneda que se ",	"considerada del archivo."}  
PutSX1(cPerg,"06","Taxa de câmbio?","Tasa Moneda?","Exchange rate?",;
		"mv_ch6","N",01,;
		0,1,"C",;
		"","","",;
		"","mv_par06","Movimento",;
		"Movimiento","Transaction","",;
		"Dia","Dia","Day",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)  
Return
