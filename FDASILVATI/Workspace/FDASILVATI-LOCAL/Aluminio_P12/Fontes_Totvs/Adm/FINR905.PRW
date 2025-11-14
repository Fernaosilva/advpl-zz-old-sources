#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "FINR905.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTipo de Relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE ANALITICO	       		1
#DEFINE SINTETICO	          	2


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR905   บAutor  ณAlvaro Camillo Neto บ Data ณ  04/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de conferencia de Processo de Ajuste              บฑฑ
ฑฑบ          ณContas a receber                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIN                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FINR905()
Local oReport	:= nil

Private cTitulo	:= STR0001//"Tํtulos em processo de AVP"
Private cPerg	:= "FIN905" 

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
ฑฑบUso       ณ FINR905                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()  

Local oReport	:= nil
Local oFIN   	:= nil
Local oFIP		:= nil
Local cDesc		:= STR0003 //"Esse relat๓rio tem o objetivo de listar os tํtulos a receber em processo de ajuste de valor presente, demonstrando o valor presente do titulo e suas movimenta็๕es"
Local nX		:= 0


DEFINE REPORT oReport NAME "FINR905" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| RepFR905(oReport,cPerg)} DESCRIPTION cDesc
	oReport:DisableOrientation()
	oReport:SetLandScape()
	oReport:ParamReadOnly()	
	Pergunte(cPerg,.F.)
	DEFINE SECTION oFIN OF oReport TITLE STR0004 TABLES "FIN","SE1","SA1" //"Tํtulo em AVP"
		DEFINE CELL NAME "E1_PREFIXO" 	  	OF oFIN ALIAS "SE1" 
		DEFINE CELL NAME "E1_NUM" 	  	  	OF oFIN ALIAS "SE1" 
		DEFINE CELL NAME "E1_PARCELA" 		OF oFIN ALIAS "SE1"
		DEFINE CELL NAME "E1_TIPO" 			OF oFIN ALIAS "SE1" 
		DEFINE CELL NAME "E1_CLIENTE" 		OF oFIN ALIAS "SE1" 
		DEFINE CELL NAME "E1_LOJA" 			OF oFIN ALIAS "SE1"
		DEFINE CELL NAME "A1_NOME" 			OF oFIN ALIAS "SA1" 
		DEFINE CELL NAME "E1_EMISSAO" 		OF oFIN ALIAS "SE1" 
		DEFINE CELL NAME "E1_VALOR" 		OF oFIN ALIAS "SE1"
		DEFINE CELL NAME 'FIN_DTAVP'	 	OF oFIN ALIAS "FIN"  
		DEFINE CELL NAME 'FIN_SEQ'			OF oFIN ALIAS "FIN"  
		DEFINE CELL NAME 'FIN_VLRAVP' 		OF oFIN ALIAS "FIN" 
		DEFINE CELL NAME 'FIN_TAXAVP'		OF oFIN ALIAS "FIN" 
		DEFINE CELL NAME 'FIN_PERIOD' 		OF oFIN ALIAS "FIN" SIZE 15  
		DEFINE CELL NAME 'FIN_STATUS' 		OF oFIN ALIAS "FIN" SIZE 15
		
		oFIN:SetAutoSize()
		oFIN:SetHeaderPage(.T.)
		oFIN:SetLinesBefore(1)
		  
		If MV_PAR01 == ANALITICO
			For nX := 1 To Len(oFIN:aCell)
				oFIN:Cell(nX):SetBorder("BOTTOM")
			Next
			DEFINE SECTION oFIP OF oFIN TITLE STR0005 TABLES "FIP" //"Movimentos de AVP"			
				DEFINE CELL NAME "FIP_DTAVP"	OF oFIP ALIAS "FIP" 
				DEFINE CELL NAME "FIP_PROC"		OF oFIP ALIAS "FIP" 
				DEFINE CELL NAME "FIP_TIPAVP"	OF oFIP ALIAS "FIP" SIZE 15
				DEFINE CELL NAME "FIP_VLRAVP"	OF oFIP ALIAS "FIP"
				oFIP:SetAutoSize()
				oFIP:SetHeaderPage(.T.)
				oFIP:SetLinesBefore(0)
		EndIf 
Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRepFR905  บAutor  ณ Alvaro Camillo Netoบ Data ณ  13/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a query dos dados                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FINR904                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RepFR905(oReport,cPerg)
Local oFIN		:= oReport:Section(1)
Local oFIP		:= Nil
Local cStatus	:= "E"
Local cAliasQry	:= ""

Pergunte(cPerg,.F.)

cAliasQry	:= GetNextAlias()

If MV_PAR01 == ANALITICO
	BEGIN REPORT QUERY oFIN
		BeginSql Alias cAliasQry
			SELECT 
				FIN_FILIAL ,  
				FIN_PREFIX ,  
				FIN_NUM	  , 
				FIN_PARCEL , 
				FIN_TIPO   , 
				FIN_CLIENT , 
				FIN_LOJA	  ,
				FIN_SEQ	  ,
				FIN_STATUS ,
				FIP_FILIAL ,  
				FIP_PREFIX ,  
				FIP_NUM	  , 
				FIP_PARCEL , 
				FIP_TIPO   , 
				FIP_CLIENT , 
				FIP_LOJA	  ,
				FIP_SEQ	  ,
				FIN_DTAVP  ,
				FIN_VLRAVP ,
				FIN_TAXAVP ,
				FIN_PERIOD ,
				FIP_DTAVP  ,
				FIP_PROC   ,
				FIP_VLRAVP ,
				FIP_TIPAVP  
					  	 
			FROM  %table:FIN% FIN
			INNER JOIN %table:FIP% FIP  ON
				FIN_FILIAL 		= FIP_FILIAL 	AND  
				FIN_PREFIX 		= FIP_PREFIX 	AND  
				FIN_NUM	 		= FIP_NUM 		AND  
				FIN_PARCEL 		= FIP_PARCEL 	AND  
				FIN_TIPO 	 	= FIP_TIPO 		AND 
				FIN_CLIENT 		= FIP_CLIENT 	AND  
				FIN_LOJA		= FIP_LOJA 		AND 
				FIN_SEQ	 		= FIP_SEQ		AND
				FIP_FILIAL   	= %xfilial:FIP%	AND 		 		 	 
				FIP_STATUS		= 'E'			AND
				FIP.%NotDel%
			WHERE   
				FIN_DTAVP 	>= %exp:MV_PAR02%	AND
				FIN_DTAVP 	<= %exp:MV_PAR03%	AND
				FIN_PREFIX 	>= %exp:MV_PAR04%	AND
				FIN_PREFIX 	<= %exp:MV_PAR05%	AND
				FIN_NUM 	>= %exp:MV_PAR06%	AND
				FIN_NUM 	<= %exp:MV_PAR07%	AND 	
				FIN_PARCEL 	>= %exp:MV_PAR08%	AND
				FIN_PARCEL 	<= %exp:MV_PAR09%	AND 			
				FIN_TIPO 	>= %exp:MV_PAR10%	AND
				FIN_TIPO 	<= %exp:MV_PAR11%	AND 			
				FIN_CLIENT 	>= %exp:MV_PAR12%	AND
				FIN_LOJA 	>= %exp:MV_PAR13%	AND
				FIN_CLIENT 	<= %exp:MV_PAR14%	AND 			
				FIN_LOJA 	<= %exp:MV_PAR15%	AND 
				FIN_FILIAL  = %xfilial:FIN% 	AND
				FIN.%NotDel%  	 		 	
			ORDER BY  FIP_FILIAL,FIP_PREFIX,FIP_NUM,FIP_PARCEL,FIP_TIPO,FIP_CLIENT,FIP_LOJA,FIN_DTAVP	
		EndSql	
	END REPORT QUERY oFIN
Else
	BEGIN REPORT QUERY oFIN
		BeginSql Alias cAliasQry
			SELECT 
				FIN_FILIAL ,  
				FIN_PREFIX ,  
				FIN_NUM	  , 
				FIN_PARCEL , 
				FIN_TIPO   , 
				FIN_CLIENT , 
				FIN_LOJA	  ,
				FIN_SEQ	  ,
				FIN_DTAVP  ,
				FIN_VLRAVP ,
				FIN_TAXAVP ,
				FIN_PERIOD ,
				FIN_STATUS					  	 
			FROM  %table:FIN% FIN
			WHERE   
				FIN_DTAVP 	>= %exp:MV_PAR02%	AND
				FIN_DTAVP 	<= %exp:MV_PAR03%	AND
				FIN_PREFIX 	>= %exp:MV_PAR04%	AND
				FIN_PREFIX 	<= %exp:MV_PAR05%	AND
				FIN_NUM 	>= %exp:MV_PAR06%	AND
				FIN_NUM 	<= %exp:MV_PAR07%	AND 	
				FIN_PARCEL 	>= %exp:MV_PAR08%	AND
				FIN_PARCEL 	<= %exp:MV_PAR09%	AND 			
				FIN_TIPO 	>= %exp:MV_PAR10%	AND
				FIN_TIPO 	<= %exp:MV_PAR11%	AND 			
				FIN_CLIENT 	>= %exp:MV_PAR12%	AND
				FIN_LOJA 	>= %exp:MV_PAR13%	AND
				FIN_CLIENT 	<= %exp:MV_PAR14%	AND 			
				FIN_LOJA 	<= %exp:MV_PAR15%	AND 
				FIN_FILIAL  = %xfilial:FIN% 	AND
				FIN.%NotDel% 		 		 	
			ORDER BY  FIN_FILIAL,FIN_PREFIX,FIN_NUM,FIN_PARCEL,FIN_TIPO,FIN_CLIENT,FIN_LOJA,FIN_DTAVP	
		EndSql	
	END REPORT QUERY oFIN
EndIf

If MV_PAR01 == ANALITICO
	oFIP := oReport:Section(1):Section(1)
	oFIP:SetParentQuery()
	oFIP:SetParentFilter({|cParam| (cAliasQry)->(FIN_FILIAL+FIN_PREFIX+FIN_NUM+FIN_PARCEL+FIN_TIPO+FIN_CLIENT+FIN_LOJA+FIN_SEQ) == cParam},{|| (cAliasQry)->(FIP_FILIAL+FIP_PREFIX+FIP_NUM+FIP_PARCEL+FIP_TIPO+FIP_CLIENT+FIP_LOJA+FIP_SEQ)})                                                                                               
EndIf
TRPosition():New(oFIN, "SE1", 2, {|| xFilial("SE1") + (cAliasQry)->(FIN_CLIENT+FIN_LOJA+FIN_PREFIX+FIN_NUM+FIN_PARCEL+FIN_TIPO) }) //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
TRPosition():New(oFIN, "SA1", 1, {|| xFilial("SA1") + (cAliasQry)->(FIN_CLIENT+FIN_LOJA) }) //A1_FILIAL+A1_COD+A1_LOJA 

oFIN:Print()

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
PutSx1(cPerg,"04","Prefixo De?" 	 	,"Prefixo De?"  	,"Prefixo De?"   	,"mv_ch4","C",TamSx3("E1_PREFIXO")[1],0,0,"G","","","","","MV_PAR04")
PutSx1(cPerg,"05","Prefixo Ate?"  	,"Prefixo Ate?"  	,"Prefixo Ate?"	,"mv_ch5","C",TamSx3("E1_PREFIXO")[1],0,0,"G","","","","","MV_PAR05")
PutSx1(cPerg,"06","Numero De?"  		,"Numero De?"  	,"Numero De?"		,"mv_ch6","C",TamSx3("E1_NUM")[1],0,0,"G","","","","","MV_PAR06")
PutSx1(cPerg,"07","Numero Ate?" 		,"Numero Ate?"  	,"Numero Ate?"		,"mv_ch7","C",TamSx3("E1_NUM")[1],0,0,"G","","","","","MV_PAR07")
PutSx1(cPerg,"08","Parcela De?" 		,"Parcela De?"   	,"Parcela De?" 	,"mv_ch8","C",TamSx3("E1_PARCELA")[1],0,0,"G","","","","","MV_PAR08")
PutSx1(cPerg,"09","Parcela Ate?" 	,"Parcela Ate?"  	,"Parcela Ate?"	,"mv_ch9","C",TamSx3("E1_PARCELA")[1],0,0,"G","","","","","MV_PAR09")
PutSx1(cPerg,"10","Tipo De?" 			,"Tipo De?"   		,"Tipo De?" 		,"mv_cha","C",TamSx3("E1_TIPO")[1],0,0,"G","","","","","MV_PAR10")
PutSx1(cPerg,"11","Tipo Ate?"   		,"Tipo Ate?"  		,"Tipo Ate?"		,"mv_chb","C",TamSx3("E1_TIPO")[1],0,0,"G","","","","","MV_PAR11")
PutSx1(cPerg,"12","Cliente De?"   	,"Cliente De?"  	,"Cliente De?"		,"mv_chc","C",TamSx3('E1_CLIENTE')[1],0,0,"G","","SA1","","","MV_PAR12")
PutSx1(cPerg,"13","Loja De?"   		,"Loja De?"  		,"Loja De?"			,"mv_chd","C",TamSx3('E1_LOJA')[1],0,0,"G","","","","","MV_PAR13")
PutSx1(cPerg,"14","Cliente Ate?"   	,"Cliente Ate?"  	,"Cliente Ate?"	,"mv_che","C",TamSx3('E1_CLIENTE')[1],0,0,"G","","SA1","","","MV_PAR14")
PutSx1(cPerg,"15","Loja Ate?"   		,"Loja Ate?"  		,"Loja Ate?"		,"mv_chf","C",TamSx3('E1_LOJA')[1],0,0,"G","","","","","MV_PAR15")

Return