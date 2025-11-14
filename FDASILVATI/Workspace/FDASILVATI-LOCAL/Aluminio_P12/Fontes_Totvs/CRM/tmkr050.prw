#INCLUDE "Protheus.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TMKR050.CH"
                          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMKRXX      บ Autor ณVendas CRM          บ Data ณ  04/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRelatorio de liga็๕es anotadas                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function TMKR050()
	
	Local	cPerg		:=	"TMKR050"
	Local	cAlias		:=	""
	Local	lMultDAC	:=	SuperGetMV("MV_TMKMACD",.F.)
	Static	oTotA
	Static	oTotSG
	Static	oTotSO
	
	#IFDEF TOP
		cAlias	:=	GetNextAlias()
	#ELSE
		cAlias	:=	"AGL"
	#ENDIF

	TMKR50CriaSX1(cPerg)
	Pergunte(cPerg, .F.)
	
	AjustaHelp()
	
	IF !lMultDAC
		TMK050Mult(cPerg,'1')
	Else
		TMK050Mult(cPerg,'2')
	EndIf


//Relat๓rio
DEFINE REPORT oReport NAME "TMKR050" TITLE STR0013 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport, cPerg, @cAlias)} //"Relat๓rio de Motivos de Liga็๕es Anotadas"

//Sessใo
DEFINE SECTION oInativ	OF oReport TITLE "Titulo da sessใo"				TABLES "AGL" BREAK HEADER //"Operadores inativos"
DEFINE SECTION oSecSinG	OF oReport TITLE "Titulo da sessใo Sintetica"	TABLES "AGL" BREAK HEADER //Sintetico por grupo
DEFINE SECTION oSecSinO	OF oReport TITLE "Titulo da sessใo Sintetica"	TABLES "AGL" BREAK HEADER //Sintetico por Operador

//Celulas
DEFINE CELL NAME "AGL_FILIAL"	OF oInativ ALIAS "AGL"
DEFINE CELL NAME "AGL_DATA"		OF oInativ ALIAS "AGL"  BLOCK {|| SToD(AGL_DATA)}  	SIZE 12	Align Left 
DEFINE CELL NAME "AGL_HORA"		OF oInativ ALIAS "AGL"
DEFINE CELL NAME "AGL_OPNAME"	OF oInativ ALIAS "AGL" 	BLOCK {|| POSICIONE('SU7',1, xFILIAL('SU7') + (cAlias)->AGL_OPERAD, 'U7_NOME')} // Anderson.Walter_121203 - Alterado de "XFILIAL('SU7')" para "(cAlias)->AGL_FILIAL", para poder exibir o nome do analista de outra filial - BABDK9
DEFINE CELL NAME "AGL_MOTIVO"	OF oInativ ALIAS "AGL"
DEFINE CELL NAME "AGL_MOTNAM"	OF oInativ ALIAS "AGL"	BLOCK {|| POSICIONE("AGK",1,XFILIAL("AGK") +(cAlias)->AGL_MOTIVO,"AGK_DESCRI")}
DEFINE CELL NAME "AGL_GRUPO"	OF oInativ ALIAS "AGL"	BLOCK {|| cValToChar(AGL_GRUPO)}									//Anderson.Walter_121120 - Tratamento de Casas Decimais(Esse campo deve ser convertido para Caracter pois e uma informa็ใo e nใo um valor) - BAFMO4
DEFINE CELL NAME "AGL_GRPNAM"	OF oInativ ALIAS "AGL"  BLOCK {|| Posicione("AGI", 3, xFILIAL("AGI") + Str((cAlias)->AGL_GRUPO, TamSX3("AGL_GRUPO")[1], TamSX3("AGL_GRUPO")[2]), "AGI_DACNAM") } //Anderson.Walter_121203 - Alterado de "XFILIAL("AGK")" para "(cAlias)->AGL_FILIAL", para poder exibir o nome do analista de outra filial - BABDK9

//Sintetico por grupo
DEFINE CELL NAME "AGL_FILIAL"	OF oSecSinG ALIAS "AGL"
DEFINE CELL NAME "AGL_GRUPO"	OF oSecSinG ALIAS "AGL"	BLOCK {|| cValToChar(AGL_GRUPO)}									//Anderson.Walter_121120 - Tratamento de Casas Decimais(Esse campo deve ser convertido para Caracter pois e uma informa็ใo e nใo um valor) - BAFMO4
DEFINE CELL NAME "AGL_GRPNAM"	OF oSecSinG ALIAS "AGL" BLOCK {|| Posicione("AGI", 3, XFILIAL("AGI") + Str((cAlias)->AGL_GRUPO, TamSX3("AGL_GRUPO")[1], TamSX3("AGL_GRUPO")[2]), "AGI_DACNAM") }
DEFINE CELL NAME "AGL_MOTIVO"	OF oSecSinG ALIAS "AGL"
DEFINE CELL NAME "AGL_MOTNAM"	OF oSecSinG ALIAS "AGL"	BLOCK {|| POSICIONE("AGK",1,XFILIAL("AGK") +(cAlias)->AGL_MOTIVO,"AGK_DESCRI")} 
DEFINE CELL NAME "TOTAL" OF oSecSinG TITLE "TOTAL" SIZE 5
oReport:aSection[2]:aCell[6]:bCellBlock   := {|| (cAlias)->TOTAL}
oReport:aSection[2]:aCell[6]:cType        := "N"
oReport:aSection[2]:aCell[6]:cPicture     := "@E 99999"
oReport:aSection[2]:aCell[6]:nHeaderAlign := 2

//Sintetico por operador
DEFINE CELL NAME "AGL_FILIAL"	OF oSecSinO ALIAS "AGL"
DEFINE CELL NAME "AGL_OPNAME"	OF oSecSinO ALIAS "AGL" 	BLOCK {|| POSICIONE('SU7',1,xFILIAL('SU7') + (cAlias)->AGL_OPERAD, 'U7_NOME')} //Anderson.Walter_121203 - Alterado de "XFILIAL('SU7')" para "(cAlias)->AGL_FILIAL", para poder exibir o nome do analista de outra filial - BABDK9
DEFINE CELL NAME "AGL_MOTIVO"	OF oSecSinO ALIAS "AGL"
DEFINE CELL NAME "AGL_MOTNAM"	OF oSecSinO ALIAS "AGL"		BLOCK {|| POSICIONE("AGK",1,xFILIAL("AGK")+(cAlias)->AGL_MOTIVO,"AGK_DESCRI")} //Anderson.Walter_121203 - Alterado de "XFILIAL("AGK")" para "(cAlias)->AGL_FILIAL", para poder exibir o nome do analista de outra filial - BABDK9
DEFINE CELL NAME "TOTAL" 		OF oSecSinO TITLE "TOTAL" SIZE 5
oReport:aSection[3]:aCell[5]:bCellBlock   := {|| (cAlias)->TOTAL}
oReport:aSection[3]:aCell[5]:cType        := "N"
oReport:aSection[3]:aCell[5]:cPicture     := "@E 99999"
oReport:aSection[3]:aCell[5]:nHeaderAlign := 2

//Quebra                                                                
DEFINE BREAK oBreak 	OF oInativ	WHEN oInativ:Cell("AGL_FILIAL")
DEFINE BREAK oBreakSG	OF oSecSinG	WHEN oSecSinG:Cell("AGL_FILIAL")
DEFINE BREAK oBreakSO	OF oSecSinO	WHEN oSecSinO:Cell("AGL_FILIAL")

//Totalizador
DEFINE FUNCTION oTotA	FROM oInativ:Cell("AGL_FILIAL")	OF oInativ	FUNCTION COUNT	TITLE STR0014 NO END SECTION BREAK oBreak //"Quantidade total de liga็๕es no perํodo"
DEFINE FUNCTION oTotSG	FROM oSecSinG:Cell("TOTAL")		OF oSecSinG	FUNCTION SUM	TITLE STR0014 NO END SECTION BREAK oBreakSG  //"Quantidade total de liga็๕es no perํodo"
DEFINE FUNCTION oTotSO	FROM oSecSinO:Cell("TOTAL")		OF oSecSinO	FUNCTION SUM	TITLE STR0014 NO END SECTION BREAK oBreakSO //"Quantidade total de liga็๕es no perํodo"

oReport:PrintDialog()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1   บAutor  ณVendas CRM          บ Data ณ  05/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao de perguntas no SX1                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTMKRXXX                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMKR50CriaSX1(cPerg)
	PutSx1(cPerg,"01",STR0001,STR0001,STR0001,"mv_ch01","C",08,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{},{},{}) //"Filial De:"
	PutSx1(cPerg,"02",STR0002,STR0002,STR0002,"mv_ch02","C",08,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{},{},{}) //"Filail At้:"
	PutSx1(cPerg,"03",STR0003,STR0003,STR0003,"mv_ch03","D",08,0,1,"G","","","","","mv_par03","","","","01/11/10","","","","","","","","","","","","",{},{},{}) //Data De:"
	PutSx1(cPerg,"04",STR0004,STR0004,STR0004,"mv_ch04","D",08,0,1,"G","","","","","mv_par04","","","","31/12/10","","","","","","","","","","","","",{},{},{}) //"Data At้:"
	PutSx1(cPerg,"05",STR0005,STR0005,STR0005,"mv_ch05","C",08,0,1,"G","","SU7","","","mv_par05","","","","","","","","","","","","","","","","",{},{},{}) //"Operador De:"
	PutSx1(cPerg,"06",STR0006,STR0006,STR0006,"mv_ch06","C",08,0,1,"G","","SU7","","","mv_par06","","","","zzzzzz","","","","","","","","","","","","",{},{},{}) //"Operador At้:"
	PutSX1(cPerg,"07",STR0017,STR0017,STR0017,"mv_ch7","C",50,00,00,"R","","AGI","","","mv_Par07","","","","AGL.AGL_GRUPO","","","","","","","","","","","","",{},{},{},"")//"Grupo DAC:"
	PutSx1(cPerg,"08",STR0009,STR0009,STR0009,"mv_ch09","C",08,0,1,"G","","AGK","","","mv_par08","","","","","","","","","","","","","","","","",{},{},{}) //Motivo De:"
	PutSx1(cPerg,"09",STR0010,STR0010,STR0010,"mv_ch10","C",08,0,1,"G","","AGK","","","mv_par09","","","","zzzzzz","","","","","","","","","","","","",{},{},{}) //"Motivo At้:"
	PutSx1(cPerg,"10",STR0011,STR0011,STR0011,"mv_ch11","N",1,0,1,"C","","","","","mv_par10",STR0015,STR0015,STR0015,"",STR0016,STR0016,STR0016,"","","","","","","","","",{},{},{}) //"Analํtico" //"Sint้tico"
	PutSx1(cPerg,"11",STR0012,STR0012,STR0012,"mv_ch12","N",1,0,1,"C","","","","","mv_par11","Grupo DAC","Grupo DAC","ACD Group","","Operador","Operador","Operator","","","","","","","","","",{},{},{}) //"Agrupar por:"

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReportบAutor  ณVendas CRM         บ Data ณ  05/11/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSelecao dos itens a serem impressos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTMKRXX                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrintReport(oReport, cPerg, cAlias)

#IFDEF TOP

	Local cSQL 		:= ""
	Local aRangeDAC := {}
	Local nCount 	:= 0
	Local cQuer1	:=	""
	Local cQuer2	:=	""	
	Local cOrder	:=	""

	MakeSqlExp(cPerg)

	If !Empty(MV_PAR01)	//Filial De:	
		cQuer1 += "AND GJ.AGJ_FILIAL >= '"+MV_PAR01+"' "
	Endif
	If !Empty(MV_PAR01)	//Filial De:	
		cQuer1 += "AND GJ.AGJ_FILIAL <= '"+MV_PAR02+"' "	
	Endif	
	If !Empty(MV_PAR03)	//Data De:
		cQuer2	+=	"AND AGL.AGL_DATA >= '"+DToS(MV_PAR03)+"' "		
	EndIf
	If !Empty(MV_PAR04)	//Data Ate:	
		cQuer2	+=	"AND AGL.AGL_DATA <= '"+DToS(MV_PAR04)+"' "			
	EndIf
	
	If !Empty(MV_PAR05)	//Operador De
		cQuer1 += "AND AG9.AG9_CODSU7 >='"+MV_PAR05+"' "
	EndIf

	If !Empty(MV_PAR06)	//Operador Ate
		cQuer1 += "AND AG9.AG9_CODSU7 <='"+MV_PAR06+"' "
	EndIf

	If !Empty(MV_PAR07)	//Grupo DAC
		cQuer1 += "AND (GJ.AGJ_GICOD IN("+SubStr(MV_PAR07,At("'",MV_PAR07))
	EndIf

	If !Empty(MV_PAR08)	 //Motivo De
		cQuer2 += "AND AGL.AGL_MOTIVO >= '"+MV_PAR08+"' "
	EndIf

	If !Empty(MV_PAR09)	 //Motivo Ate
		cQuer2 += "AND AGL.AGL_MOTIVO <= '"+MV_PAR09+"' "
	EndIf

	If !Empty(MV_PAR10)
		If MV_PAR10 == 2
			If MV_PAR11 == 1
				cQuer2 += "GROUP BY AGL.AGL_FILIAL, AGL.AGL_MOTIVO, AGL.AGL_GRUPO "
			Elseif MV_PAR11 == 2
				cQuer2 += "GROUP BY AGL.AGL_FILIAL, AGL.AGL_MOTIVO, AGL.AGL_OPERAD "
			Endif
		Endif
	Endif
	
	If !Empty(MV_PAR11)	 //Agrupar por
		If MV_PAR11 == 1 .And. !Empty(MV_PAR10) .And. MV_PAR10 == 1
			cQuer2 += "ORDER BY AGL.AGL_GRUPO, AGL.AGL_OPERAD, AGL.AGL_FILIAL, AGL.AGL_DATA, AGL.AGL_HORA " 
		Endif
	ElseIf MV_PAR11 == 2
			cQuer2 += "ORDER BY AGL.AGL_OPERAD, AGL.AGL_GRUPO, AGL.AGL_FILIAL, AGL.AGL_DATA, AGL.AGL_HORA " 
	Endif

	cQuer1 := "%"+cQuer1+"%"
	cQuer2 := "%"+cQuer2+"%"

    If MV_PAR10 == 1 // 1 = Analitico
	BEGIN REPORT QUERY oReport:Section(1)
		BeginSql Alias cAlias
		SELECT	AGL.AGL_FILIAL,AGL.AGL_DATA,AGL.AGL_HORA,AGL.AGL_OPERAD,AGL.AGL_GRUPO,AGL.AGL_MOTIVO
		FROM	%table:AGL% AGL, (	SELECT DISTINCT AG9.AG9_FILIAL FILIAL, AG9.AG9_CODSU7 OPERADOR, GJ.AGJ_GICOD DAC
								FROM %table:AGJ% GJ, %table:AG9% AG9  
								WHERE GJ.%NotDel%
								  AND AG9.%NotDel%
								  AND AG9.AG9_FILIAL = GJ.AGJ_FILIAL
								  AND GJ.AGJ_SU0COD = AG9.AG9_CODSU0						  
								  %Exp:cQuer1%) AXX
		WHERE	AGL.%NotDel%
		  AND	AGL.AGL_OPERAD 	= 	AXX.OPERADOR
		  AND	AGL.AGL_GRUPO 	=	AXX.DAC OR AGL.AGL_GRUPO=0 
		  %Exp:cQuer2%
		EndSql  
	END REPORT QUERY oReport:Section(1)
	oTotSG:Disable()
	oTotSO:Disable()	
Elseif MV_PAR10 == 2 // 2 = Sintetico
	If MV_PAR11 == 1
		BEGIN REPORT QUERY oReport:Section(2)
			BeginSql Alias cAlias
			SELECT	AGL.AGL_FILIAL, AGL.AGL_MOTIVO, AGL.AGL_GRUPO, SUM(1) TOTAL
			FROM	%table:AGL% AGL, (	SELECT DISTINCT AG9.AG9_FILIAL FILIAL, AG9.AG9_CODSU7 OPERADOR, GJ.AGJ_GICOD DAC
									FROM %table:AGJ% GJ, %table:AG9% AG9  
									WHERE GJ.%NotDel%
									  AND AG9.%NotDel%
									  AND AG9.AG9_FILIAL = GJ.AGJ_FILIAL
									  AND GJ.AGJ_SU0COD = AG9.AG9_CODSU0						  
									  %Exp:cQuer1% ) AXX
			WHERE	AGL.%NotDel%
			  AND	AGL.AGL_OPERAD 	= 	AXX.OPERADOR
			  AND	AGL.AGL_GRUPO 	=	AXX.DAC OR AGL.AGL_GRUPO=0 
			  %Exp:cQuer2%
			EndSql
		END REPORT QUERY oReport:Section(2)
		oTotA:Disable()
		oTotSO:Disable()		
	Elseif MV_PAR11 == 2
		BEGIN REPORT QUERY oReport:Section(3)
			BeginSql Alias cAlias
			SELECT	AGL.AGL_FILIAL, AGL.AGL_MOTIVO, AGL.AGL_OPERAD, SUM(1) TOTAL
			FROM	%table:AGL% AGL, (	SELECT DISTINCT AG9.AG9_FILIAL FILIAL, AG9.AG9_CODSU7 OPERADOR, GJ.AGJ_GICOD DAC
									FROM %table:AGJ% GJ, %table:AG9% AG9    
									WHERE GJ.%NotDel%
									  AND AG9.%NotDel%
									  AND AG9.AG9_FILIAL = GJ.AGJ_FILIAL
									  AND GJ.AGJ_SU0COD = AG9.AG9_CODSU0						  
									  %Exp:cQuer1%) AXX
			WHERE	AGL.%NotDel%
			  AND	AGL.AGL_OPERAD 	= 	AXX.OPERADOR
			  AND	AGL.AGL_GRUPO 	=	AXX.DAC OR AGL.AGL_GRUPO=0 
			  %Exp:cQuer2%
			EndSql
			END REPORT QUERY oReport:Section(3)	
		END REPORT QUERY oReport:Section(3)	
		oTotA:Disable()
		oTotSG:Disable()		
	Endif
Endif	
#ELSE
	MakeAdvplExpr(cPerg)

	dbSelectArea("AGL")
	alert(STR0018)
#ENDIF

		If MV_PAR10 == 1
			oReport:Section(1):Print()
		Elseif MV_PAR10 == 2
			If MV_PAR11 == 1
				oReport:Section(2):Print()
			Elseif MV_PAR11 == 2
				oReport:Section(3):Print()
			Endif
		Endif
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMKR050MULTบAutor  ณVendas CRM         บ Data ณ  28/11/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetira a consulta padrใo quando nใo utiliza Mult Dac        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTMKRXX                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function TMK050Mult(cPerg,nPerg) 

Local	aAreaSX1	:=	SX1->(GetArea())

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

If  SX1->(MsSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"07"))
    
    Do Case
    
    Case nPerg == '1'
    	If !Empty(SX1->X1_F3) .AND. !Empty(SX1->X1_CNT01)
    		If  SX1->(RecLock("SX1",.F.))
        		SX1->X1_CNT01   := " "
        		SX1->X1_F3      := " "
        		SX1->(MsUnLock())
    		Endif
    	EndIf
    Case nPerg =='2'
    	If SX1->X1_F3 != "AGI"
    		If  SX1->(RecLock("SX1",.F.))
        		SX1->X1_CNT01   := "AGL.AGL_GRUPO"
        		SX1->X1_F3      := "AGI"
        		SX1->(MsUnLock())
    		Endif
    	EndIf
 	
 	End Case
 		
Endif

RestArea(aAreaSX1)

Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaHelp    บAutor  ณVendas CRM      บ Data ณ  22/01/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao de Help de perguntas                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTMKR050                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function AjustaHelp()

	Local aHlpPor		:={}
	Local aHlpEsp		:={}
	Local aHlpEng		:={}  
	
	AAdd(aHlpPor, "C๓digo inicial da filial para ")
	AAdd(aHlpPor, "a sele็ใo dos dados.")
	
	AAdd(aHlpEsp, "Codigo inicial de la sucursal ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	
	AAdd(aHlpEng, "Branch start code for data selection")
	
	PutHelp("P.TMKR05001.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "C๓digo final da filial para ")
	AAdd(aHlpPor, "a sele็ใo dos dados.")
	
	AAdd(aHlpEsp, "Codigo final de la sucursal ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	
	AAdd(aHlpEng, "Branch end code for data selection")
	
	PutHelp("P.TMKR05002.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "Data inicial da liga็ใo para ")
	AAdd(aHlpPor, " a sele็ใo dos dados.")
	
	
	AAdd(aHlpEsp, "Fecha inicial del llamado ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	
	
	AAdd(aHlpEng, "Call start date for data selection")
	
	PutHelp("P.TMKR05003.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "Data final da liga็ใo para ")
	AAdd(aHlpPor, "a sele็ใo dos dados.")
	
	AAdd(aHlpEsp, "Fecha final del llamado ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	
	AAdd(aHlpEng, "Call end date for data selection.")
	
	PutHelp("P.TMKR05004.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "C๓digo inicial do operador para ")
	AAdd(aHlpPor, "a sele็ใo dos dados.")
	AAdd(aHlpPor, "Pressione [F3] para selecionar o ")
	AAdd(aHlpPor, "operador.")
	
	AAdd(aHlpEsp, "Codigo inicial del operador ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	AAdd(aHlpEsp, "Presione [F3] para seleccionar ")
	AAdd(aHlpEsp, "el operador.")
	
	AAdd(aHlpEng, "Operator start code for data selection.")
	AAdd(aHlpEng, "Press[F3] to select the operator.")
	
	PutHelp("P.TMKR05005.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "C๓digo final do operador para ")
	AAdd(aHlpPor, "a sele็ใo dos dados.")
	AAdd(aHlpPor, "Pressione [F3] para selecionar o ")
	AAdd(aHlpPor, "operador.")
	
	AAdd(aHlpEsp, "Codigo final del operador ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	AAdd(aHlpEsp, "Presione [F3] para seleccionar ")
	AAdd(aHlpEsp, "el operador.")
	
	AAdd(aHlpEng, "Operator end code for data selection.")
	AAdd(aHlpEng, "Press[F3] to select the operator.")
	
	PutHelp("P.TMKR05006.",aHlpPor,aHlpEng,aHlpEsp,.F.)

	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "C๓digo inicial do motivo de liga็ao para ")
	AAdd(aHlpPor, " a sele็ใo dos dados.")
	AAdd(aHlpPor, "Pressione [F3] para selecionar o ")
	AAdd(aHlpPor, "motivo.")
	
	AAdd(aHlpEsp, "Codigo inicial del motivo de llamado ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	AAdd(aHlpEsp, "Presione [F3] para seleccionar ")
	AAdd(aHlpEsp, "el motivo.")
	
	AAdd(aHlpEng, "Call reason start code for data selection.")
	AAdd(aHlpEng, "Press[F3] to select the reason.")
	
	PutHelp("P.TMKR05008.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "C๓digo final do motivo de liga็ใo para ")
	AAdd(aHlpPor, " a sele็ใo dos dados.")
	AAdd(aHlpPor, "Pressione [F3] para selecionar o ")
	AAdd(aHlpPor, "motivo.")
	
	AAdd(aHlpEsp, "Codigo final del motivo de llamado ")
	AAdd(aHlpEsp, "para la seleccion de los datos.")
	AAdd(aHlpEsp, "Presione [F3] para seleccionar ")
	AAdd(aHlpEsp, "el motivo.")
	
	AAdd(aHlpEng, "Call reason end code for data selection.")
	AAdd(aHlpEng, "Press[F3] to select the reason.")
	
	PutHelp("P.TMKR05009.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "Tipo do relat๓rio a ser impresso.")
	
	AAdd(aHlpEsp, "Tipo del informe a imprimir.")
	
	AAdd(aHlpEng, "Report type to be printed.")
	
	PutHelp("P.TMKR05010.",aHlpPor,aHlpEng,aHlpEsp,.F.)
	
	aHlpPor := {}
	aHlpEsp := {}
	aHlpEng := {} 
	
	AAdd(aHlpPor, "Agrupar busca por ")
	AAdd(aHlpPor, "Grupo DAS ou Operador.")
	
	AAdd(aHlpEsp, "Agrupar busqueda por ")
	AAdd(aHlpEsp, "Grupo DAS u Operador.")
	
	AAdd(aHlpEng, "Group search by DAS Group or Operator.")
	
	PutHelp("P.TMKR05011.",aHlpPor,aHlpEng,aHlpEsp,.F.)

Return