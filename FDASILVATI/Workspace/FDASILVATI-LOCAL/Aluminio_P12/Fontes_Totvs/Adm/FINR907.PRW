#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "FINR907.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTipo de Relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE ANALITICO	       		1
#DEFINE SINTETICO	          	2


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR907   บAutor  ณAlvaro Camillo Neto บ Data ณ  04/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de conferencia de Processo de Ajuste  Contas a     บฑฑ
ฑฑบ          ณ Pagar                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIN                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FINR907()
Local oReport	:= nil

Private cTitulo	:= STR0001//"Tํtulos em processo de AVP"
Private cPerg	:= "FIN907"

#IFNDEF TOP
	Help(" ",1,"FINNAOTOP",,STR0002,1,0)//"Processo disponํvel apenas para ambiente TOPCONNECT / TOTVSDBACCESS"
	Return( .F. ) 
#ENDIF

CriaSx1(cPerg)
If Pergunte(cPerg,.T.)
	oReport := ReportDef() 
	oReport:PrintDialog()
Endif
Return

	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณAlvaro Camillo Neto บ Data ณ  04/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDefini็ใo do Relatorio                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FINR907                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()  

Local oReport	:= nil
Local oFIQ   	:= nil
Local oFIS		:= nil
Local cDesc		:= STR0003 //"Esse relat๓rio tem o objetivo de listar os tํtulos a pagar em processo de ajuste de valor presente, demonstrando o valor presente do titulo e suas movimenta็๕es"
Local nX		:= 0


DEFINE REPORT oReport NAME "FINR907" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| RepFR907(oReport,cPerg)} DESCRIPTION cDesc
	oReport:DisableOrientation()
	oReport:SetLandScape()
	oReport:ParamReadOnly()	
	Pergunte(cPerg,.F.)
	DEFINE SECTION oFIQ OF oReport TITLE STR0004 TABLES "FIQ","SE2","SA2" //"Tํtulo em AVP"
		DEFINE CELL NAME "E2_PREFIXO" 	  	OF oFIQ ALIAS "SE2" 
		DEFINE CELL NAME "E2_NUM" 	  	  	OF oFIQ ALIAS "SE2" 
		DEFINE CELL NAME "E2_PARCELA" 		OF oFIQ ALIAS "SE2"
		DEFINE CELL NAME "E2_TIPO" 			OF oFIQ ALIAS "SE2" 
		DEFINE CELL NAME "E2_FORNECE" 		OF oFIQ ALIAS "SE2" 
		DEFINE CELL NAME "E2_LOJA" 			OF oFIQ ALIAS "SE2"
		DEFINE CELL NAME "A2_NOME" 			OF oFIQ ALIAS "SA2" 
		DEFINE CELL NAME "E2_EMISSAO" 		OF oFIQ ALIAS "SE2" 
		DEFINE CELL NAME "E2_VALOR" 		OF oFIQ ALIAS "SE2"
		DEFINE CELL NAME 'FIQ_DTAVP'	 	OF oFIQ ALIAS "FIQ"  
		DEFINE CELL NAME 'FIQ_SEQ'			OF oFIQ ALIAS "FIQ"  
		DEFINE CELL NAME 'FIQ_VLRAVP' 		OF oFIQ ALIAS "FIQ" 
		DEFINE CELL NAME 'FIQ_TAXAVP'		OF oFIQ ALIAS "FIQ" 
		DEFINE CELL NAME 'FIQ_PERIOD' 		OF oFIQ ALIAS "FIQ" SIZE 15  
		DEFINE CELL NAME 'FIQ_STATUS' 		OF oFIQ ALIAS "FIQ" SIZE 15
		   
		oFIQ:SetAutoSize()
		oFIQ:SetHeaderPage(.T.)
		oFIQ:SetLinesBefore(1)
		
		If MV_PAR01 == ANALITICO
			For nX := 1 To Len(oFIQ:aCell)
				oFIQ:Cell(nX):SetBorder("BOTTOM")
			Next
			DEFINE SECTION oFIS OF oFIQ TITLE STR0005 TABLES "FIS" //"Movimentos de AVP"			
				DEFINE CELL NAME "FIS_DTAVP"	OF oFIS ALIAS "FIS" 
				DEFINE CELL NAME "FIS_PROC"		OF oFIS ALIAS "FIS" 
				DEFINE CELL NAME "FIS_TIPAVP"	OF oFIS ALIAS "FIS" SIZE 15
				DEFINE CELL NAME "FIS_VLRAVP"	OF oFIS ALIAS "FIS"				
				oFIS:SetAutoSize()
				oFIS:SetHeaderPage(.T.)
				oFIS:SetLinesBefore(0)
		EndIf 
Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRepFR907  บAutor  ณ Alvaro Camillo Netoบ Data ณ  13/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a query dos dados                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FINR904                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RepFR907(oReport,cPerg)

Local oFIQ		:= oReport:Section(1)
Local oFIS		:= Nil
Local cStatus	:= "E"
Local cAliasQry	:= ""

Pergunte(cPerg,.F.)
 
cAliasQry := GetNextAlias()

If MV_PAR01 == ANALITICO
	BEGIN REPORT QUERY oFIQ
		BeginSql Alias cAliasQry
			SELECT 
				FIQ_FILIAL ,  
				FIQ_PREFIX ,  
				FIQ_NUM	  , 
				FIQ_PARCEL , 
				FIQ_TIPO   , 
				FIQ_FORNEC , 
				FIQ_LOJA	  ,
				FIQ_SEQ	  ,
				FIQ_STATUS ,
				FIS_FILIAL ,  
				FIS_PREFIX ,  
				FIS_NUM	  , 
				FIS_PARCEL , 
				FIS_TIPO   , 
				FIS_FORNEC , 
				FIS_LOJA	  ,
				FIS_SEQ	  ,
				FIQ_DTAVP  ,
				FIQ_VLRAVP ,
				FIQ_TAXAVP ,
				FIQ_PERIOD ,
				FIS_DTAVP  ,
				FIS_PROC   ,
				FIS_VLRAVP ,
				FIS_TIPAVP  
					  	 
			FROM  %table:FIQ% FIQ
			INNER JOIN %table:FIS% FIS  ON
				FIQ_FILIAL 		= FIS_FILIAL	AND  
				FIQ_PREFIX 		= FIS_PREFIX	AND  
				FIQ_NUM	 		= FIS_NUM 		AND  
				FIQ_PARCEL 		= FIS_PARCEL 	AND  
				FIQ_TIPO 	 	= FIS_TIPO 		AND 
				FIQ_FORNEC 		= FIS_FORNEC 	AND  
				FIQ_LOJA	 	= FIS_LOJA 		AND 
				FIQ_SEQ	 		= FIS_SEQ		AND
				FIS_FILIAL   	= %xfilial:FIS%	AND 		 		 	 
				FIS_STATUS		= 'E'			AND
				FIS.%NotDel%
			WHERE   
				FIQ_DTAVP 	>= %exp:MV_PAR02%	AND
				FIQ_DTAVP 	<= %exp:MV_PAR03%	AND
				FIQ_PREFIX 	>= %exp:MV_PAR04%	AND
				FIQ_PREFIX 	<= %exp:MV_PAR05%	AND
				FIQ_NUM 	>= %exp:MV_PAR06%	AND
				FIQ_NUM 	<= %exp:MV_PAR07%	AND 	
				FIQ_PARCEL 	>= %exp:MV_PAR08%	AND
				FIQ_PARCEL 	<= %exp:MV_PAR09%	AND 			
				FIQ_TIPO 	>= %exp:MV_PAR10%	AND
				FIQ_TIPO 	<= %exp:MV_PAR11%	AND 			
				FIQ_FORNEC 	>= %exp:MV_PAR12%	AND
				FIQ_LOJA 	>= %exp:MV_PAR13%	AND
				FIQ_FORNEC 	<= %exp:MV_PAR14%	AND 			
				FIQ_LOJA 	<= %exp:MV_PAR15%	AND 
				FIQ_FILIAL   = %xfilial:FIQ% 	AND
				FIQ.%NotDel%  	 		 	
			ORDER BY  FIS_FILIAL,FIS_PREFIX,FIS_NUM,FIS_PARCEL,FIS_TIPO,FIS_FORNEC,FIS_LOJA,FIQ_DTAVP	
		EndSql	
	END REPORT QUERY oFIQ
Else
	BEGIN REPORT QUERY oFIQ
		BeginSql Alias cAliasQry
			SELECT 
				FIQ_FILIAL ,  
				FIQ_PREFIX ,  
				FIQ_NUM	  , 
				FIQ_PARCEL , 
				FIQ_TIPO   , 
				FIQ_FORNEC , 
				FIQ_LOJA	  ,
				FIQ_SEQ	  ,
				FIQ_DTAVP  ,
				FIQ_VLRAVP ,
				FIQ_STATUS ,
				FIQ_TAXAVP ,
				FIQ_PERIOD 					  	 
			FROM  %table:FIQ% FIQ
			WHERE   
				FIQ_DTAVP 	>= %exp:MV_PAR02%	AND
				FIQ_DTAVP 	<= %exp:MV_PAR03%	AND
				FIQ_PREFIX 	>= %exp:MV_PAR04%	AND
				FIQ_PREFIX 	<= %exp:MV_PAR05%	AND
				FIQ_NUM 	>= %exp:MV_PAR06%	AND
				FIQ_NUM 	<= %exp:MV_PAR07%	AND 	
				FIQ_PARCEL 	>= %exp:MV_PAR08%	AND
				FIQ_PARCEL 	<= %exp:MV_PAR09%	AND 			
				FIQ_TIPO 	>= %exp:MV_PAR10%	AND
				FIQ_TIPO 	<= %exp:MV_PAR11%	AND 			
				FIQ_FORNEC 	>= %exp:MV_PAR12%	AND
				FIQ_LOJA 	>= %exp:MV_PAR13%	AND
				FIQ_FORNEC 	<= %exp:MV_PAR14%	AND 			
				FIQ_LOJA 	<= %exp:MV_PAR15%	AND 
				FIQ_FILIAL  = %xfilial:FIQ% 	AND
				FIQ.%NotDel% 		 		 	
			ORDER BY  FIQ_FILIAL,FIQ_PREFIX,FIQ_NUM,FIQ_PARCEL,FIQ_TIPO,FIQ_FORNEC,FIQ_LOJA,FIQ_DTAVP	
		EndSql	
	END REPORT QUERY oFIQ
EndIf

If MV_PAR01 == ANALITICO
	oFIS := oReport:Section(1):Section(1)
	oFIS:SetParentQuery()
	oFIS:SetParentFilter({|cParam| (cAliasQry)->(FIQ_FILIAL+FIQ_PREFIX+FIQ_NUM+FIQ_PARCEL+FIQ_TIPO+FIQ_FORNEC+FIQ_LOJA+FIQ_SEQ) == cParam},{|| (cAliasQry)->(FIS_FILIAL+FIS_PREFIX+FIS_NUM+FIS_PARCEL+FIS_TIPO+FIS_FORNEC+FIS_LOJA+FIS_SEQ)})                                                                                               
EndIf
TRPosition():New(oFIQ, "SE2", 6, {|| xFilial("SE2") + (cAliasQry)->(FIQ_FORNEC+FIQ_LOJA+FIQ_PREFIX+FIQ_NUM+FIQ_PARCEL+FIQ_TIPO) }) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
TRPosition():New(oFIQ, "SA2", 1, {|| xFilial("SA2") + (cAliasQry)->(FIQ_FORNEC+FIQ_LOJA) }) //A2_FILIAL+A2_COD+A2_LOJA 

oFIQ:Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณCriaSx1    ณ Autor ณ Alvaro Camillo Neto  ณ Data ณ 04/01/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Ajusta o dicionario de Perguntas criandos os novos         ณฑฑ
ฑฑณ          ณ parametros da rotina de contabilizacao da simula็ใo        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ CriaSx1 ()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FINR904                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CriaSx1(cPerg)

PutSx1(cPerg,"01","Demonstrar ?"		,"Demonstrar ?"	,"Demonstrar ?"	,"mv_ch1","N",1,0,1,"C","","","","","MV_PAR01","Analitico","Analitico","Analitico","","Sint้tico","Sint้tico","Sint้tico") 
PutSx1(cPerg,"02","Dt Const de?"  	,"Dt Const de?"  	,"Dt Const de?"  	,"mv_ch2","D",8,0,0,"G","","","","","MV_PAR02")
PutSx1(cPerg,"03","Dt Const Ate?" 	,"Dt Const Ate?" 	,"Dt Const Ate?" 	,"mv_ch3","D",8,0,0,"G","","","","","MV_PAR03")
PutSx1(cPerg,"04","Prefixo De?" 	 	,"Prefixo De?"  	,"Prefixo De?"   	,"mv_ch4","C",TamSx3("E2_PREFIXO")[1],0,0,"G","","","","","MV_PAR04")
PutSx1(cPerg,"05","Prefixo Ate?"  	,"Prefixo Ate?"  	,"Prefixo Ate?"	,"mv_ch5","C",TamSx3("E2_PREFIXO")[1],0,0,"G","","","","","MV_PAR05")
PutSx1(cPerg,"06","Numero De?"  		,"Numero De?"  	,"Numero De?"		,"mv_ch6","C",TamSx3("E2_NUM")[1],0,0,"G","","","","","MV_PAR06")
PutSx1(cPerg,"07","Numero Ate?" 		,"Numero Ate?"  	,"Numero Ate?"		,"mv_ch7","C",TamSx3("E2_NUM")[1],0,0,"G","","","","","MV_PAR07")
PutSx1(cPerg,"08","Parcela De?" 		,"Parcela De?"   	,"Parcela De?" 	,"mv_ch8","C",TamSx3("E2_PARCELA")[1],0,0,"G","","","","","MV_PAR08")
PutSx1(cPerg,"09","Parcela Ate?" 	,"Parcela Ate?"  	,"Parcela Ate?"	,"mv_ch9","C",TamSx3("E2_PARCELA")[1],0,0,"G","","","","","MV_PAR09")
PutSx1(cPerg,"10","Tipo De?" 			,"Tipo De?"   		,"Tipo De?" 		,"mv_cha","C",TamSx3("E2_TIPO")[1],0,0,"G","","","","","MV_PAR10")
PutSx1(cPerg,"11","Tipo Ate?"   		,"Tipo Ate?"  		,"Tipo Ate?"		,"mv_chb","C",TamSx3("E2_TIPO")[1],0,0,"G","","","","","MV_PAR11")
PutSx1(cPerg,"12","Fornecedor De?" 	,"Fornecedor De?" ,"Fornecedor De?"		,"mv_chc","C",TamSx3('E2_FORNECE')[1],0,0,"G","","SA2","","","MV_PAR12")
PutSx1(cPerg,"13","Loja De?"   		,"Loja De?"  		,"Loja De?"			,"mv_chd","C",TamSx3('E2_LOJA')[1],0,0,"G","","","","","MV_PAR13")
PutSx1(cPerg,"14","Fornecedor Ate?"   	,"Fornecedor Ate?"  	,"Fornecedor Ate?"	,"mv_che","C",TamSx3('E2_FORNECE')[1],0,0,"G","","SA2","","","MV_PAR14")
PutSx1(cPerg,"15","Loja Ate?"   		,"Loja Ate?"  		,"Loja Ate?"		,"mv_chf","C",TamSx3('E2_LOJA')[1],0,0,"G","","","","","MV_PAR15")

Return