#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "FINR904.CH"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTipos de Movimentosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE TODOS_MOV				 	1
#DEFINE CONSTITUICAO	       	2
#DEFINE APROPRIACAO          	3
#DEFINE REALIZACAO          	4
#DEFINE BAIXA             		5

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ ฟ
//ณStatus de Movimentosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ ู
#DEFINE TODOS_ESTATUS		 	1
#DEFINE SIMULADO	       		2
#DEFINE EFETIVADO          	3
#DEFINE ESTORNADO          	4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR904   บAutor  ณAlvaro Camillo Neto บ Data ณ  04/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de conferencia de Processo de Ajuste Contas       บฑฑ
ฑฑบ          ณa receber                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIN                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FINR904()
Local oReport	:= nil

Private cTitulo	:= STR0001//"Conferencia de Processo de AVP Contas a Receber"
Private cPerg	:= "FIN904"

#IFNDEF TOP
	Help(" ",1,"FINNAOTOP",,STR0002,1,0)//"Processo disponํvel apenas para ambiente TOPCONNECT / TOTVSDBACCESS"
	Return( .F. ) 
#ENDIF

CriaSx1(cPerg)
oReport := ReportDef() 
oReport:PrintDialog()  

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
ฑฑบUso       ณ FINR904                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()  

Local oReport	:= nil
Local oFIO   	:= nil
Local oFIP		:= nil
Local oColFip	:= Nil
Local cDesc		:= STR0003//"Esse relat๓rio tem o objetivo de listar os titulos ajustados no processo, para fins de conferencia."
Local nX		:= 0

DEFINE REPORT oReport NAME "FINR904" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| RepFR904(oReport,cPerg)} DESCRIPTION cDesc
	oReport:DisableOrientation()
	oReport:SetLandScape()  
	DEFINE SECTION oFIO OF oReport TITLE STR0004 TABLES "FIO" //"Cabe็alho do Processamento"
		DEFINE CELL NAME "FIO_PROC"			OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_DTAVP"	  	OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_STATUS"		OF oFIO ALIAS "FIO"  SIZE 15  
		DEFINE CELL NAME "FIO_VLRDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_VLRATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_VENDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_VENATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_NATDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_NATATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_PORDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_PORATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_CLIDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_CLIATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_LOJDE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_LOJATE"		OF oFIO ALIAS "FIO" 
		DEFINE CELL NAME "FIO_METODO"		OF oFIO ALIAS "FIO"  SIZE 15 
		
		DEFINE SECTION oFIP OF oFIO TITLE STR0005 TABLES "FIP" //"Movimentos do processamento"			
			DEFINE CELL NAME "FIP_PREFIX"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_NUM"		OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_PARCEL"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_TIPO"		OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_CLIENT"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_LOJA"		OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_TIPAVP"	OF oFIP ALIAS "FIP" SIZE 15
			DEFINE CELL NAME "FIP_DTAVP"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_VLRAVP"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_TAXAVP"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_FORMUL"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_CODIND"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_VLRIND"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_CRITIC"	OF oFIP ALIAS "FIP"
			DEFINE CELL NAME "FIP_PERIOD"	OF oFIP ALIAS "FIP" 
			DEFINE CELL NAME "FIP_STATUS"	OF oFIP ALIAS "FIP" SIZE 15
			 
	   	DEFINE COLLECTION OF oFIP FUNCTION SUM FORMULA oFIP:Cell("FIP_TIPAVP") CONTENT oFIP:Cell("FIP_VLRAVP") 
	oFIO:SetAutoSize()
	oFIO:SetHeaderPage(.T.)
	oFIO:SetLinesBefore(2)
	For nX := 1 To Len(oFIO:aCell)
		oFIO:Cell(nX):SetBorder("BOTTOM")
	Next
	/*-*/
	oFIP:SetTotalText({|| " "})
	oFIP:SetAutoSize()
	oFIP:SetHeaderPage(.T.)
	oFIP:SetLinesBefore(0)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRepFR904  บAutor  ณ Alvaro Camillo Netoบ Data ณ  13/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a query dos dados                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FINR904                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RepFR904(oReport,cPerg)
Local oFIO		:= oReport:Section(1)
Local oFIP		:= oReport:Section(1):Section(1)
Local cProcDe	:= ""
Local cProcAte	:= ""
Local cTipoMov	:= ""
Local cStatus	:= ""
Local cAliasQry	:= ""

Pergunte(cPerg,.F.)
cProcDe	:= MV_PAR01
cProcAte	:= MV_PAR02 
If MV_PAR03 == CONSTITUICAO
	cTipoMov := "% 'C' %"
ElseIf MV_PAR03 == APROPRIACAO
	cTipoMov := "% 'A' %"
ElseIf MV_PAR03 == REALIZACAO
	cTipoMov := "% 'R' %"
ElseIf MV_PAR03 == BAIXA
	cTipoMov := "% 'B' %"
Else
	cTipoMov := "% 'C','A','R','B' %"
EndIf  

If MV_PAR04 == SIMULADO
	cStatus := "% 'S' %"
ElseIf MV_PAR04 == EFETIVADO
	cStatus := "% 'E' %"
ElseIf MV_PAR04 == ESTORNADO
	cStatus := "% 'X' %"
Else
	cStatus := "% 'E','S','X' %"
EndIf

cAliasQry	:= GetNextAlias()

BEGIN REPORT QUERY oFIO
	BeginSql Alias cAliasQry	
		SELECT
	  		FIO_FILIAL,
			FIO_PROC ,	 
			FIO_DTAVP, 	 
			FIO_STATUS, 	
			FIO_VLRDE, 	
			FIO_VLRATE, 	
			FIO_VENDE, 	
			FIO_VENATE, 	
			FIO_NATDE, 	
			FIO_NATATE, 	
			FIO_PORDE, 	
			FIO_PORATE, 	
			FIO_CLIDE, 	
			FIO_CLIATE, 	
			FIO_LOJDE, 	
			FIO_LOJATE, 	
			FIO_METODO, 	
			FIP_FILIAL,
			FIP_PROC,
			FIP.R_E_C_N_O_ FIPRECNO,
			FIP_PREFIX ,	
			FIP_NUM	 ,	
			FIP_PARCEL,	
			FIP_TIPO,		
			FIP_CLIENT,	
			FIP_LOJA	,	
			FIP_TIPAVP,	
			FIP_DTAVP,	
			FIP_VLRAVP,	
			FIP_TAXAVP,	
			FIP_FORMUL,	
			FIP_CODIND,	
			FIP_VLRIND,	
			FIP_CRITIC,	
			FIP_PERIOD,	
			FIP_STATUS			
		FROM  %table:FIO% FIO
		INNER JOIN %table:FIP% FIP ON
			FIO_FILIAL = FIP_FILIAL AND	 
			FIO_PROC   = FIP_PROC AND 	
			FIP_STATUS 	IN (%exp:cStatus%) AND 	 		
			FIP_TIPAVP 	IN (%exp:cTipoMov%) AND 	 	
			FIP.%notDel%
		WHERE
			FIO_FILIAL =  %xfilial:FIO% AND
			FIO_PROC 	>= %exp:cProcDe% AND
			FIO_PROC 	<= %exp:cProcAte% AND
			FIO.%notDel% 		 
		ORDER BY FIO_PROC
	EndSql	
END REPORT QUERY oFIO
	
oFIP:SetParentQuery()
oFIP:SetParentFilter({|cParam| (cAliasQry)->( FIO_FILIAL + FIO_PROC ) == cParam},{|| (cAliasQry)->(FIP_FILIAL + FIP_PROC)})

oFIO:Print()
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

PutSx1(cPerg,"01","Processo de?"  ,"Processo de?"  ,"Processo de?"  ,"mv_ch1","C",TamSX3("FIO_PROC")[1],0,0,"G","","","","","MV_PAR01")
PutSx1(cPerg,"02","Processo At้?" ,"Processo At้?" ,"Processo At้?" ,"mv_ch2","C",TamSX3("FIO_PROC")[1],0,0,"G","","","","","MV_PAR02")
PutSx1(cPerg,"03","Tipo de Mov?"	,"Tipo de Mov?","Tipo de Mov?","mv_ch3","N",01,0,1,"C","","","","","MV_PAR03","Todos","Todos","Todos","","Constitui็ใo","Constitui็ใo","Constitui็ใo","Apropria็ใo","Apropria็ใo","Apropria็ใo","Realiza็ใo","Realiza็ใo","Realiza็ใo","Baixa","Baixa","Baixa") 
PutSx1(cPerg,"04","Tipo de situa็ใo?","Tipo de situa็ใo?" ,"Tipo de situa็ใo?" ,"mv_ch4","N",01,0,1,"C","","","","","MV_PAR04","Todos","Todos","Todos","","Simulado","Simulado","Simulado","Efetivado","Efetivado","Efetivado","Estornado","Estornado","Estornado")

Return