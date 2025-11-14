#INCLUDE "PROTHEUS.CH" 
#INCLUDE "MATR142.CH"
#INCLUDE "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATR142  ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Reporte de saldos pedidos compra por importación            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR142()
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
Local cNomeRel := "MATR142"
Local cTitulo	:= STR0001
Local cPerg		:= "MTR142"

Private dDateConv	:= CTOD(" / / ")

AjustaSX1(cPerg)

oReport := TReport():New(cNomeRel,cTitulo,cPerg,{|oReport| ReportPrint(oReport,oProces)},STR0001)

oReport:oPage:nPaperSize	:= 9
oReport:SetLandScape()
oReport:SetTotalInLine(.F.)

Pergunte(cNomeRel,.F.)

oProces := TRSection():New(oReport,STR0002,{"DBB","DBC","SB1","SC7"},{STR0002})
oProces:SetTotalInLine(.F.)

TRCell():New(oProces,"DBC_HAWB"     	,,STR0002 ,PesqPict("DBC","DBC_HAWB")  	,TamSx3("DBC_HAWB")[1]  ,,{|| TRBCOM->DBC_HAWB           })
TRCell():New(oProces,"DBB_DOC"		 	,,STR0003 ,PesqPict("DBB","DBB_DOC")	,TamSx3("DBB_DOC")[1]	,,{|| TRBCOM->DBB_DOC			  })
TRCell():New(oProces,"DBC_ITEM"     	,,STR0004 ,PesqPict("DBC","DBC_ITEM")  	,TamSx3("DBC_ITEM")[1]  ,,{|| TRBCOM->DBC_ITEM           })
TRCell():New(oProces,"DBC_CODPRO"	 	,,STR0005 ,PesqPict("DBC","DBC_CODPRO")	,TamSx3("DBC_CODPRO")[1],,{|| TRBCOM->DBC_CODPRO		  })
TRCell():New(oProces,"B1_GRUPO"     	,,STR0007 ,PesqPict("SB1","B1_GRUPO")  	,TamSx3("B1_GRUPO")[1]  ,,{|| TRBCOM->B1_GRUPO           })
TRCell():New(oProces,"DBC_UM"       	,,STR0008 ,PesqPict("DBC","DBC_UM")    	,TamSx3("DBC_UM")[1]    ,,{|| TRBCOM->DBC_UM             })
TRCell():New(oProces,"DBC_QUANT"    	,,STR0009 ,PesqPict("DBC","DBC_QUANT") 	,TamSx3("DBC_QUANT")[1] ,,{|| TRBCOM->DBC_QUANT          })
TRCell():New(oProces,"DBC_PRECO"    	,,STR0010 ,PesqPict("DBC","DBC_PRECO") 	,TamSx3("DBC_PRECO")[1] ,,{|| xMoeda(TRBCOM->DBC_PRECO,TRBCOM->DBB_MOEDA,MV_PAR08,dDateConv)    })
TRCell():New(oProces,"DBC_TOTAL"    	,,STR0011 ,PesqPict("DBC","DBC_TOTAL") 	,TamSx3("DBC_TOTAL")[1] ,,{|| xMoeda(TRBCOM->DBC_TOTAL,TRBCOM->DBB_MOEDA,MV_PAR08,dDateConv)    })
TRCell():New(oProces,"DBC_LOCAL"    	,,STR0012 ,PesqPict("DBC","DBC_LOCAL") 	,TamSx3("DBC_LOCAL")[1] ,,{|| TRBCOM->DBC_LOCAL         })
TRCell():New(oProces,"DBC_DATPRF"   	,,STR0013 ,PesqPict("DBC","DBC_DATPRF")	,TamSx3("DBC_DATPRF")[1],,{|| STOD(TRBCOM->DBC_DATPRF)  })
TRCell():New(oProces,"DBC_PEDIDO"   	,,STR0014 ,PesqPict("DBC","DBC_PEDIDO")	,TamSx3("DBC_PEDIDO")[1],,{|| TRBCOM->DBC_PEDIDO		  })
TRCell():New(oProces,"DBC_ITEMPC"	 	,,STR0015 ,PesqPict("DBC","DBC_ITEMPC")	,TamSx3("DBC_ITEMPC")[1],,{|| TRBCOM->DBC_ITEMPC		  })
TRCell():New(oProces,"C7_QUANT"     	,,STR0016 ,PesqPict("SC7","C7_QUANT") 	,TamSx3("C7_QUANT")[1]  ,,{|| TRBCOM->C7_QUANT           })
TRCell():New(oProces,"C7_QUJE"      	,,STR0017 ,PesqPict("SC7","C7_QUANT")  	,TamSx3("C7_QUANT")[1]  ,,{|| TRBCOM->C7_QUJE            })
TRCell():New(oProces,"SALDO"        	,,STR0018 ,PesqPict("SC7","C7_QUANT")  	,TamSx3("C7_QUANT")[1]  ,,{|| TRBCOM->SALDO              })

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
	Local cQry 	:= ""
	Local cTpNf := GetMv("AR_TPNFSCO",,"5/8")
	
	cTpNf := StrTran(cTpNf,"/","','")
	cTpNf := Alltrim(cTpNf)
	If Substr(cTpNf,Len(cTpNf),1) == "'"
		cTpNf := Substr(cTpNf,1,Len(cTpNf)-3)
	Endif
	
	If Select("TRBCOM") > 0
		TRBCOM->(DbCloseArea())
	Endif
	
	cQry := " SELECT DBA_DTHAWB, DBC_HAWB, DBB_DOC, DBC_ITEM, DBB_ITEM, DBC_CODPRO, DBC_DESCRI, B1_GRUPO, DBC_UM, DBC_QUANT, DBC_PRECO, DBC_TOTAL, "+CRLF
	cQry += " DBC_LOCAL, DBC_DATPRF, DBC_PEDIDO, DBC_ITEMPC, C7_QUANT, C7_QUJE, (C7_QUANT - C7_QUJE) AS SALDO, DBB_MOEDA, DBB_EMISSA "+CRLF
	cQry += " FROM "+RetSqlName("DBB")+" DBB "+CRLF
	cQry += " INNER JOIN "+RetSqlName("DBA")+" DBA ON DBA_FILIAL = '"+xFilial("DBA")+"' AND DBA_HAWB = DBB_HAWB AND "+CRLF
	cQry += " DBA_DTHAWB BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' AND "+CRLF
	
	IF MV_PAR10 == 1
		cQry += " DBA_OK = '3' AND DBA_DT_ENC <> '' AND "+CRLF
	Else
		cQry += " DBA_DT_ENC = '' AND "+CRLF
	Endif
	cQry += " DBA.D_E_L_E_T_ = '' "+CRLF
	
	cQry += " INNER JOIN "+RetSqlName("DBC")+" DBC ON DBC_FILIAL = '"+xFilial("DBC")+"' AND DBC_HAWB = DBB_HAWB AND "+CRLF
	cQry += " SUBSTRING(DBC_ITEMPC,2,3) = DBB_ITEM AND DBC_CODPRO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' AND DBC.D_E_L_E_T_ = '' "+CRLF
	cQry += " INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' AND B1_COD = DBC_CODPRO AND SB1.D_E_L_E_T_ = '' "+CRLF
	cQry += " INNER JOIN "+RetSqlName("SC7")+" SC7 ON C7_FILIAL = '"+xFilial("SC7")+"' AND C7_NUM = DBC_PEDIDO AND C7_ITEM = DBC_ITEMPC "+CRLF
	
	If MV_PAR07 == 1
		cQry += " AND (C7_QUANT-C7_QUJE) <> 0 "+CRLF
	Endif
	
	cQry += " AND SC7.D_E_L_E_T_ = '' "+CRLF
	
	cQry += " WHERE "+CRLF
	cQry += " DBB_FILIAL = '"+xFilial("DBB")+"' "+CRLF
	cQry += " AND DBB_HAWB BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+CRLF
	cQry += " AND DBB_TIPONF IN ('"+cTpNf+"') "
	cQry += " AND DBB.D_E_L_E_T_ = '' "+CRLF
	cQry += " ORDER BY DBB_HAWB "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "TRBCOM"
	
	oReport:SetMeter(TRBCOM->(RecCount()))
	
	While TRBCOM->(!EOF())
	
		oReport:IncMeter(1)
	
		If MV_PAR09 == 1
			dDateConv := STOD(TRBCOM->DBB_EMISSA)
		Else
		    dDateConv := dDataBase
		Endif
	
		oProces:Init()
	
		oProces:PrintLine()
	
		TRBCOM->(DbSkip())
	EndDo
#ELSE
	Aviso(STR0001,STR0019,{STR0020})//"Relatório disponível apenas para ambiente TopConnect."  

#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Parametros del Reporte                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1(cPerg)
Local nTamPrc	:= TamSX3("DBB_HAWB")[1]
Local nTamPro	:= TamSX3("DBC_CODPRO")[1]       
Local aHelpPor :={} 
Local aHelpEng :={} 
Local aHelpSpa :={} 

//-------------------------------------------MV_PAR01--------------------------------------------
aHelpPor := {"Número inicial do processo a ser "  ,"considerado na filtragem do cadastro."}
aHelpEng := {"Initial number of the process to be","consider in the filtering of","file." }
aHelpSpa := {"Número inicial del proceso a ser"   ,"considerado en filtro del archivo."}
PutSX1(cPerg,"01","Processo de?","Proceso desde ?","From Process?",;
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
aHelpPor := {"Produto inicial a ser ",	"considerado na filtragem do cadastro."}
aHelpEng := {"Initial product to  ","consider in the filtering of","file." }
aHelpSpa := {"Producto inicial a ser  ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"05","Produto de?","Producto desde?","From Products?",;
		"mv_ch5","C",nTamPro,;
		0,0,"G",;
		"","","",;
		"","mv_par05","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR06--------------------------------------------       
aHelpPor := {"Produto final a ser",	"considerada na filtragem do cadastro."}
aHelpEng := {"Final product to ","consider in the filtering of","file." }
aHelpSpa := {"Producto final a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"06","Produto Até?","Producto hasta?","To Products?",;
		"mv_ch6","C",nTamPro,;
		0,0,"G",;
		"","","",;
		"","mv_par06","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR07--------------------------------------------     
aHelpPor := {"Selecione o tipo de filtragem",	" utilizada:"}
aHelpEng := {"Date of issue to be final ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision final a ser ",	"considerado en filtro del archivo."}
PutSX1(cPerg,"07","Visualizar?","Visualizar?","Visualize?",;
		"mv_ch7","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par07","Pendentes",;
		"Pendientes","Pendientes","",;
		"Todos","Todos","Todos",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR08--------------------------------------------        
aHelpPor := {"Moeda a ser considerada  "," na impressao do relatório."}
aHelpEng := {"Currency to consider   ","in report print." }
aHelpSpa := {"Moneda a ser considerada  ",	"en la impresiondel informe."}
PutSX1(cPerg,"08","Moedas?","Moneda?","Currency?",;
		"mv_ch8","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par08","1",;
		"1","1","",;
		"2","2","2",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR09-------------------------------------------- 
aHelpPor := {"Taxa de Cambio a ser ",	"considerada no cadastro."}
aHelpEng := {"Exchange rate to be ","consider in the file." }
aHelpSpa := {"Tasa Moneda que se ",	"considerada del archivo."}  
PutSX1(cPerg,"09","Taxa de câmbio?","Tasa Moneda?","Exchange rate?",;
		"mv_ch9","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par09","Movimento",;
		"Movimiento","Transaction","",;
		"Dia","Dia","Day",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

//-------------------------------------------MV_PAR10--------------------------------------------    
aHelpPor := {"Informe se considera status ",	" de finalizado."}
aHelpEng := {"Tell status is considered ","finalized." }
aHelpSpa := {"Dile a condición de que se ",	"considera finalizado."}
PutSX1(cPerg,"10","Finalizado?","Finalizado?","Finalized?",;
		"mv_cha","N",1,;
		0,1,"C",;
		"","","",;
		"","mv_par10","Sim",;
		"Si","Yes","",;
		"Não","No","No",;
		"","","",;
		"","","",;
		"","","",;
		aHelpPor,aHelpEng,aHelpSpa)

Return