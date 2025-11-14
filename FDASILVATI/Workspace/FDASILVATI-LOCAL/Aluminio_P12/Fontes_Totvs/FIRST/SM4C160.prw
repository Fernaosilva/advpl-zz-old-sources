#INCLUDE "SM4C160.ch"
#INCLUDE "SDIC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM4C160    บAutor  ณDavid Moraes       บ Data ณ  25/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de Faturamento/Vendas Mensal                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM4C160()
Local cPerg      := "M4C160"
Local aArqTemp   := {}
Local cTemp      := CriaTrab(,.F.)
Local aPerg      := 	{;
						{cPerg,"01",STR0001,STR0001,STR0001,"mv_ch1","N",04,0,0,"G","M4C160Ano","mv_par01","","","","2012","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"02",STR0002,STR0002,STR0002,"mv_ch2","C",02,0,0,"G","M4C160Per","mv_par02","","","","01","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"03",STR0003,STR0003,STR0003,"mv_ch3","C",02,0,0,"G","M4C160Per","mv_par03","","","","12","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"04",STR0004,STR0004,STR0004,"mv_ch4","C",06,0,0,"G","","mv_par04","","",""," ","","","","","","","","","","","","","","","","","","","","","SAL"},;
						{cPerg,"05",STR0005,STR0005,STR0005,"mv_ch5","C",06,0,0,"G","","mv_par05","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAL"},;
						{cPerg,"06",STR0006,STR0006,STR0006,"mv_ch6","C",15,0,0,"G","","mv_par06","","","",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
						{cPerg,"07",STR0007,STR0007,STR0007,"mv_ch7","C",15,0,0,"G","","mv_par07","","","","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
						{cPerg,"08",STR0008,STR0008,STR0008,"mv_ch8","N",01,0,1,"C","","mv_par08","Cli X Prod","Cli X Prod","Cli X Prod","","","Prod X Cli","Prod X Cli","Prod X Cli","","","Pro X Reg X Cli","Pro X Reg X Cli","Pro X Reg X Cli","","","","","","","","","","","",""},;
						{cPerg,"09",STR0009,STR0009,STR0009,"mv_ch9","N",01,0,1,"C","M4C160Per","mv_par09","Valor","Valor","Valor","","","Quantidade","Quantidade","Quantidade","","","Ambos","Ambos","Ambos","","","","","","","","","","","",""},;
						{cPerg,"10",STR0010,STR0010,STR0010,"mv_cha","N",01,0,1,"C","","mv_par10","NF de Saํda","NF de Saํda","NF de Saํda","","","Pedido de Venda","Pedido de Venda","Pedido de Venda","","","","","","","","","","","","","","","","",""},;
						{cPerg,"11",STR0026,STR0026,STR0026,"mv_chb","N",01,0,1,"C","","mv_par11","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},;
						{cPerg,"12",STR0049,STR0049,STR0049,"mv_chc","N",01,0,1,"C","","mv_par12","Valor","Valor","Valor","","","Quantidade","Quantidade","Quantidade","","","","","","","","","","","","","","","","",""},;
						{cPerg,"13",STR0057,STR0057,STR0057,"mv_chd","C",06,0,0,"G","","mv_par13","","","","      ","","","","","","","","","","","","","","","","","","","","","SA9"},;
						{cPerg,"14",STR0058,STR0058,STR0058,"mv_che","C",06,0,0,"G","","mv_par14","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA9"},;
						{cPerg,"15",STR0059,STR0059,STR0059,"mv_chf","C",01,0,1,"C","","mv_par15",STR0060,STR0060,STR0060,"","",STR0061,STR0061,STR0061,"","",STR0062,STR0062,STR0062,"","","","","","","","","","","",""},; //"Considerar pedidos?"
						{cPerg,"16",STR0063,STR0063,STR0063,"mv_chg","N",1,0,1,"C","","mv_par16","Sim","Sim","Sim","","","Nใo","Nใo","Nใo","","","","","","","","","","","","","","","","",""}; //"Abate Devolucao? "
						}


CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0041)//"Relat๓rio apenas em formato Personalizแvel. Verifique o parโmetro MV_TREPORT."
ElseIf GetMv("MV_TREPORT", , 2) == 3 .Or. GetMv("MV_TREPORT", , 2) == 2  
	If  FindFunction("TRepInUse") .And. TRepInUse() 
		Pergunte(cPerg,.T.)

		aAdd(aArqTemp,{"FILIAL"     ,"C",04,0})
		aAdd(aArqTemp,{"PESSOA"     ,"C",06,0})
		aAdd(aArqTemp,{"REGIAO"     ,"C",06,0})
		aAdd(aArqTemp,{"CODPROD"    ,"C",15,0})
		aAdd(aArqTemp,{"QUANT"      ,"N",14,5})
		aAdd(aArqTemp,{"VALOR"      ,"N",14,2})
		aAdd(aArqTemp,{"JAN"        ,"N",14,2})
		aAdd(aArqTemp,{"FEV"        ,"N",14,2})
		aAdd(aArqTemp,{"MAR"        ,"N",14,2})
		aAdd(aArqTemp,{"ABR"        ,"N",14,2})
		aAdd(aArqTemp,{"MAI"        ,"N",14,2})
		aAdd(aArqTemp,{"JUN"        ,"N",14,2})
		aAdd(aArqTemp,{"JUL"        ,"N",14,2})
		aAdd(aArqTemp,{"AGO"        ,"N",14,2})
		aAdd(aArqTemp,{"SET"        ,"N",14,2})
		aAdd(aArqTemp,{"OUT"        ,"N",14,2})
		aAdd(aArqTemp,{"NOV"        ,"N",14,2})
		aAdd(aArqTemp,{"DEZ"        ,"N",14,2})

		//-- Cria Arquivo de Trabalho
		DbCreate(cTemp,aArqTemp)
		DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

		If MV_PAR08 == 1
			IndRegua(cTemp,cTemp,"FILIAL+PESSOA+CODPROD",,,"Indice Temporแrio...")  //"Indice Tempor rio..."
		ElseIf MV_PAR08 == 2
			IndRegua(cTemp,cTemp,"FILIAL+CODPROD+PESSOA",,,"Indice Temporแrio...")  //"Indice Tempor rio..."
		ElseIf MV_PAR08 == 3
			IndRegua(cTemp,cTemp,"FILIAL+CODPROD+REGIAO+PESSOA",,,"Indice Temporแrio...")  //"Indice Tempor rio..."
		EndIf
		
		oReport:= ReportDef(cPerg,cTemp)
		oReport:PrintDialog()
		
		DbSelectArea(cTemp)
		DbCloseArea()
		FErase(cTemp+GetDbExtension())
		FErase(cTemp+OrdBagExt())
	Else
		Alert(STR0041)//"Relat๓rio apenas em formato Personalizแvel. Verifique o parโmetro MV_TREPORT."
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณDavid Moraes        บ Data ณ  25/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Defini็ใo do objeto do relat๓rio personalizแvel e das      บฑฑ
ฑฑบ          ณ se็๕es que serใo utilizadas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef(cPerg,cTemp)
Local oReport
Local oSec1
Local oSec11
Local oSec12
Local oTotVal
Local oTotQuant
Local cAliasCab  := ""
Local cAliasItem := ""
Local cMascara   := ""
Local nQuebra1   := MV_PAR08

oReport:= TReport():New("SM4C160",STR0011, If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,nQuebra1,cTemp,oTotVal,oTotQuant)},STR0011,,,,,.F.)//"Faturamento/Vendas Mensal"
If mv_par08 == 3
	oReport:SetPortrait()
Else
	oReport:SetLandscape()
EndIf
oReport:SetTotalInLine(.F.)

If MV_PAR08 == 1//CLIENTE
	cAliasCab := "SA1"
	cAliasItem:= "SB1"	
Else//PRODUTO	
	cAliasCab := "SB1"
	cAliasItem:= "SA1"	 
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabecalho                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSec1 := TRSection():New(oReport,STR0031,{cAliasCab})//Cabe็alho
oSec1:SetLineStyle(.T.)//Define se imprime as c้lulas da se็ใo em linhas
TRCell():New(oSec1,"cAnoBase"    ,cAliasCab,STR0039,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("B1_CODPROD" )[1]+5,/*lPixel*/,)//"Ano Base"
TRCell():New(oSec1,"cPeriodo"    ,cAliasCab,STR0042,PesqPict("SEC","EC_DESCRI"  ),TamSX3("EC_DESCRI" )[1]      ,/*lPixel*/,)//"Periodo"
oSec1:Cell("cPeriodo"):SetCellBreak(.T.)
TRCell():New(oSec1,"cEspaco"     ,cAliasCab,STR0050,PesqPict("SEC","EC_DESCRI"  ),TamSX3("EC_DESCRI" )[1]      ,/*lPixel*/,)//"ESPACO"
oSec1:Cell("cEspaco"):SetCellBreak(.T.)
TRCell():New(oSec1,"cQuebCod"    ,cAliasCab,STR0024,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("B1_CODPROD" )[1]  ,/*lPixel*/,)//"C๓digo"
TRCell():New(oSec1,"cQuebDesc"   ,cAliasCab,STR0025,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("B1_DESCRI"  )[1]  ,/*lPixel*/,)//"Descricao"
oSec1:Cell("cQuebDesc"):SetCellBreak(.T.)
TRCell():New(oSec1,"cRegiao"     ,cAliasCab,STR0051,"!@"                             ,110  ,/*lPixel*/,)//"Regiใo"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPeriodo                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSec11 := TRSection():New(oSec1,STR0032,{cAliasItem},,,,,,.T.)//Perํodo
oSec11:SetTotalInLine(.F.)
TRCell():New(oSec11,"cQuebCod"    ,cAliasItem,STR0024,/*PesqPict("SED","ED_CODCAT" )*/,TamSX3("B1_CODPROD" )[1]+10,/*lPixel*/,)//"C๓digo"
TRCell():New(oSec11,"cQuebDesc"   ,cAliasItem,STR0025,/*PesqPict("SED","ED_CODCAT" )*/,20,/*lPixel*/,,,,)//"Descricao"
TRCell():New(oSec11,"cJan"        ,cAliasItem,STR0012,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Janeiro
TRCell():New(oSec11,"cFev"  	   ,cAliasItem,STR0013,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Feveiro
TRCell():New(oSec11,"cMar"        ,cAliasItem,STR0014,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Marco
TRCell():New(oSec11,"cAbr"        ,cAliasItem,STR0015,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Abril
TRCell():New(oSec11,"cMai"        ,cAliasItem,STR0016,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Maio
TRCell():New(oSec11,"cJun"        ,cAliasItem,STR0017,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Junho
TRCell():New(oSec11,"cJul"        ,cAliasItem,STR0018,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Julho
TRCell():New(oSec11,"cAgo"        ,cAliasItem,STR0019,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Agosto
TRCell():New(oSec11,"cSet"        ,cAliasItem,STR0020,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Setembro
TRCell():New(oSec11,"cOut"        ,cAliasItem,STR0021,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Outubro
TRCell():New(oSec11,"cNov"        ,cAliasItem,STR0022,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Novembro
TRCell():New(oSec11,"cDez"        ,cAliasItem,STR0023,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Dezembro
TRCell():New(oSec11,"cValor"     ,cAliasItem,STR0036,PesqPict("SD2","D2_VALBRUT" ),TamSX3("D2_VALBRUT" )[1]+4,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Valor
TRCell():New(oSec11,"cQuant"     ,cAliasItem,STR0037,PesqPict("SD2","D2_VALBRUT") ,TamSX3("D2_VALBRUT" )[1]    ,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Quantidade
TRCell():New(oSec11,"cPerc"		 ,cAliasItem,STR0038,PesqPict("SD2","D2_VALBRUT") ,TamSX3("D2_VALBRUT")[1]   ,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//%

TRFunction():New(oSec11:Cell("cJan")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cFev")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cMar")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cAbr")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cMai")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cJun")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cJul")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cAgo")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cSet")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cOut")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cNov")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSec11:Cell("cDez")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotVal := TRFunction():New(oSec11:Cell("cValor")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotQuant := TRFunction():New(oSec11:Cell("cQuant")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTotal por produto (apenas para MV_PAR08 == 3)            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSec12 := TRSection():New(oSec1,STR0031,{cAliasCab},,,,,,.T.)//Cabe็alho
oSec12:SetLineStyle(.F.)//Define se imprime as c้lulas da se็ใo em linhas
TRCell():New(oSec12,"cCodProd"    ,cAliasCab   ,STR0055     ,"!@"                            ,TamSX3("B1_CODPROD" )[1]+10  ,/*lPixel*/,)
TRCell():New(oSec12,"cDescProd"   ,cAliasCab   ,STR0056     ,"!@"                            ,20                           ,/*lPixel*/,)
TRCell():New(oSec12,"nValor"      ,cAliasCab   ,STR0036     ,PesqPict("SD2","D2_VALBRUT")    ,TamSX3("D2_VALBRUT" )[1]+4   ,/*lPixel*/,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec12,"nQuant"      ,cAliasCab   ,STR0037     ,PesqPict("SD2","D2_VALBRUT")    ,TamSX3("D2_VALBRUT" )[1]     ,/*lPixel*/,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec12,"nPercTot"    ,cAliasCab   ,STR0052     ,PesqPict("SD2","D2_VALBRUT")    ,TamSX3("D2_VALBRUT")[1]      ,/*lPixel*/,,"RIGHT",.T.,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrint บAutor  ณDavid Moraes      บ Data ณ 25/07/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณImprime o relat๓rio definido pelo usuario de acordo com as  ณฑฑ
ฑฑณ          ณse็๕es/c้lulas criadas na fun็ใo ReportDef definida acima.  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint(oReport,nQuebra1,cTemp,oTotVal,oTotQuant)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local cQuebra    := ""
Local cMascara   := ""
Local lProc      := M4C160Proc(oReport,cTemp)
Local aProcCurva := {}
Local nX         := 0
Local nY         := 0
Local lBase      := .T.
Local lImprime   := .T.
Local lQuebra1   := .F.
Local cAliasCab  := ""
Local cAliasItem := ""
Local nPerProT   := 0
Local nValProT   := 0
Local nQtdProT   := 0
Local nValProP   := 0
Local nQtdProP   := 0
Local aPeriodo   := {STR0012,STR0013,STR0014,STR0015,STR0016,;
					   STR0017,STR0018,STR0019,STR0020,STR0021,;
					   STR0022,STR0023} 

DbSelectArea(cTemp)
DbGoTop()

If nQuebra1 <> MV_PAR08
	lImprime   := .F.
	lQuebra1   := .T.
EndIf

If MV_PAR08 == 1//CLIENTE
	cAliasCab := "SA1"
	cAliasItem  := "SB1"
Else//PRODUTO ou PRODUTO+REGIAO
	cAliasCab := "SB1"
	cAliasItem  := "SA1"
EndIf

IF MV_PAR09 == 3
	If MV_PAR02 <> MV_PAR03
		lImprime := .F.
	EndIf
EndIf

If MV_PAR02 > MV_PAR03
	lProc := .F.
EndIf

oSec1:Cell("cQuebDesc"):SetTitle("")
oSec1:Cell("cPeriodo" ):SetTitle("")
oSec1:Cell("cEspaco"  ):SetTitle("")
oSec12:Cell("cCodProd"):SetTitle("")
oSec12:Cell("cDescProd"):SetTitle("")
oSec12:Cell("nValor"):SetTitle("")
oSec12:Cell("nQuant"):SetTitle("")
oSec12:Cell("nPercTot"):SetTitle("")

If MV_PAR08 == 3
	TRFunction():New(oSec11:Cell("cPerc")	    ,/* cID */,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotVal:SetEndReport(.F.)
	oTotQuant:SetEndReport(.F.)
	oReport:SetPortrait()
EndIf 

If MV_PAR09 <> 3 .And. lProc
	oSec11:Cell("cValor"):Disable()
	oSec11:Cell("cQuant"):Disable()
	oSec11:Cell("cPerc" ):Disable()

	If !(MV_PAR02 <= "01" .AND. MV_PAR03 >= "01")
		oSec11:Cell("cJan"):Disable()
	EndIf
	If !(MV_PAR02 <= "02" .AND. MV_PAR03 >= "02")
		oSec11:Cell("cFev"):Disable()
	EndIf
	If !(MV_PAR02 <= "03" .AND. MV_PAR03 >= "03")
		oSec11:Cell("cMar"):Disable()
	EndIf
	If !(MV_PAR02 <= "04" .AND. MV_PAR03 >= "04")
		oSec11:Cell("cAbr"):Disable()
	EndIf
	If !(MV_PAR02 <= "05" .AND. MV_PAR03 >= "05")
		oSec11:Cell("cMai"):Disable()
	EndIf
	If !(MV_PAR02 <= "06" .AND. MV_PAR03 >= "06")
		oSec11:Cell("cJun"):Disable()
	EndIf
	If !(MV_PAR02 <= "07" .AND. MV_PAR03 >= "07")
		oSec11:Cell("cJul"):Disable()
	EndIf
	If !(MV_PAR02 <= "08" .AND. MV_PAR03 >= "08")
		oSec11:Cell("cAgo"):Disable()
	EndIf
	If !(MV_PAR02 <= "09" .AND. MV_PAR03 >= "09")
		oSec11:Cell("cSet"):Disable()
	EndIf
	If !(MV_PAR02 <= "10" .AND. MV_PAR03 >= "10")
		oSec11:Cell("cOut"):Disable()
	EndIf
	If !(MV_PAR02 <= "11" .AND. MV_PAR03 >= "11")
		oSec11:Cell("cNov"):Disable()
	EndIf
	If !(MV_PAR02 <= "12" .AND. MV_PAR03 >= "12")
		oSec11:Cell("cDez"):Disable()
	EndIf

	While !oReport:Cancel() .And. (cTemp)->( !Eof() ) .And. lImprime

		If MV_PAR08 == 1
			cQuebra := cTemp + '->PESSOA'		
		ElseIf MV_PAR08 == 2
			cQuebra := cTemp + '->CODPROD'
		ElseIf MV_PAR08 == 3
			cQuebra := cTemp + '->REGIAO' + " + " + cTemp + '->CODPROD'
		EndIf

		oSec1:Init()

		If lBase
			oSec1:Cell("cAnoBase"):SetValue(CVALTOCHAR(MV_PAR01))
			lBase := .F.
		Else
			oSec1:Cell("cAnoBase"):lHeaderVisible:= .F.
			oSec1:Cell("cAnoBase"):SetValue("")
		EndIf

		oSec11:Init()

		lImpCli := .T.
		cQuebra1 := &cQuebra
		While  (cTemp)->( !Eof()) .And.  &cQuebra == cQuebra1
			
			oSec1:Cell("cQuebDesc"):lHeaderVisible:= .F.
			oSec1:Cell("cPeriodo" ):lHeaderVisible:= .F.
			oSec1:Cell("cEspaco"  ):lHeaderVisible:= .F.
			
			If 	lImpCli

				If MV_PAR08 == 1
					TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+&cQuebra})

					oSec1:Cell("cQuebCod"):SetTitle(STR0029)//Cliente
					oSec1:Cell("cQuebCod"):SetValue(&cQuebra)
					oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,&cQuebra,"A1_NOME"))
				ElseIf MV_PAR08 == 2
					TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+&cQuebra})

					oSec1:Cell("cQuebCod"):SetTitle(STR0030)//Produto
					oSec1:Cell("cQuebCod"):SetValue(&cQuebra)
					oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,&cQuebra,"B1_DESCRI"))
				ElseIf MV_PAR08 == 3
					TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+(cTemp)->CODPROD })
					
					oSec1:Cell("cQuebCod"):SetTitle(STR0030)//Produto
					oSec1:Cell("cQuebCod"):SetValue((cTemp)->CODPROD)
					oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,(cTemp)->CODPROD,"B1_DESCRI"))
					oSec1:Cell("cRegiao"):SetValue((cTemp)->REGIAO + " - " + POSICIONE("SA9",1,(cTemp)->REGIAO,"A9_DESCRI"))
				EndIf

				lImpCli := .F.
				oSec1:PrintLine()		
			EndIf

			If MV_PAR08 == 1
				//Produto
				TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->CODPROD})

				oSec11:Cell("cQuebCod"):SetValue((cTemp)->CODPROD)
				oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,(cTemp)->CODPROD,"B1_DESCRI"))
			ElseIf MV_PAR08 == 2 .Or. MV_PAR08 == 3
				TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->PESSOA})

				oSec11:Cell("cQuebCod"):SetValue((cTemp)->PESSOA)
				oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,(cTemp)->PESSOA,"A1_NOME"))
			EndIf
			
			If !Empty((cTemp)->JAN)
				oSec11:Cell("cJan"):SetValue((cTemp)->JAN)
			Else
				oSec11:Cell("cJan"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->FEV)
				oSec11:Cell("cFev"):SetValue((cTemp)->FEV)
			Else
				oSec11:Cell("cFev"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->MAR)
				oSec11:Cell("cMar"):SetValue((cTemp)->MAR)
			Else
				oSec11:Cell("cMar"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->ABR)
				oSec11:Cell("cAbr"):SetValue((cTemp)->ABR)
			Else
				oSec11:Cell("cAbr"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->MAI)
				oSec11:Cell("cMai"):SetValue((cTemp)->MAI)
			Else
				oSec11:Cell("cMai"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->JUN)
				oSec11:Cell("cJun"):SetValue((cTemp)->JUN)
			Else
				oSec11:Cell("cJun"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->JUL)
				oSec11:Cell("cJul"):SetValue((cTemp)->JUL)
			Else
				oSec11:Cell("cJul"):SetValue(0)//Limpa a Variavel
			EndIf			
			If !Empty((cTemp)->AGO)
				oSec11:Cell("cAgo"):SetValue((cTemp)->AGO)
			Else
				oSec11:Cell("cAgo"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->SET)
				oSec11:Cell("cSet"):SetValue((cTemp)->SET)
			Else
				oSec11:Cell("cSet"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->OUT)
				oSec11:Cell("cOut"):SetValue((cTemp)->OUT)
			Else
				oSec11:Cell("cOut"):SetValue(0)//Limpa a Variavel			
			EndIf
			If !Empty((cTemp)->NOV)
				oSec11:Cell("cNov"):SetValue((cTemp)->NOV)
			Else
				oSec11:Cell("cNov"):SetValue(0)//Limpa a Variavel
			EndIf
			If !Empty((cTemp)->DEZ)
				oSec11:Cell("cDez"):SetValue((cTemp)->DEZ)
			Else
				oSec11:Cell("cDez"):SetValue(0)//Limpa a Variavel
			EndIf						

			If MV_PAR08 == 1
				oSec11:SetTotalText(STR0027)//"Total Cliente"
			ElseIf MV_PAR08 == 2
				oSec11:SetTotalText(STR0028)//"Total Produto"
			ElseIf MV_PAR08 == 3
				oSec11:SetTotalText(STR0053)//"Total Regiใo"
			EndIf

			oSec11:PrintLine()	
			(cTemp)->( DbSkip())
		EndDo
		
		oSec11:Finish()	
		If MV_PAR08 == 1
			cQuebra := (cTemp)->PESSOA
		Else
			cQuebra := (cTemp)->CODPROD
		EndIf
	EndDo
	oSec1:Finish()
ElseIf lProc//Ambos
	If lImprime
		oSec11:Cell("cJan"):Disable()
		oSec11:Cell("cFev"):Disable()
		oSec11:Cell("cMar"):Disable()
		oSec11:Cell("cJun"):Disable()
		oSec11:Cell("cAbr"):Disable()
		oSec11:Cell("cMai"):Disable()
		oSec11:Cell("cJun"):Disable()
		oSec11:Cell("cJul"):Disable()
		oSec11:Cell("cAgo"):Disable()
		oSec11:Cell("cSet"):Disable()
		oSec11:Cell("cOut"):Disable()
		oSec11:Cell("cNov"):Disable()
		oSec11:Cell("cDez"):Disable()

		aProcCurva:= M4C160Abc(cTemp)//Curva ABC

		For nX := 1 To Len(aProcCurva)
			oSec1:Init()

			oSec1:Cell("cQuebDesc"):lHeaderVisible:= .F.

			If lBase
				oSec1:Cell("cAnoBase"):SetValue(CValToChar(MV_PAR01))
				oSec1:Cell("cPeriodo"):SetValue(aPeriodo[VAL(MV_PAR02)])//Periodo
				lBase := .F.
			Else
				oSec1:Cell("cPeriodo"):Disable()
				oSec1:Cell("cAnoBase"):Disable()
			EndIf

			If MV_PAR08 == 1
				oSec1:Cell("cQuebCod"):SetTitle(STR0029)//Cliente
				oSec1:Cell("cQuebCod"):SetValue(aProcCurva[nX][1])
				oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,aProcCurva[nX][1],"A1_NOME"))
			ElseIf MV_PAR08 == 2
				oSec1:Cell("cQuebCod"):SetTitle(STR0030)//Produto
				oSec1:Cell("cQuebCod"):SetValue(aProcCurva[nX][1])
				oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,aProcCurva[nX][1],"B1_DESCRI"))
			ElseIf MV_PAR08 == 3
				oSec1:Cell("cQuebCod"):SetTitle(STR0030)//Produto
				oSec1:Cell("cQuebCod"):SetValue(aProcCurva[nX][1])
				oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,aProcCurva[nX][1],"B1_DESCRI"))
				oSec1:Cell("cRegiao"):SetValue(aProcCurva[nX][6] + " - " + POSICIONE("SA9",1,aProcCurva[nX][6],"A9_DESCRI"))
			EndIf

			oSec1:PrintLine()
			oSec1:Finish()

			oSec11:Init()		
			For nY := 1 To Len(aProcCurva[nX][4])
			
				If MV_PAR08 == 1
					//Produto
					oSec11:Cell("cQuebCod"):SetValue(aProcCurva[nX][4][nY][1])
					oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,aProcCurva[nX][4][nY][1],"B1_DESCRI"))
				ElseIf MV_PAR08 == 2 .Or. MV_PAR08 == 3
					oSec11:Cell("cQuebCod"):SetValue(aProcCurva[nX][4][nY][1])
					oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,aProcCurva[nX][4][nY][1],"A1_NOME"))
				EndIf
				
				oSec11:Cell("cQuant"):SetValue(aProcCurva[nX][4][nY][2])
				oSec11:Cell("cValor"):SetValue(aProcCurva[nX][4][nY][3])
				oSec11:Cell("cPerc" ):SetValue(aProcCurva[nX][4][nY][4])
				
				If MV_PAR08 == 1
					oSec11:SetTotalText(STR0027)//"Total Cliente"
				ElseIf MV_PAR08 == 2
					oSec11:SetTotalText(STR0028)//"Total Produto"
				ElseIf MV_PAR08 == 3
					oSec11:SetTotalText(STR0053)//"Total Regiใo"
				EndIf
				
				oSec11:PrintLine()
				
			Next nY
			
			lOrdem := .T.
			
			oSec11:Finish()
			
			If MV_PAR08 == 3
				nPerProT += aProcCurva[nX][5]
			EndIf
			nValProT += aProcCurva[nX][3]
			nQtdProT += aProcCurva[nX][2]
			nValProP += aProcCurva[nX][3]
			nQtdProP += aProcCurva[nX][2]
			If MV_PAR08 == 3 .And. aProcCurva[nX][5] > 0
				
				oSec12:Init()
				oSec12:Cell("cCodProd"):SetValue(STR0052)
				oSec12:Cell("cDescProd"):SetValue()
				oSec12:Cell("nValor"):SetValue(nQtdProP)
				oSec12:Cell("nQuant"):SetValue(nValProP)
				oSec12:Cell("nPercTot"):SetValue(aProcCurva[nX][5])
				oSec12:PrintLine()
				oSec12:Finish()
				oReport:ThinLine()
				nValProP := 0
				nQtdProP := 0
			EndIf
			
		Next nX
		
		oSec12:Init()
		oSec12:Cell("cCodProd"):SetValue(STR0054)
		oSec12:Cell("cDescProd"):SetValue("")
		oSec12:Cell("nValor"):SetValue(nQtdProT)
		oSec12:Cell("nQuant"):SetValue(nValProT)
		oSec12:Cell("nPercTot"):SetValue(nPerProT)
		oSec12:PrintLine()
		oSec12:Finish()
		oReport:ThinLine()
		
	EndIf		
EndIf

If !lProc
	MsgAlert(STR0045,STR0043)//"O parโmetro MV_PAR03(At้ Perํodo?) nใo pode ser menor que o parโmetro MV_PAR02(De Perํodo?)"
	oReport:CancelPrint()//Cancela a impressใo do relat๓rio
EndIf

If lQuebra1
	MsgAlert(STR0033,STR0035)//"O parโmetro MV_PAR08 (Listar por) nใo pode ser alterado na tela de impressใo!"
	oReport:CancelPrint()//Cancela a impressใo do relat๓rio
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM4C160Proc  บAutor  ณDavid Moraes      บ Data ณ 25/07/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณExecuta o processamento do Faturamento Anual e grava no     ณฑฑ
ฑฑณ          ณtemporario                                                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M4C160Proc(oReport,cTemp)
Local cAlias    := ""
Local cPrefixo  := ""
Local cFil      := ""
Local cPeriodo  := ""
Local cPessoa   := ""
Local cRegiao   := ""
Local cParam1   := ""
Local cParam2   := ""
Local cChave    := ""
Local cQuebra   := ""
Local nQuant    := 0
Local nTotal    := 0
Local nTotFat   := 0
Local lFilCabec := .T.
Local lFilItem  := .T.
Local lRet      := .T.
Local dDataIni
Local dDataFim
Local aAbateDev := {}

If MV_PAR10 == 1
	cAlias    := "SF2" 
	cPrefixo  := "F2"
	cAliasIt  := "SD2"
	cPrefixIt := "D2"
Else
	cAlias    := "SC5"
	cPrefixo  := "C5"
	cAliasIt  := "SC6"
	cPrefixIt := "C6"
EndIf

dDataIni := CtoD('01/'+MV_PAR02+'/'+CValToChar(MV_PAR01))
dDataFim := LastDay(CtoD('01'+'/'+MV_PAR03+'/'+CValToChar(MV_PAR01)))

If MV_PAR10 == 1
	DbSelectArea("SF2")
	DbSetOrder(6)//EMISSAO
	cFilter    :=  " F2_FILIAL == '" + xFilial("SF2") + "' .And. "
	cFilter    +=  " DtoS(F2_EMISSAO) >= '" + Dtos(dDataIni) + "' .And. Dtos(F2_EMISSAO) <= '" + Dtos(dDataFim) + "' .And."
	cFilter    +=  " F2_PESSOA >= '" + MV_PAR04 + "' .And. F2_PESSOA <= '" + MV_PAR05 +  "' .And."
	cFilter    +=  " F2_STATUS == '1' "
	cFilter    +=  ".And. F2_TIPO == '1'" //Considerar apenas notas normais norelat๓rio
Else
	DbSelectArea("SC5")
	//DbSetOrder(4)//EMISSAO
	cFilter    :=  " C5_FILIAL == '" + xFilial("SC5") + "' .And. "
	cFilter    +=  " DtoS(C5_EMISSAO) >= '" + Dtos(dDataIni) + "' .And. Dtos(C5_EMISSAO) <= '" + Dtos(dDataFim) + "' .And."
	cFilter    +=  " C5_PESSOA >= '" + MV_PAR04 + "' .And. C5_PESSOA <= '" + MV_PAR05 + "' .And. "
	cFilter    +=  "C5_TIPO == '1'" //Considerar apenas notas normais norelat๓rio
	If mv_par15 == 1
		cFilter    +=  " .And. C5_STATUS <> '7' .And. C5_STATUS  <> '8'"
		cFilter    +=  " .And. C5_STATUS <> '4' .And. C5_STATUS  <> '9'"
	ElseIf mv_par15 == 2
		cFilter    +=  " .And. (C5_STATUS == '4' .Or. C5_STATUS  == '9')"
	Else
		cFilter    +=  " .And. C5_STATUS <> '7' .And. C5_STATUS  <> '8'"
	Endif
EndIf

(cAlias)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAlias)->( dbGoTop() )

DbSelectArea("SA1") 
DbSetOrder(1)

DbSelectArea("SB1") 
DbSetOrder(1)

DbSelectArea("SD2") 
DbSetOrder(1)

DbSelectArea("SC6")
DbSetOrder(1)

While (cAlias)->(!Eof())

	If MV_PAR10 == 1//Documento de Saํda
		cChave := (cAlias)->(&(cPrefixo+'_DOC')+&(cPrefixo+'_SERIE')+&(cPrefixo+'_PESSOA'))
		cQuebra:= "SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA)"					
		
	Else//Pedido de Venda
		cChave := (cAlias)->(&(cPrefixo+'_NUM'))
		cQuebra:= "SC5->(C5_FILIAL+C5_NUM) == SC6->(C6_FILIAL+C6_NUM)"
	EndIf
	
	(cAliasIt)->(Dbseek(xFilial(cAliasIt)+ cChave))
	While (cAliasIt)->(!Eof()) .And. &cQuebra
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Efetua o filtro manual do TReport   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		If MV_PAR10 == 1//Documento de Saํda
			cPessoa := (cAliasIt)->(&(cPrefixIt+"_PESSOA"))
			cRegiao := Posicione("SA1",1,cPessoa,"A1_REGIAO")
			
			If MV_PAR08 == 1
				SA1->( MsSeek(xFilial("SA1") +(cAliasIt)->(&(cPrefixIt+"_PESSOA"))) )
				lFilCabec  := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)
				
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilItem := IIF(!Empty(oReport:Section(1):Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):Section(1):GetAdvplExp('SB1')+')'),.T.)
			Else
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
	
				SA1->( MsSeek(xFilial("SA1") +(cAliasIt)->(&(cPrefixIt+"_PESSOA"))) )
				lFilItem  := IIF(!Empty(oReport:Section(1):Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):Section(1):GetAdvplExp('SA1')+')'),.T.)
			
			EndIf
			If !lFilCabec .Or. !lFilItem
				(cAlias)->(DbSkip())
		   		Loop
		   	EndIf
		Else//Pedido de Venda
			cPessoa := POSICIONE(cAlias,1,(cAliasIt)->(&(cPrefixIt+"_NUM")),"C5_PESSOA")
			cRegiao := Posicione("SA1",1,cPessoa,"A1_REGIAO")
			
			If MV_PAR08 == 1
				SA1->( MsSeek(xFilial("SA1") +cPessoa))
			 	lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)
			 	
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD") )))
				lFilItem := IIF(!Empty(oReport:Section(1):Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):Section(1):GetAdvplExp('SB1')+')'),.T.)
			Else
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD") )))
				lFilCabec:= IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
			
				SA1->( MsSeek(xFilial("SA1") +cPessoa))
			 	lFilItem := IIF(!Empty(oReport:Section(1):Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):Section(1):GetAdvplExp('SA1')+')'),.T.)
			EndIf
			
			If !lFilCabec .Or. !lFilItem
				(cAliasIt)->(DbSkip())
		   		Loop
		   	EndIf		
		EndIf
		
		If !(cRegiao >= mv_par13 .And. cRegiao <= mv_par14)
			(cAliasIt)->(DbSkip())
			Loop
		EndIf
		
		If (cAliasIt)->(&(cPrefixIt+"_CODPROD")) < MV_PAR06 .Or. (cAliasIt)->(&(cPrefixIt+"_CODPROD"))  > MV_PAR07
			(cAliasIt)->(DbSkip())
			Loop
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Somente itens que geram financeiro  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		SF4->( MsSeek(xFilial("SF4")+(cAliasIt)->(&(cPrefixIt+"_TES")) ))
		If 	SF4->F4_DUPLIC <> "1"
			(cAliasIt)->(DbSkip())
			Loop
		EndIf

		cEmissao := Dtoc((cAlias)->(&(cPrefixo+"_EMISSAO")))
		
		//Por Perํodo
		cPeriodo := SubStr(cEmissao,4,2)
		If cPeriodo >= MV_PAR02 .AND. cPeriodo <= MV_PAR03

			If MV_PAR09 == 1 .Or. MV_PAR09 == 3 //Valor
				If mv_par11 == 1 //valores bruto?
					nTotal := (cAliasIt)->(&(cPrefixIt+"_VALBRUT"))
				Else
					nTotal := (cAliasIt)->(&(cPrefixIt+"_TOTAL"))
				EndIf
			EndIf
			If MV_PAR09 == 2 .Or. MV_PAR09 == 3 //Quantidade
				nQuant := (cAliasIt)->(&(cPrefixIt+"_QUANT"))
			EndIf

			If MV_PAR16 == 1 
				If cPrefixIt == "D2"
					aAbateDev := SmAbateDev(	(cAliasIt)->(&(cPrefixIt+"_DOC")), ;
							(cAliasIt)->(&(cPrefixIt+"_SERIE")),;	
							(cAliasIt)->(&(cPrefixIt+"_PESSOA")),;
							(cAliasIt)->(&(cPrefixIt+"_CODPROD")),;
							(cAliasIt)->(&(cPrefixIt+"_ITEM")),;
							mv_par11 == 1)
				EndIf
				If !Empty(aAbateDev)//Subtrai o valor e a quantidade devolvida
						nTotal  -= aAbateDev[1][1]
						nQuant  -= aAbateDev[1][2]				
				EndIf
				
			EndIf
			
			If MV_PAR08 == 1
				cParam1 := cPessoa	
				cParam2 := (cAliasIt)->(&(cPrefixIt+'_CODPROD')) 
			ElseIf MV_PAR08 == 2
				cParam1 := (cAliasIt)->(&(cPrefixIt+'_CODPROD'))
				cParam2 := cPessoa
			ElseIf MV_PAR08 == 3
				cParam1 := Posicione("SA1",1,cPessoa,"A1_REGIAO")
				cParam2 := (cAliasIt)->(&(cPrefixIt+'_CODPROD')) + cPessoa
			EndIf
			
			If (cTemp)->(DbSeek((cAliasIt)->(&(cPrefixIt+'_FILIAL'))+cParam1+cParam2))
				RecLock(cTemp,.F.)
				If MV_PAR09 <> 3
					Do Case
						Case cPeriodo == "01"
							(cTemp)->JAN += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "02"
							(cTemp)->FEV += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "03"
							(cTemp)->MAR += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "04"
							(cTemp)->ABR += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "05"	
							(cTemp)->MAI += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "06"
							(cTemp)->JUN += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "07"
							(cTemp)->JUL += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "08"
							(cTemp)->AGO += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "09"
							(cTemp)->SET += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "10"
							(cTemp)->OUT += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "11"
							(cTemp)->NOV += Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "12"
							(cTemp)->DEZ += Iif(MV_PAR09 == 1,nTotal,nQuant)
					EndCase
				Else
					(cTemp)->QUANT += nQuant
					(cTemp)->VALOR += nTotal
				EndIf
				DbSelectArea(cTemp)
				MsUnlock()				
			Else
				RecLock(cTemp,.T.)
				(cTemp)->FILIAL     := (cAliasIt)->(&(cPrefixIt+"_FILIAL"))
				(cTemp)->PESSOA     := cPessoa	
				(cTemp)->CODPROD    := (cAliasIt)->(&(cPrefixIt+"_CODPROD"))
				(cTemp)->REGIAO     := cRegiao
				If MV_PAR09 <> 3//Valor e Quantidade
					Do Case
						Case cPeriodo == "01"
							(cTemp)->JAN := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "02"
							(cTemp)->FEV := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "03"
							(cTemp)->MAR := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "04"
							(cTemp)->ABR := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "05"	
							(cTemp)->MAI := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "06"
							(cTemp)->JUN := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "07"
							(cTemp)->JUL := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "08"
							(cTemp)->AGO := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "09"
							(cTemp)->SET := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "10"
							(cTemp)->OUT := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "11"
							(cTemp)->NOV := Iif(MV_PAR09 == 1,nTotal,nQuant)
						Case cPeriodo == "12"
							(cTemp)->DEZ := Iif(MV_PAR09 == 1,nTotal,nQuant)
					EndCase
				Else						
					(cTemp)->QUANT := nQuant
					(cTemp)->VALOR := nTotal
				EndIf
				DbSelectArea(cTemp)
				MsUnlock()
			EndIf
		EndIf

		DbSelectArea(cAliasIt)
		(cAliasIt)->( DbSkip() )
	EndDo
	(cAlias)->(DbSkip())
EndDo

(cAlias)->( DbClearFilter() )//Limpa o filtro

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM4C160Abc   บAutor  ณDavid Moraes      บ Data ณ 25/07/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณExecuta o processamento do Curva ABC                        ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M4C160Abc(cTemp)
Local nTotFat   := 0 
Local nTotQtd   := 0
Local nTotFatG  := 0 
Local nTotQtdG  := 0
Local nTotFatP  := 0 
Local nTotQtdP  := 0
Local cQuebra   := ""
Local cQuebra1  := ""
Local aRet      := {}
Local aCli      := {}
Local nX, nY    := 0
 
DbSelectArea(cTemp)
DbGoTop()

While (cTemp)->(!Eof())
	If MV_PAR08 == 1
		cQuebra := cTemp+'->PESSOA'		
	ElseIf MV_PAR08 == 2
		cQuebra := cTemp+'->CODPROD'
	ElseIf MV_PAR08 == 3
		cQuebra := cTemp + '->CODPROD' + "+" + cTemp+'->REGIAO'
	EndIf

	cQuebra1 := &cQuebra
	While  (cTemp)->( !Eof()) .And.  &cQuebra == cQuebra1
		nTotFat += (cTemp)->VALOR
		nTotQtd += (cTemp)->QUANT
		If MV_PAR08 == 3
			nTotFatG += (cTemp)->VALOR
			nTotQtdG += (cTemp)->QUANT
		EndIf

		Aadd( aRet,{IIF(MV_PAR08==1,(cTemp)->CODPROD,(cTemp)->PESSOA),(cTemp)->QUANT, (cTemp)->VALOR,0,0} )

		(cTemp)->(DbSkip())
	EndDo
	
	If MV_PAR08 != 3
		Aadd(aCli,{cQuebra1,nTotFat,nTotQtd,aRet})
	Else
		(cTemp)->(DbSkip(-1))//posiciona no registro certo para salvar o c๓digo do produto no array
		Aadd(aCli,{(cTemp)->CODPROD,nTotFat,nTotQtd,aRet,0,(cTemp)->REGIAO})
		(cTemp)->(DbSkip())//volta para continuar o processamento
	EndIf
	
	nTotQtd := 0
	nTotFat := 0
	
	aRet:= {}//Limpa o Array

	If MV_PAR08 == 1
		cQuebra := (cTemp)->PESSOA		
	Else
		cQuebra := (cTemp)->CODPROD
	EndIf

EndDo

If Len(aCli) > 0
	cQuebra := aCli[1][1]
EndIf

For nX := 1 To Len(aCli)

	For nY := 1 To Len(aCli[nX][4])

		//Curva ABC
		If MV_PAR12 == 1
			aCli[nX][4][nY][4] := ( aCli[nX][4][nY][3] / aCli[nX][2] ) * 100 // por valor
			nTotFatP += aCli[nX][4][nY][3]
		Else
			aCli[nX][4][nY][4] := ( aCli[nX][4][nY][2] / aCli[nX][3] ) * 100 // por Quantidade
			nTotQtdP += aCli[nX][4][nY][2]
		EndIf
		
		If MV_PAR08 == 3

			If Iif(Len(aCli) != nX, cQuebra != aCli[nX+1][1],.T.) // verifica se o proximo registro possui a mesma regiใo cadastrada, caso mude calcula o total da regiใo
			
				If MV_PAR12 == 1
					aCli[nX][5] += (nTotFatP * 100 ) / nTotFatG // por valor
				Else
					aCli[nX][5] += (nTotQtdP * 100 ) / nTotQtdG // por Quantidade
				EndIf
				cQuebra  := Iif(Len(aCli) != nX,aCli[nX+1][1],"")
				nTotFatP := 0
				nTotQtdP := 0
			EndIf
		EndIf
	Next nY

	ASort( aCli[nX][4],,,{|x,y|x[4]>y[4]})//Ordena pelo Percentual

Next nX

Return aCli

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM4C160Per   บAutor  ณDavid Moraes      บ Data ณ 14/08/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณVerifica o perํodo                                          ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M4C160Per()
Local lRet := .T.

If VAL(MV_PAR02) == 0 .Or. VAL(MV_PAR02) > 12
	MsgAlert(STR0044,STR0043)//"Informe um Perํodo vแlido entre 01 a 12!"
	lRet := .F.
EndIf
If VAL(MV_PAR03) == 0 .Or. VAL(MV_PAR03) > 12
	MsgAlert(STR0044,STR0043)//"Informe um Perํodo vแlido entre 01 a 12!"
	lRet := .F.
EndIf
If (Len(Alltrim(MV_PAR02)) <> 2 .Or. Len(Alltrim(MV_PAR03)) <> 2) .And. lRet
	MsgAlert(STR0048,STR0043)//"Informe um perํodo vแlido no formato 99"
EndIf

If lRet
	If MV_PAR09 == 3
		If  MV_PAR02 <> MV_PAR03		
			MV_PAR03 := MV_PAR02
			MsgAlert(STR0040,STR0043)//"O parโmetro MV_PAR09(Considera Por? = Ambos) considera somente o parโmetro MV_PAR02(De Perํodo?)!"
		EndIf
	EndIf
EndIf	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM4C160Ano   บAutor  ณDavid Moraes     บ Data ณ 01/08/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณVerifica se o ano possui 4 digitos                          ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M4C160Ano()
Local lRet := .T.
Local cAno := Alltrim(Str(YEAR(DATE())))

If Len(Alltrim(STR(MV_PAR01))) <> 4
	MsgAlert(STR0046+cAno,STR0047)//"O parโmetro MV_PAR01(Ano Base) aceita somente no formato 9999 Exemplo: "
	lRet := .F.
EndIf

Return lRet