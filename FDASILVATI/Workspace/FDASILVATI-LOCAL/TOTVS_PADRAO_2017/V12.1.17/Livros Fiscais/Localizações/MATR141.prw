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
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³ BOPS     ³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glz³06/07/15³PCREQ-4256³Se elimina la funcion AjustaSX1() que ³±±
±±³            ³        ³          ³hace modificacion a SX1 por motivo de ³±±
±±³            ³        ³          ³adecuacion a fuentes a nuevas estruc- ³±±
±±³            ³        ³          ³turas SX para Version 12.             ³±±
±±³M.Camargo   ³09.11.15³PCREQ-4262³Merge sistemico v12.1.8		           ³±±
±±³Jonathan Glz³19/12/16³SERINN001-³Se elimina ajuste a SX, por motivo de ³±±
±±³            ³        ³       510³limpieza de CTREE y SX.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
Local aArea     := {}


Private dDateConv	:= CTOD(" / / ")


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
