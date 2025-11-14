#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"    
#INCLUDE "TMSRO41.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO41ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Apontamentos de Justificativas                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function TMSRO41()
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
ฑฑบPrograma  ณTMSRO41ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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
Local oApont 
Local oViag
Local oMot
Local cAliasQry   := GetNextAlias()

oReport := TReport():New("TMSRO41",STR0001,"TMSRO41", {|oReport| ReportPrint(oReport,cAliasQry)},STR0002)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()
Pergunte("TMSRO41",.F.)

oMot := TRSection():New(oReport,STR0003,{"DAX","DAY"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oMot:SetTotalInLine(.F.)  
TRCell():New(oMot,"DAY_CODMOT"	,"DAY",RetTitle("DAY_CODMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_CODMOT })
TRCell():New(oMot,"DAY_NOMMOT"	,"DAY",RetTitle("DAY_NOMMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("DA4",1,xFilial("DA4")+(cAliasQry)->DAY_CODMOT,"DA4_NOME") })
 
oApont := TRSection():New(oMot,STR0001,{"DAX","DAY"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oApont:SetTotalInLine(.F.)  
TRCell():New(oApont,"DAY_APTJOR"	,"DAY",RetTitle("DAY_APTJOR"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_APTJOR }) 
TRCell():New(oApont,"DAY_DESAPT"	,"DAY",RetTitle("DAY_DESAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| M->DAY_APTJOR := (cAliasQry)->DAY_APTJOR, TMSVALFIELD("M->DAY_APTJOR",.F.,"DAY_DESAPT") })
TRCell():New(oApont,"DAY_DATAPT"	,"DAY",RetTitle("DAY_DATAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_DATAPT })
TRCell():New(oApont,"DAY_HORAPT"	,"DAY",RetTitle("DAY_HORAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_HORAPT })  
TRCell():New(oApont,"DAY_CODJUS"	,"DAY",RetTitle("DAY_CODJUS"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_CODJUS }) 
TRCell():New(oApont,"DAY_DESJUS"	,"DAY",RetTitle("DAY_DESJUS"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("DAX",1,xFilial("DAX")+(cAliasQry)->DAY_CODJUS,"DAX_DESJUS") })
TRCell():New(oApont,"DAY_FILORI"	,"DAY",RetTitle("DAY_FILORI"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_FILORI })
TRCell():New(oApont,"DAY_VIAGEM"	,"DAY",RetTitle("DAY_VIAGEM"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DAY_VIAGEM })
TRCell():New(oApont,"DAY_MOTAPT" ,"DAY",RetTitle("DAY_MOTAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (DAY->(DbGoTo((cAliasQry)->DAYRECNO)),DAY->DAY_MOTAPT) }) 
TRCell():New(oApont,"DAY_OBS"   	,"DAY",RetTitle("DAY_OBS")   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (DAY->(DbGoTo((cAliasQry)->DAYRECNO)),DAY->DAY_OBS)}) 

Return(oReport)  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO41ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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

	SELECT DAY.DAY_FILIAL, DAY.DAY_CODMOT, DAY.DAY_FILORI, DAY.DAY_VIAGEM, DAY.DAY_APTJOR, DAY.DAY_CODJUS, DAY.DAY_DATAPT, DAY.DAY_HORAPT,  DAY.R_E_C_N_O_ DAYRECNO
	
	FROM %table:DAY% DAY
	
	JOIN %table:DAX% DAX ON
 		DAX_FILIAL = %xFilial:DAY%
 		AND DAX_CODJUS = DAY_CODJUS
 		AND DAX_TIPJUS = %Exp:mv_par09%
 		AND DAX.%NotDel%  
	
	WHERE DAY.DAY_FILIAL = %xFilial:DAY%
			AND DAY_CODMOT    BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
			AND DAY_FILORI	   BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%	
			AND DAY_VIAGEM    BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND DAY_DATAPT    BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% 
			AND DAY.%NotDel%
	
	ORDER BY DAY_FILIAL, DAY_CODMOT, DAY_APTJOR, DAY_DATAPT, DAY_HORAPT,DAY_FILORI, DAY_VIAGEM, DAYRECNO

EndSQL   

oReport:Section(1):EndQuery()     
oReport:Section(1):Section(1):SetParentQuery()  
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DAY_CODMOT == cParam },{ || (cAliasQry)->DAY_CODMOT})
 
oReport:Section(1):Print()
oReport:SetMeter(DAY->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO41ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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
PutSx1("TMSRO41", "01", "Motorista De", "De Conductor?", "From driver?","MV_CH1", "C",TAMSX3('DAY_CODMOT')[1], 0, 0, "G", "", "DA4", "", "",	"MV_PAR01", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
			
//Motorista At้
aHelpPor := {"Informe o Motorista final."}
aHelpEng := {"Introduzca el Conductor final."}
aHelpEsp := {"Enter the final driver."}
PutSx1("TMSRO41", "02", "Motorista ate", "a Conductor?", "To driver?","MV_CH2", "C",TAMSX3('DAY_CODMOT')[1], 0, 0, "G", "", "DA4", "", "","MV_PAR02", "", "", "", "", "", "", "", "","", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )

//Filial de Origem De  
aHelpPor := {"Informe a Filial de Origem inicial."}
aHelpEng := {"Informe el Sucursal de Origen inicial."}
aHelpEsp := {"Enter the initial branch of origin"}
PutSx1("TMSRO41", "03", "Filial Origem De", "De Suc.Origen?", "From Orig.Branch?","MV_CH3", "C",TAMSX3('DAY_FILIAL')[1], 0, 0, "G", "", "DL5", "033", "", "MV_PAR03", "", "", "", "", "", "", "", "",	"", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )
 

//Viagem De  
aHelpPor := {"Informe a Viagem inicial."}
aHelpEng := {"Introduzca el Viaje inicial."}
aHelpEsp := {"Enter the initial travel."}
PutSx1("TMSRO41", "04", "Viagem De", "De Viaje?", "From travel?","MV_CH4", "C",TAMSX3('DAY_VIAGEM')[1], 0, 0, "G", "", "DTQ", "", "", "MV_PAR04", "", "", "", "", "", "", "", "",	"", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )


//Filial de Origem At้   
aHelpPor := {"Informe a Filial de Origem final."}
aHelpEng := {"Informe el Sucursal de Origen final."}
aHelpEsp := {"Enter the final branch of origin"}
PutSx1("TMSRO41", "05", "Filial Origem Ate", "a Suc.Origen?", "To Orig.Branch?","MV_CH5","C",TAMSX3('DAY_FILIAL')[1], 0, 0, "G", "", "DL5", "033", "", "MV_PAR05", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
			
//Viagem At้   
aHelpPor := {"Informe a Viagem final."}
aHelpEng := {"Introduzca el Viaje final."}
aHelpEsp := {"Enter the final travel."}
PutSx1("TMSRO41", "06", "Viagem Ate", "a Viaje?", "To travel?","MV_CH6","C",TAMSX3('DAY_VIAGEM')[1], 0, 0, "G", "", "DTQ", "", "", "MV_PAR06", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )

//Data De 
aHelpPor := {"Informe a Data inicial."}
aHelpEng := {"Introduzca el fecha inicial."}
aHelpEsp := {"Enter the initial date."}
PutSx1("TMSRO41", "07", "Data De", "De fecha?", "From date?","MV_CH7","D",TAMSX3('DAY_DATAPT')[1], 0, 0, "G", "", "", "", "", "MV_PAR07", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp ) 

//Data At้   
aHelpPor := {"Informe a Data final."}
aHelpEng := {"Introduzca el fecha final."}
aHelpEsp := {"Enter the final date."}
PutSx1("TMSRO41", "08", "Data ate?", "a fecha?", "To date?","MV_CH8","D",TAMSX3('DAY_DATAPT')[1], 0, 0, "G", "", "", "", "","MV_PAR08", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )

//Tipo Justif
aHelpPor := {"Informe o Tipo de Justificativa"}
aHelpEng := {"Introduzca el Tipo de Justif."}
aHelpEsp := {"Enter the initial driver."}
PutSx1("TMSRO41","09","Justificativa?","Justificativa?","Justificativa?","MV_CH9","C",TAMSX3('DAX_TIPJUS')[1],0,0,"C","","","","","MV_PAR09","Justif. Atraso","Justif. Atraso","Justif. Atraso","","Lib. Motorista ","Lib. Motorista ","Lib. Motorista ", "","", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
		
RestArea(aArea)
Return NIL                                                               