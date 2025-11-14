#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH" 
#INCLUDE "TMSRO42.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO42ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function TMSRO42()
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
ฑฑบPrograma  ณTMSRO42ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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
Local aJorn 
Local oMot
Local cAliasQry   := GetNextAlias()
Local aSx3Box := RetSx3Box( Posicione('SX3', 2, "DEW_TIPAPT", 'X3CBox()' ),,, 1 )

oReport := TReport():New("TMSRO42",STR0001,"TMSRO42", {|oReport| ReportPrint(oReport,cAliasQry)},STR0002)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()
Pergunte("TMSRO42",.F.)

oMot := TRSection():New(oReport,STR0003,{"DEW"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oMot:SetTotalInLine(.F.)  
TRCell():New(oMot,"DEW_CODMOT"	,"DEW",RetTitle("DEW_CODMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_CODMOT })
TRCell():New(oMot,"DEW_NOMMOT"	,"DEW",RetTitle("DEW_NOMMOT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("DA4",1,xFilial("DA4")+(cAliasQry)->DEW_CODMOT,"DA4_NOME") })
 
aJorn := TRSection():New(oMot,STR0004,{"DEW"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
aJorn:SetTotalInLine(.F.)  
TRCell():New(aJorn,"DEW_DATAPT"	,"DEW",RetTitle("DEW_DATAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_DATAPT })
TRCell():New(aJorn,"DEW_HORAPT"	,"DEW",RetTitle("DEW_HORAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_HORAPT })
TRCell():New(aJorn,"DEW_APTJOR"	,"DEW",RetTitle("DEW_APTJOR"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_APTJOR }) 
TRCell():New(aJorn,"DEW_DESAPT"	,"DEW",RetTitle("DEW_DESAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| M->DEW_APTJOR := (cAliasQry)->DEW_APTJOR, TMSVALFIELD("M->DEW_APTJOR",.F.,"DEW_DESAPT") })
TRCell():New(aJorn,"DEW_TIPAPT"	,"DEW",RetTitle("DEW_TIPAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif(!Empty((cAliasQry)->DEW_TIPAPT),aSx3Box[VAL((cAliasQry)->DEW_TIPAPT)][3],"") })
TRCell():New(aJorn,"DEW_FILORI"	,"DEW",RetTitle("DEW_FILORI"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_FILORI })
TRCell():New(aJorn,"DEW_VIAGEM"	,"DEW",RetTitle("DEW_VIAGEM"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DEW_VIAGEM })  
TRCell():New(aJorn,"DEW_OBSAPT"  ,"DEW",RetTitle("DEW_OBSAPT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (DEW->(DbGoTo((cAliasQry)->DEWRECNO)),DEW->DEW_OBSAPT) }) 

Return(oReport)  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO42ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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

	SELECT DEW.DEW_FILIAL, DEW.DEW_CODMOT, DEW.DEW_FILORI, DEW.DEW_VIAGEM, DEW.DEW_APTJOR, DEW.DEW_DATAPT, DEW.DEW_HORAPT, DEW.DEW_TIPAPT, DEW.R_E_C_N_O_ DEWRECNO
	
	FROM %table:DEW% DEW
	
	WHERE DEW.DEW_FILIAL = %xFilial:DEW%
			AND DEW_CODMOT 	BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DEW_FILORI    BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
			AND DEW_VIAGEM    BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND DEW_DATAPT    BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%  
			
			AND DEW.%NotDel%
	
	ORDER BY DEW.DEW_FILIAL, DEW.DEW_CODMOT, DEW.DEW_DATAPT, DEW.DEW_HORAPT, DEW.DEW_APTJOR, DEW.DEW_TIPAPT,DEW.DEW_FILORI, DEW.DEW_VIAGEM, DEWRECNO

EndSQL   

oReport:Section(1):EndQuery()     
oReport:Section(1):Section(1):SetParentQuery()  
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DEW_CODMOT == cParam },{ || (cAliasQry)->DEW_CODMOT})

oReport:Section(1):Print()
oReport:SetMeter(DEW->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMSRO42ณ Autor ณGuilherme R. Gaiofattoณ Data ณ06/02/13     บฑฑ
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
PutSx1("TMSRO42", "01", "Motorista De", "De Conductor?", "From driver?","MV_CH1", "C",TAMSX3('DAY_CODMOT')[1], 0, 0, "G", "", "DA4", "", "",	"MV_PAR01", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
			
//Motorista At้
aHelpPor := {"Informe o Motorista final."}
aHelpEng := {"Introduzca el Conductor final."}
aHelpEsp := {"Enter the final driver."}
PutSx1("TMSRO42", "02", "Motorista ate", "a Conductor?", "To driver?","MV_CH2", "C",TAMSX3('DAY_CODMOT')[1], 0, 0, "G", "", "DA4", "", "","MV_PAR02", "", "", "", "", "", "", "", "","", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )
 
	
//-- Filial de origem de
aHelpPor := {"Informe a Filial de Origem final."}
aHelpEng := {"Informe el Sucursal de Origen final."}
aHelpEsp := {"Enter the final branch of origin"}
PutSx1("TMSRO42", "03", "Filial Origem De", "De Suc.Origen?", "From Orig.Branch?","MV_CH3", "C",TAMSX3('DAY_FILIAL')[1], 0, 0, "G", "", "DL5", "033", "", "MV_PAR03", "", "", "", "", "", "", "", "",	"", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )

 
//Viagem De  
aHelpPor := {"Informe a Viagem inicial."}
aHelpEng := {"Introduzca el Viaje inicial."}
aHelpEsp := {"Enter the initial travel."}
PutSx1("TMSRO42", "04", "Viagem De", "De Viaje?", "From travel?","MV_CH4", "C",TAMSX3('DAY_VIAGEM')[1], 0, 0, "G", "", "DTQ", "", "", "MV_PAR04", "", "", "", "", "", "", "", "",	"", "", "", "N", "", "", "", "",	aHelpPor, aHelpEng, aHelpEsp )


//Filial de origem at้    
aHelpPor := {"Informe a Filial de Origem final."}
aHelpEng := {"Informe el Sucursal de Origen final."}
aHelpEsp := {"Enter the final branch of origin"}
PutSx1("TMSRO42", "05", "Filial Origem Ate", "a Suc.Origen?", "To Orig.Branch?","MV_CH5","C",TAMSX3('DAY_FILIAL')[1], 0, 0, "G", "", "DL5", "033", "", "MV_PAR05", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
 			

//Viagem At้   
aHelpPor := {"Informe a Viagem final."}
aHelpEng := {"Introduzca el Viaje final."}
aHelpEsp := {"Enter the final travel."}
PutSx1("TMSRO42", "06", "Viagem Ate", "a Viaje?", "To travel?","MV_CH6","C",TAMSX3('DAY_VIAGEM')[1], 0, 0, "G", "", "DTQ", "", "", "MV_PAR06", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )

//Data De 
aHelpPor := {"Informe a Data inicial."}
aHelpEng := {"Introduzca el fecha inicial."}
aHelpEsp := {"Enter the initial date."}
PutSx1("TMSRO42", "07", "Data De", "De fecha?", "From date?","MV_CH7","D",TAMSX3('DAY_DATAPT')[1], 0, 0, "G", "", "", "", "", "MV_PAR07", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp ) 

//Data At้   
aHelpPor := {"Informe a Data final."}
aHelpEng := {"Introduzca el fecha final."}
aHelpEsp := {"Enter the final date."}
PutSx1("TMSRO42", "08", "Data ate?", "a fecha?", "To date?","MV_CH8","D",TAMSX3('DAY_DATAPT')[1], 0, 0, "G", "", "", "", "","MV_PAR08", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp )
		
RestArea(aArea)
Return NIL                                                               