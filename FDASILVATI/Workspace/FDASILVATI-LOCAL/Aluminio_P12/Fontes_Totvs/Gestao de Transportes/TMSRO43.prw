#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH" 
#INCLUDE "TMSRO43.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO43ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function TMSRO43()
Local oReport
Local aArea := GetArea()

AjustaSX1()

oReport := ReportDef()
oReport:PrintDialog()

RestArea(aArea)
     
Return    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO43ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ReportDef()

Local oReport
Local oSaldo 
Local oMot
Local cAliasQry   := GetNextAlias()  
Local aSx3Box 	  := RetSx3Box( Posicione('SX3', 2, 'DEX_TIPO', 'X3CBox()' ),,, 1 )

oReport := TReport():New("TMSRO43",STR0001,"TMSRO43", {|oReport| ReportPrint(oReport,cAliasQry)},STR0002)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()
Pergunte("TMSRO43",.F.)

oMot := TRSection():New(oReport,STR0003,{"DEX"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oMot:SetTotalInLine(.F.)  
TRCell():New(oMot,"DEX_CODMOT"	,"DEX",RetTitle("DEX_CODMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEX_CODMOT })
TRCell():New(oMot,"DEX_NOMMOT"	,"DEX",RetTitle("DEX_NOMMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("DA4",1,xFilial("DA4")+(cAliasQry)->DEX_CODMOT,"DA4_NOME") })
TRCell():New(oMot,"DEX_MATMOT"	,"DEX",RetTitle("DEX_MATMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("DA4",1,XFILIAL("DA4")+(cAliasQry)->DEX_CODMOT,"DA4_MAT") })
  
oSaldo := TRSection():New(oMot,STR0004,{"DEX"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSaldo:SetTotalInLine(.F.)  
TRCell():New(oSaldo,"DEX_DATA"	,"DEX",RetTitle("DEX_DATA") ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEX_DATA })
TRCell():New(oSaldo,"DEX_TIPO"	,"DEX",RetTitle("DEX_TIPO") ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif(!Empty((cAliasQry)->DEX_TIPO),aSx3Box[Val((cAliasQry)->DEX_TIPO)][3],"") })
TRCell():New(oSaldo,"DEX_SALDO"	,"DEX",RetTitle("DEX_SALDO"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEX_SALDO })


Return(oReport)  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO43ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function ReportPrint(oReport,cAliasQry) 

MakeSqlExpr(oReport:uParam)
oReport:Section(1):BeginQuery()

BeginSQL Alias cAliasQry  

	SELECT DEX.DEX_FILIAL, DEX.DEX_CODMOT, DEX.DEX_DATA, DEX.DEX_TIPO, DEX.DEX_SALDO
	
	FROM %table:DEX% DEX
	
	WHERE DEX.DEX_FILIAL = %xFilial:DEX%
			AND DEX_CODMOT 	BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DEX_DATA      BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
			AND DEX.%NotDel%
	
	ORDER BY DEX.DEX_FILIAL, DEX.DEX_CODMOT, DEX.DEX_DATA, DEX.DEX_TIPO, DEX.DEX_SALDO

EndSQL   

oReport:Section(1):EndQuery()     
oReport:Section(1):Section(1):SetParentQuery()  
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DEX_CODMOT == cParam },{ || (cAliasQry)->DEX_CODMOT})

oReport:Section(1):Print()
oReport:SetMeter(DEX->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO43ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX1()   
Local aArea := GetArea()              
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpEsp := {}

//Motorista De
aHelpPor := {"Informe o Motorista inicial."}
aHelpEng := {"Introduzca el Conductor inicial."}
aHelpEsp := {"Enter the initial driver."}
PutSx1("TMSRO43", "01", "Motorista De", "De Conductor?", "From driver?","MV_CH1", "C",TAMSX3('DEX_CODMOT')[1], 0, 0, "G", "", "DTO", "054", "",	"MV_PAR01", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
			
			
//Motorista At้
aHelpPor := {"Informe o Motorista final."}
aHelpEng := {"Introduzca el Conductor final."}
aHelpEsp := {"Enter the final driver."}
PutSx1("TMSRO43", "02", "Motorista ate", "a Conductor?", "To driver?","MV_CH2", "C",TAMSX3('DEX_CODMOT')[1], 0, 0, "G", "", "DTO", "054", "","MV_PAR02", "", "", "", "", "", "", "", "","", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )
			
//Data De 
aHelpPor := {"Informe a Data inicial."}
aHelpEng := {"Introduzca el fecha inicial."}
aHelpEsp := {"Enter the initial date."}
PutSx1("TMSRO43", "03", "Data De", "De fecha?", "From date?","MV_CH3","D",TAMSX3('DEX_DATA')[1], 0, 0, "G", "", "", "", "", "MV_PAR03", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp ) 

//Data At้   
aHelpPor := {"Informe a Data final."}
aHelpEng := {"Introduzca el fecha final."}
aHelpEsp := {"Enter the final date."}
PutSx1("TMSRO43", "04", "Data ate?", "a fecha?", "To date?","MV_CH4","D",TAMSX3('DEX_DATA')[1], 0, 0, "G", "", "", "", "","MV_PAR04", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
	
RestArea(aArea)
Return NIL                                                               