#include "protheus.ch"
#include "report.ch"
#include "finr677.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR677     ºAutor  ³Lucas de Oliveiraº Data³  01/11/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatório de Prestação de Contas                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR677()
Local oReport
Local lTReport	:= TRepInUse()

Private nTtlAdia1 := 0
Private nTtlDesp1 := 0
Private nTtlReem1 := 0
Private nTtlAdia2 := 0
Private nTtlDesp2 := 0
Private nTtlReem2 := 0
Private nTtlAdia3 := 0
Private nTtlDesp3 := 0
Private nTtlReem3 := 0


If !lTReport
	Help("  ",1,"FINR677R4",,,1,0) //"Função disponível apenas para TReport, por favor atualizar ambiente e verificar parametro MV_TREPORT"
	Return
EndIf

oReport:= ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Lucas de Oliveira   º Data ³  01/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição de layout do relatório                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local cReport  	:= "FINR677"
Local cTitulo  	:=  STR0001 //"Relatório de Prestação de Contas"
Local cDescri  	:= ""
Local cAliasPC 	:= GetNextAlias()
Local cMoeda1	:= SuperGetMV("MV_MOEDA1",, STR0002)
Local cMoeda2	:= SuperGetMV("MV_MOEDA2",, STR0003)
Local cMoeda3	:= SuperGetMV("MV_MOEDA3",, STR0004)
Local oReport	:= nil
Local oFLF   	:= nil
Local oFLE		:= nil
Local oResM1	:= nil
Local oResM2	:= nil
Local oResM3	:= nil

DEFINE REPORT oReport NAME cReport TITLE cTitulo ACTION {|oReport| PrintReport(oReport,cAliasPC)} DESCRIPTION cDescri

DEFINE SECTION oFLF OF oReport TABLES "FLF","SE2","SA1","SA2" //"Cabeçalho - Prestação de Contas"

	oFLF:SetLineStyle()
	oFLF:SetCols(3) //"Quantidade de colunas"

	DEFINE CELL NAME "FLF_PRESTA"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_PRESTA")[1]
	DEFINE CELL NAME "E2_VENCREA"	OF oFLF ALIAS "SE2" SIZE (TamSX3("E2_VENCREA")[1]+2)
	DEFINE CELL NAME "FLF_CLIENT"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_CLIENT")[1]
	DEFINE CELL NAME "FLF_LOJA"		OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_LOJA")[1]
	DEFINE CELL NAME "A1_NOME"		OF oFLF ALIAS "SA1" SIZE TamSX3("A1_NOME")[1]
	DEFINE CELL NAME "FLF_CC"		OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_CC")[1]
	DEFINE CELL NAME "FLF_PARTIC"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_PARTIC")[1]
	DEFINE CELL NAME "A2_NOME"	 	OF oFLF ALIAS "SA2" SIZE TamSX3("A2_NOME")[1]
	DEFINE CELL NAME "A2_BANCO"		OF oFLF ALIAS "SA2" SIZE TamSX3("A2_BANCO")[1]
	DEFINE CELL NAME "A2_AGENCIA"	OF oFLF ALIAS "SA2" SIZE TamSX3("A2_AGENCIA")[1]
	DEFINE CELL NAME "A2_NUMCON"	OF oFLF ALIAS "SA2" SIZE TamSX3("A2_NUMCON")[1]
	DEFINE CELL NAME "FLF_FATCLI"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_FATCLI")[1]
	DEFINE CELL NAME "FLF_FATEMP"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_FATEMP")[1]
    DEFINE CELL NAME "FLF_DTINI"	OF oFLF ALIAS "FLF" SIZE (TamSX3("FLF_DTINI")[1]+2)
    DEFINE CELL NAME "FLF_DTFIM"	OF oFLF ALIAS "FLF" SIZE (TamSX3("FLF_DTFIM")[1]+2)
    DEFINE CELL NAME "FLF_OBCONF"	OF oFLF ALIAS "FLF" SIZE TamSX3("FLF_OBCONF")[1]

    oFLF:Cell('E2_VENCREA')	:SetCellBreak() // Quebra de linha
    oFLF:Cell('FLF_CC')		:SetCellBreak()
    oFLF:Cell('A2_NOME')	:SetCellBreak()
    oFLF:Cell('FLF_FATEMP')	:SetCellBreak()
    oFLF:Cell('FLF_DTFIM')	:SetCellBreak()
    oFLF:Cell('FLF_OBCONF')	:SetCellBreak()

    oFLF:OnPrintLine( {|| nTtlAdia1 := (cAliasPC)->FLF_TADIA1,; // Guarda os valores antes da impressão para poder utilizar nos resumos
						  nTtlDesp1 := (cAliasPC)->FLF_TDESP1,;
    					  nTtlReem1 := (cAliasPC)->FLF_TVLRE1,;
    					  nTtlAdia2 := (cAliasPC)->FLF_TADIA2,;
						  nTtlDesp2 := (cAliasPC)->FLF_TDESP2,;
    					  nTtlReem2 := (cAliasPC)->FLF_TVLRE2,;
    					  nTtlAdia3 := (cAliasPC)->FLF_TADIA3,;
						  nTtlDesp3 := (cAliasPC)->FLF_TDESP3,;
    					  nTtlReem3 := (cAliasPC)->FLF_TVLRE3} )

	DEFINE SECTION oFLE OF oFLF TABLES "FLE" //"Itens da Prestação de Contas"

   		DEFINE CELL NAME "FLE_ITEM"		OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_ITEM")[1]
   		DEFINE CELL NAME "FLE_DATA"  	OF oFLE ALIAS "FLE" SIZE (TamSX3("FLE_DATA")[1]+5)
   		DEFINE CELL NAME "FLE_DESPES"  	OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_DESPES")[1]
   		DEFINE CELL NAME "FLE_DETDES"  	OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_DETDES")[1]
   		DEFINE CELL NAME "FLE_QUANT"  	OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_QUANT")[1]
   		DEFINE CELL NAME "FLE_DESCON"  	OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_DESCON")[1]
   		DEFINE CELL NAME "FLE_TOTAL"  	OF oFLE ALIAS "FLE" SIZE TamSX3("FLE_TOTAL")[1]
		If cPaisLoc == "MEX"
			oReport:DisableOrientation()
			oReport:SetLandScape()
		
	   		DEFINE CELL NAME "FLE_UUID"  	OF oFLE ALIAS "FLE" SIZE 60
   			DEFINE CELL NAME "FLE_RFC"  	OF oFLE ALIAS "FLE" SIZE 20
		EndIf
   	   		
	DEFINE SECTION oResM1 OF oReport TABLE "FLF" //"Resumo baseado na moeda local (1)"

		oResM1:SetCols(5) //"Quantidade de colunas"

	   	DEFINE CELL NAME "RESMOED1" 	OF oResM1 SIZE 20 TITLE "Resumo em "+cMoeda1
		DEFINE CELL NAME "FLF_TADIA1"	OF oResM1 SIZE 20 BLOCK {|| nTtlAdia1}							//"Total dos Adiantamentos"
		DEFINE CELL NAME "FLF_TDESP1"	OF oResM1 SIZE 20 BLOCK {|| nTtlDesp1}							//"Total dos Gastos"
	    DEFINE CELL NAME "FLF_TVLRE1"	OF oResM1 SIZE 20 BLOCK {|| nTtlReem1}							//"Total do Reembolso"
	    DEFINE CELL NAME "NAOREEMB" 	OF oResM1 SIZE 20 BLOCK {|| nTtlReem1-nTtlAdia1 };				//"Total do Não Reembolso"
	 		   TITLE  STR0005; //"Não Reembolsável"
	    	   PICTURE PesqPict("FLF","FLF_TADIA1", 20);
	    	   HEADER ALIGN RIGHT



	DEFINE SECTION oResM2 OF oReport TABLE "FLF" //"Resumo baseado na moeda (2)"

		oResM2:SetCols(5) //"Quantidade de colunas"

	   	DEFINE CELL NAME "RESMOED2"		OF oResM2 SIZE 20 TITLE "Resumo em "+cMoeda2
		DEFINE CELL NAME "FLF_TADIA2"	OF oResM2 SIZE 20 BLOCK {|| nTtlAdia2}				//"Total dos Adiantamentos"
		DEFINE CELL NAME "FLF_TDESP2"	OF oResM2 SIZE 20 BLOCK {|| nTtlDesp2}				//"Total dos Gastos"
	    DEFINE CELL NAME "FLF_TVLRE2"	OF oResM2 SIZE 20 BLOCK {|| nTtlReem2}				//"Total do Reembolso"
		DEFINE CELL NAME "DIFERENCA2"   OF oResM2 SIZE 20 BLOCK {|| nTtlAdia2-nTtlReem2 };	//"Diferença"
			   TITLE STR0006; //"Diferença"
			   PICTURE PesqPict("FLF","FLF_TADIA2", 20);
			   HEADER ALIGN RIGHT



	DEFINE SECTION oResM3 OF oReport TABLES "FLF" //"Resumo baseado na moeda (3)"

		oResM3:SetCols(5) //"Quantidade de colunas"

	   	DEFINE CELL NAME "RESMOED3"		OF oResM3 SIZE 20 TITLE "Resumo em "+cMoeda3
		DEFINE CELL NAME "FLF_TADIA3"	OF oResM3 SIZE 20 BLOCK {|| nTtlAdia3}				//"Total dos Adiantamentos"
		DEFINE CELL NAME "FLF_TDESP3"	OF oResM3 SIZE 20 BLOCK {|| nTtlDesp3}				//"Total dos Gastos"
	    DEFINE CELL NAME "FLF_TVLRE3"	OF oResM3 SIZE 20 BLOCK {|| nTtlReem3}				//"Total do Reembolso"
		DEFINE CELL NAME "DIFERENCA3"   OF oResM3 SIZE 20 BLOCK {|| nTtlAdia3-nTtlReem3 };	//"Diferença"
			   TITLE STR0007; //"Diferença"
			   PICTURE PesqPict("FLF","FLF_TADIA3", 20);
			   HEADER ALIGN RIGHT


oFLF:SetAutoSize()
oFLE:SetAutoSize()
oResM1:SetAutoSize()
oResM2:SetAutoSize()
oResM3:SetAutoSize()

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Lucas de Oliveira   º Data ³  01/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Impressão de dados                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport,cAliasPC)
Local oFLF		:= oReport:Section(1)
Local oFLE		:= oReport:Section(1):Section(1)
Local oResM1	:= oReport:Section(2)
Local oResM2	:= oReport:Section(3)
Local oResM3	:= oReport:Section(4)

Local cFILIAL := FLF->FLF_FILIAL
Local cPRESTA := FLF->FLF_PRESTA
Local cPARTIC := FLF->FLF_PARTIC
Local cTIPO	  := FLF->FLF_TIPO


BEGIN REPORT QUERY oFLF
If cPaisLoc == "MEX
	BeginSql alias cAliasPC
		SELECT DISTINCT
		    FLF_FILIAL,
		    FLF_PRESTA,
		    FLF_CLIENT,
		    FLF_LOJA,
			FLF_CC,
			FLF_PARTIC,
			FLF_FATCLI,
			FLF_FATEMP,
	    	FLF_DTINI,
	    	FLF_DTFIM,
	    	FLF_OBCONF,
	    	FLF_TDESP1,
	    	FLF_TDESP2,
	    	FLF_TDESP3,
	    	FLF_TVLRE1,
	    	FLF_TVLRE2,
	    	FLF_TVLRE3,
	    	FLF_TADIA1,
	    	FLF_TADIA2,
	    	FLF_TADIA3,
	    	FLE_FILIAL,
	    	FLE_PRESTA,
	    	FLE_PARTIC,
			FLE_ITEM,
			FLE_DATA,
			FLE_DESPES,
	   		FLE_DETDES,
	   		FLE_QUANT,
	   		FLE_DESCON,
	   		FLE_TOTAL,
	   		FLE_VALREE,
	   		FLE_VALNRE,
	   		FLE_UUID, 
	   		FLE_RFC
	 
		FROM %table:FLF% FLF
	
			INNER JOIN %table:FLE% FLE  ON
		    FLF_FILIAL	= FLE_FILIAL AND
		    FLF_PRESTA	= FLE_PRESTA AND
		    FLF_PARTIC	= FLE_PARTIC
	
		    LEFT JOIN %table:FLD% FLD  ON
		    FLF_PARTIC	= FLD_PARTIC
	
		WHERE
			FLF_FILIAL	= %Exp:cFILIAL%	AND
			FLF_PRESTA	= %Exp:cPRESTA%	AND
			FLF_PARTIC	= %Exp:cPARTIC%	AND
			FLF_TIPO 	= %Exp:cTIPO%	AND
	 		FLF.%notDel%				AND
			FLE.%notDel%
	
	EndSql

Else
	BeginSql alias cAliasPC
		SELECT DISTINCT
		    FLF_FILIAL,
		    FLF_PRESTA,
		    FLF_CLIENT,
		    FLF_LOJA,
			FLF_CC,
			FLF_PARTIC,
			FLF_FATCLI,
			FLF_FATEMP,
	    	FLF_DTINI,
	    	FLF_DTFIM,
	    	FLF_OBCONF,
	    	FLF_TDESP1,
	    	FLF_TDESP2,
	    	FLF_TDESP3,
	    	FLF_TVLRE1,
	    	FLF_TVLRE2,
	    	FLF_TVLRE3,
	    	FLF_TADIA1,
	    	FLF_TADIA2,
	    	FLF_TADIA3,
	    	FLE_FILIAL,
	    	FLE_PRESTA,
	    	FLE_PARTIC,
			FLE_ITEM,
			FLE_DATA,
			FLE_DESPES,
	   		FLE_DETDES,
	   		FLE_QUANT,
	   		FLE_DESCON,
	   		FLE_TOTAL,
	   		FLE_VALREE,
	   		FLE_VALNRE
	 
		FROM %table:FLF% FLF
	
			INNER JOIN %table:FLE% FLE  ON
		    FLF_FILIAL	= FLE_FILIAL AND
		    FLF_PRESTA	= FLE_PRESTA AND
		    FLF_PARTIC	= FLE_PARTIC
	
		    LEFT JOIN %table:FLD% FLD  ON
		    FLF_PARTIC	= FLD_PARTIC
	
		WHERE
			FLF_FILIAL	= %Exp:cFILIAL%	AND
			FLF_PRESTA	= %Exp:cPRESTA%	AND
			FLF_PARTIC	= %Exp:cPARTIC%	AND
			FLF_TIPO 	= %Exp:cTIPO%	AND
	 		FLF.%notDel%				AND
			FLE.%notDel%
	
	EndSql
EndIf

END REPORT QUERY oFLF

oFLE:SetParentQuery()
oFLE:SetParentFilter({|cParam| (cAliasPC)->(FLE_FILIAL+FLE_PRESTA+FLE_PARTIC) == cParam},{|| (cAliasPC)->(FLF_FILIAL+FLF_PRESTA+FLF_PARTIC) })

TRPosition():New(oFLF, "SA2", 1, {|| xFilial("SA2") + (cAliasPC)->(FLF_CLIENT+FLF_LOJA) }) //A2_FILIAL+A2_COD+A2_LOJA 
TRPosition():New(oFLF, "SA1", 1, {|| xFilial("SA1") + (cAliasPC)->(FLF_CLIENT+FLF_LOJA) }) //A1_FILIAL+A1_COD+A1_LOJA 

oFLF:Print()

oResM1:init()
oResM1:PrintLine()
oResM1:finish()

oResM2:init()
oResM2:PrintLine()
oResM2:finish()

oResM3:init()
oResM3:PrintLine()
oResM3:finish()

Return
