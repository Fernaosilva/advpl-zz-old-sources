#INCLUDE "protheus.ch"
#INCLUDE "report.ch"
#INCLUDE "fatr103.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FATR060   ºAutor  ³Vendas-CRM          º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatório Controle de numeração por Centro emissor		  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FATR103()

Local oReport
Local cPerg  := "MATR682"  


Pergunte( cPerg, .F. )

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³Interface de impressao ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
  	oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Vendas-CRM          º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamada da impressão do relatório                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±                  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef(cPerg)

Local oReport
Local oSection

*ÚÄÄÄÄÄÄÄÄÄ¿
*³Section 1³
*ÀÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("MATR682",STR0001,"MATR682", {|oReport| ReportPrint(oReport)},STR0002)

oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
oSection := TRSection():New(oReport,STR0001)

TRCell():New(oSection,"F1_FILIAL","SF1"		,,PesqPict("SF1","F1_FILIAL")		,TamSX3("F2_FILIAL")[1]		)
TRCell():New(oSection,"Centro_Emissor",""	,,PesqPict("SF1","F1_DOC")	   		,4	   						) 
TRCell():New(oSection,"F1_ESPECIE","SF1"	,,PesqPict("SF1","F1_ESPECIE")		,TamSX3("F2_ESPECIE")[1]	) 
TRCell():New(oSection,"F1_SERIE","SF1"		,,PesqPict("SF1","F1_SERIE")		,2							) 
TRCell():New(oSection,"Descripcion"," "  	,,PesqPict("SX5","X5_DESCSPA")		,20	 						)
TRCell():New(oSection,"FP_NUMINI","SFP"   	,,PesqPict("SFP","FP_NUMINI")	    ,8                          )
TRCell():New(oSection,"FP_NUMFIM","SFP"   	,,PesqPict("SFP","FP_NUMFIM")	   	,8	   						)
TRCell():New(oSection,"FP_CAI","SFP"   		,,PesqPict("SFP","FP_CAI")			,TamSX3("FP_CAI")[1]		)
TRCell():New(oSection,"FP_DTAVAL","SFP"		,,PesqPict("SFP","FP_DTAVAL")		,8	 						) 

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Vendas-CRM          º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dados a serem impressos                                     º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport)
Local oSection		:= oReport:Section(1)
Local cAlias 		:= GetNextAlias()
Local cParametro    := SuperGetMV("MV_CONTNF")
Local cQuery		:= ""
Local cEspecie		:= "" 
Local cStr			:= ""
Local lFirst		:= .T.
Local cTabFP := RetSqlName( "SFP" )
Default cParametro  := "I"


cQuery:= "SELECT DISTINCT FP_ESPECIE " 
cQuery += "FROM "+cTabFP "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "SFP", .T., .T.)


While SFP->(!EOF())
cStr:=""
	IF SFP->FP_ESPECIE== '1'
		cStr:="NF"
	EndIf	
	
	IF SFP->FP_ESPECIE== '2'
		cStr:="NCI"
	EndIf	
	
	IF SFP->FP_ESPECIE== '3'
		cStr:="NDI"
	EndIf	
	
	IF SFP->FP_ESPECIE== '4'
		cStr:="NCC"
	EndIf	
	
	IF SFP->FP_ESPECIE== '5'
		cStr:="NDC"
	EndIf	
	
	If lFirst	
		cEspecie+= cStr+"'"
	Else
		cEspecie+= ","+"'"+cStr+"'"	
    EndIf
    lFirst	:= .F.
SFP->(dbSkip())
End
cEspecie:= Substr(cEspecie,1,Len(cEspecie)-1)
SFP->(dbCloseArea())

If "MSSQL"$Upper(TcGetDb())
	
	If cParametro == "I"
	
		*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		*³Monta a query geral  	   ³
		*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Begin Report Query oSection
	    BeginSQL Alias cAlias

		SELECT 	F1_FILIAL,
			SUBSTRING(F1_DOC,1,4) CENTRO_EMISSOR,
			F1_SERIE,
			F1_LOJA,
			F1_ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTRING(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTRING(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF1% SF1
			INNER JOIN %table:SFP% SFP ON F1_FILIAL = FP_FILUSO
			AND FP_SERIE = F1_SERIE 
			AND F1_ESPECIE IN ( %Exp:cEspecie% )
			AND SUBSTRING(F1_DOC,5,8) BETWEEN SUBSTRING(FP_NUMINI,5,8) AND SUBSTRING(FP_NUMFIM,5,8)   	// NUMERO INICIAL / FINAL
			AND SFP.%NotDel%
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F1_ESPECIE 
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		   	AND SUBSTRING(F1_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%  	// CENTRO EMISSOR 
			AND F1_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F1_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F1_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF1.%NotDel%
		UNION ALL
		SELECT 	F2_FILIAL,
			SUBSTRING(F2_DOC,1,4) CENTRO_EMISSOR,
			F2_SERIE,
			F2_LOJA,
			F2_ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTRING(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTRING(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF2% SF2
			INNER JOIN %table:SFP% SFP ON F2_FILIAL = FP_FILUSO
			AND FP_SERIE = F2_SERIE 
			AND F2_ESPECIE IN ( %Exp:cEspecie% )
			AND SUBSTRING(F2_DOC,5,8) BETWEEN SUBSTRING(FP_NUMINI,5,8) AND SUBSTRING(FP_NUMFIM,5,8)	// NUMERO INICIAL / FINAL 
			AND SFP.%NotDel%
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F2_ESPECIE    
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
			AND SUBSTRING(F2_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 	// CENTRO EMISSOR
			AND F2_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F2_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F2_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF2.%NotDel% 	
		ORDER BY F1_FILIAL, CENTRO_EMISSOR, F1_SERIE, F1_ESPECIE        
	
	    EndSql
	End Report Query oSection
	oSection:Print()
	(cAlias)->(dBCloseArea())

	ElseiF cParametro == "M"

	oReport:Section(1):Cell("F1_ESPECIE" ):Disable()
	Begin Report Query oSection
	    BeginSQL Alias cAlias

		SELECT 	F1_FILIAL,
			SUBSTRING(F1_DOC,1,4) CENTRO_EMISSOR,
			F1_SERIE,
			F1_LOJA,
			F1_ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTRING(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTRING(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF1% SF1
			INNER JOIN %table:SFP% SFP 
			ON F1_FILIAL = FP_FILUSO
			AND FP_SERIE = F1_SERIE 
	        AND F1_ESPECIE IN (%Exp:cEspecie%)
			AND SUBSTRING(F1_DOC,5,8) BETWEEN SUBSTRING(FP_NUMINI,5,8) AND SUBSTRING(FP_NUMFIM,5,8)   	// NUMERO INICIAL / FINAL
			AND SFP.%NotDel%	
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F1_ESPECIE 
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		   	AND SUBSTRING(F1_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%  	// CENTRO EMISSOR 
			AND F1_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F1_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F1_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF1.%NotDel%
		UNION ALL
		SELECT 	F2_FILIAL,
			SUBSTRING(F2_DOC,1,4) CENTRO_EMISSOR,
			F2_SERIE,
			F2_LOJA,
			F2_ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTRING(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTRING(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF2% SF2
			INNER JOIN %table:SFP% SFP 
			ON F2_FILIAL = FP_FILUSO
			AND FP_SERIE = F2_SERIE 
			AND F2_ESPECIE IN (%Exp:cEspecie%)
			AND SUBSTRING(F2_DOC,5,8) BETWEEN SUBSTRING(FP_NUMINI,5,8) AND SUBSTRING(FP_NUMFIM,5,8)	// NUMERO INICIAL / FINAL 
			AND SFP.%NotDel%	
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F2_ESPECIE    
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
			AND SUBSTRING(F2_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 	// CENTRO EMISSOR
			AND F2_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F2_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F2_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF2.%NotDel%	
		ORDER BY F1_FILIAL, CENTRO_EMISSOR, F1_SERIE, F1_ESPECIE        
	
	    EndSql
	End Report Query oSection
	oSection:Print()
    EndIf
Else
	If cParametro == "I"
	
		*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		*³Monta a query geral  	   ³
		*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Begin Report Query oSection
	    BeginSQL Alias cAlias

		SELECT 	F1_FILIAL FILIAL,
			SUBSTR(F1_DOC,1,4) CENTRO_EMISSOR,
			F1_SERIE SERIE,
			F1_LOJA LOJA,
			F1_ESPECIE ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTR(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTR(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF1% SF1
			INNER JOIN %table:SFP% SFP ON F1_FILIAL = FP_FILUSO
			AND FP_SERIE = F1_SERIE 
			AND F1_ESPECIE IN ( %Exp:cEspecie% )
			AND SUBSTR(F1_DOC,5,8) BETWEEN SUBSTR(FP_NUMINI,5,8) AND SUBSTR(FP_NUMFIM,5,8)   	// NUMERO INICIAL / FINAL
			AND SFP.%NotDel%
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F1_ESPECIE 
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		   	AND SUBSTR(F1_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%  	// CENTRO EMISSOR 
			AND F1_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F1_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F1_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF1.%NotDel%
		UNION ALL
		SELECT 	F2_FILIAL FILIAL,
			SUBSTR(F2_DOC,1,4) CENTRO_EMISSOR,
			F2_SERIE SERIE,
			F2_LOJA LOJA,
			F2_ESPECIE ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTR(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTR(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF2% SF2
			INNER JOIN %table:SFP% SFP ON F2_FILIAL = FP_FILUSO
			AND FP_SERIE = F2_SERIE 
			AND F2_ESPECIE IN ( %Exp:cEspecie% )
			AND SUBSTR(F2_DOC,5,8) BETWEEN SUBSTR(FP_NUMINI,5,8) AND SUBSTR(FP_NUMFIM,5,8)	// NUMERO INICIAL / FINAL 
			AND SFP.%NotDel%
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F2_ESPECIE    
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
			AND SUBSTR(F2_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 	// CENTRO EMISSOR
			AND F2_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F2_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F2_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF2.%NotDel% 	
		ORDER BY FILIAL, SERIE, ESPECIE        
	
	    EndSql
	End Report Query oSection
	oSection:Print()
	(cAlias)->(dBCloseArea())

	ElseiF cParametro == "M"

	oReport:Section(1):Cell("F1_ESPECIE" ):Disable()
	Begin Report Query oSection
	    BeginSQL Alias cAlias

		SELECT 	F1_FILIAL FILIAL,
			SUBSTR(F1_DOC,1,4) CENTRO_EMISSOR,
			F1_SERIE SERIE,
			F1_LOJA LOJA,
			F1_ESPECIE ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTR(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTR(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF1% SF1
			INNER JOIN %table:SFP% SFP 
			ON F1_FILIAL = FP_FILUSO
			AND FP_SERIE = F1_SERIE 
	        AND F1_ESPECIE IN (%Exp:cEspecie%)
			AND SUBSTR(F1_DOC,5,8) BETWEEN SUBSTR(FP_NUMINI,5,8) AND SUBSTR(FP_NUMFIM,5,8)   	// NUMERO INICIAL / FINAL
			AND SFP.%NotDel%	
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F1_ESPECIE 
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		   	AND SUBSTR(F1_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%  	// CENTRO EMISSOR 
			AND F1_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F1_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F1_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF1.%NotDel%
		UNION ALL
		SELECT 	F2_FILIAL FILIAL,
			SUBSTR(F2_DOC,1,4) CENTRO_EMISSOR,
			F2_SERIE SERIE,
			F2_LOJA LOJA,
			F2_ESPECIE ESPECIE,
			X5_DESCSPA Descripcion,
			SUBSTR(FP_NUMINI,5,8) FP_NUMINI,
			SUBSTR(FP_NUMFIM,5,8) FP_NUMFIM,
			FP_CAI,
			FP_DTAVAL 
		FROM %table:SF2% SF2
			INNER JOIN %table:SFP% SFP 
			ON F2_FILIAL = FP_FILUSO
			AND FP_SERIE = F2_SERIE 
			AND F2_ESPECIE IN (%Exp:cEspecie%)
			AND SUBSTR(F2_DOC,5,8) BETWEEN SUBSTR(FP_NUMINI,5,8) AND SUBSTR(FP_NUMFIM,5,8)	// NUMERO INICIAL / FINAL 
			AND SFP.%NotDel%	
			INNER JOIN %table:SX5% SX5 ON X5_FILIAL = FP_FILIAL 
			AND X5_TABELA = '05' 
			AND X5_CHAVE = F2_ESPECIE    
		WHERE FP_DTAVAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
			AND SUBSTR(F2_DOC,1,4) BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% 	// CENTRO EMISSOR
			AND F2_SERIE BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% 
			AND F2_ESPECIE BETWEEN  %Exp:mv_par07% AND %Exp:mv_par08% 
			AND F2_FILIAL BETWEEN  %Exp:mv_par09% AND %Exp:mv_par10%
			AND SF2.%NotDel%	
		ORDER BY FILIAL, SERIE, ESPECIE        
	
	    EndSql
	End Report Query oSection
	oSection:Print()
    EndIf
EndIf
Return		
        
