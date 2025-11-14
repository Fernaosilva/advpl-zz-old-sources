#INCLUDE "TURR005.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "REPORT.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURR005()

RELATORIO DE PREVISÃO DE FATURAMENTO - SIGATUR

@sample 	TURR005()
@return                             
@author  	Fernando Amorim(Cafu)
@since   	20/04/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURR005()

Local oReport := Nil

oReport := ReportDef()
oReport:PrintDialog()

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ReportDef()

RELATORIO DE PREVISÃO DE FATURAMENTO  - SIGATUR

@sample 	TURR005()
@return                             
@author  	Fernando Amorim(Cafu)
@since   	20/04/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ReportDef()

Local cAlias1 := GetNextAlias()
Local cPerg	  := "TURR005"
Local oReport
Local oSection1
Local oSection2

If !TRepInUse() 
  Return()
EndIf 

Pergunte(cPerg, .F.)

oReport := TReport():New(cPerg,STR0001,cPerg,{|oReport| PrintReport(oReport,cAlias1)}) //"Previsão de Faturamento"

oReport:HideHeader()
oReport:lParamPage := .F.
oReport:SetLandscape()
oReport:SetDevice(4)
oReport:SetTotalInLine(.F.)


oSection1 := TRSection():New(oReport,,)


TRCell():New(oSection1, "FILIAL"		, cAlias1, STR0002					, PesqPict("G4C", "G4C_CODIGO")		,	11)	    //"FILIAL"
TRCell():New(oSection1, "RV" 			, cAlias1, STR0003 					, PesqPict("G4C", "G4C_CODIGO" )	,	13)		// "RV"
TRCell():New(oSection1, "ITEM" 			, cAlias1, STR0004 					, PesqPict("G4C", "G4C_CODIGO" )	,	06)		//"ITEM"
TRCell():New(oSection1, "SEQ" 			, cAlias1, STR0005 					, PesqPict("G4C", "G4C_CODIGO" )	,	04)		//"SEQ"
TRCell():New(oSection1, "SEG" 			, cAlias1, STR0017					, PesqPict("G4C", "G4C_CODIGO" )	,	15)		//"SEGMENTO"
TRCell():New(oSection1, "INCLUSAO" 	, cAlias1, STR0006					, PesqPict("G4C", "G4C_CODIGO" )	,	15)		//"INCLUSÃO"
TRCell():New(oSection1, "COD_CLIENTE" 	, cAlias1, STR0007 					, PesqPict("G4C", "G4C_CODIGO" )	,	15)		//"COD_CLIENTE"
TRCell():New(oSection1, "LOJA_CLIENTE"	, cAlias1, STR0008					, PesqPict("G4C", "G4C_CODIGO" )	,	15)		//"LOJA_CLIENTE"
TRCell():New(oSection1, "CLIENTE"	 	, cAlias1, STR0009   				, PesqPict("SA1", "A1_NOME" )		,	50)		//"NOME_CLIENTE"
TRCell():New(oSection1, "GRUPO_PROD"  	, cAlias1, STR0010					, PesqPict("G4C", "G4C_CODIGO" )	,	13)		//"GRUPO_PROD"
TRCell():New(oSection1, "DESCRICAO"  	, cAlias1, STR0011					, PesqPict("G4C", "G4C_CODIGO" )	,	20)		//"DESCRIÇÃO"
TRCell():New(oSection1, "MOEDA"   		, cAlias1, STR0018					, PesqPict("G4C", "G4C_CODIGO" )  	,	10)		//"MOEDA"
TRCell():New(oSection1, "VALOR"   		, cAlias1, STR0012					, PesqPict("G4C", "G4C_CODIGO" )  	,	15)		//"VALOR"
TRCell():New(oSection1, "TIPO"   		, cAlias1, STR0025					, PesqPict("G4C", "G4C_CODIGO" )  	,	10)		//"TIPO"
TRCell():New(oSection1, "LIB_FAT"		, cAlias1, STR0013					, PesqPict("G4C", "G4C_CODIGO")		,	15)		//"LIB_FAT"
TRCell():New(oSection1, "FATURAMENTO"	, cAlias1, STR0014					, PesqPict("G4C", "G4C_CODIGO")		,	15)		//"FATURAMENTO"
TRCell():New(oSection1, "PREV_FAT" 	, cAlias1, STR0015					, PesqPict("G4C", "G4C_CODIGO" )  	, 	15)		//"PREV_FAT"
TRCell():New(oSection1, "DIA_SEM" 		, cAlias1, STR0016					, PesqPict("G4C", "G4C_CODIGO" )  	, 	10)		//"DIA_SEM"
TRCell():New(oSection1, "STATUS" 		, cAlias1, STR0019					, PesqPict("G4C", "G4C_CODIGO" )  	, 	20)		//"STATUS"

oSection1:SetTotalInLine(.F.) 
oSection1:SetHeaderPage(.F.)
oSection1:SetHeaderSection(.F.)
oSection1:SetHeaderBreak(.F.)


oSection2 := TRSection():New(oReport,,)
TRCell():New(oSection2, "G4C_FILIAL"	, cAlias1, STR0002			, PesqPict("G4C", "G4C_CODIGO")		,	11)	
TRCell():New(oSection2, "G4C_NUMID" 	, cAlias1, STR0003			, PesqPict("G4C", "G4C_NUMID" )		,	13)
TRCell():New(oSection2, "G4C_IDITEM" 	, cAlias1, STR0004			, PesqPict("G4C", "G4C_IDITEM" )	,	06)	
TRCell():New(oSection2, "G4C_NUMSEQ" 	, cAlias1, STR0005			, PesqPict("G4C", "G4C_NUMSEQ" )	,	04)	
TRCell():New(oSection2, "G4C_SEGNEG" 	, cAlias1, STR0017			, PesqPict("G4C", "G4C_CODIGO" )	,	15)
TRCell():New(oSection2, "G4C_EMISS" 	, cAlias1, STR0006			, PesqPict("G4C", "G4C_DTLIB" )		,	15)	
TRCell():New(oSection2, "G4C_CODIGO" 	, cAlias1, STR0007			, PesqPict("G4C", "G4C_CODIGO" )	,	15)	
TRCell():New(oSection2, "G4C_LOJA" 	, cAlias1, STR0008			, PesqPict("G4C", "G4C_LOJA" )		,	15)	
TRCell():New(oSection2, "A1_NOME"	 	, cAlias1, STR0009		  	, PesqPict("SA1", "A1_NOME" )		,	50)
TRCell():New(oSection2, "G4C_GRPPRD"  	, cAlias1, STR0010			, PesqPict("G4C", "G4C_GRPPRD" )	,	13)	
TRCell():New(oSection2, "G3Q_DESGRP"  	, cAlias1, STR0011			, PesqPict("G3Q", "G3Q_DESGRP" )	,	20)	
TRCell():New(oSection2, "G5T_SIMBOL"  	, cAlias1, STR0018			, PesqPict("G5T", "G5T_SIMBOL" )	,	07)
TRCell():New(oSection2, "G4C_VALOR"   	, cAlias1, STR0012			, PesqPict("G4C", "G4C_VALOR" )  	,	15)
TRCell():New(oSection2, "G4C_TIPO"   	, cAlias1, STR0025			, PesqPict("G4C", "G4C_CODIGO" )  	,	10)	
TRCell():New(oSection2, "G4C_DTLIB"	, cAlias1, STR0013			, PesqPict("G4C", "G4C_DTLIB")		,	15)	
TRCell():New(oSection2, "FATURAMENTO"	, cAlias1, STR0014			, PesqPict("G4C", "G4C_DTLIB")		,	15)
TRCell():New(oSection2, "PREV_FAT" 	, cAlias1, STR0015			, PesqPict("G4C", "G4C_DTLIB" )  	, 	15)	
TRCell():New(oSection2, "DIA_SEM" 		, cAlias1, STR0016			, PesqPict("G4C", "G4C_CODIGO" )  	, 	10)
TRCell():New(oSection2, "STATUS" 		, cAlias1, STR0019			, PesqPict("G4C", "G4C_CODIGO" )  	, 	20)		

oSection2:SetTotalInLine(.F.) 
oSection2:SetHeaderPage(.F.)
oSection2:SetHeaderSection(.F.)
oSection2:SetHeaderBreak(.F.)

Return oReport

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport()

RELATORIO DE PREVISÃO DE FATURAMENTO - SIGATUR

@sample 	TURR005()
@return                             
@author  	Fernando Amorim(Cafu)
@since   	20/04/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function PrintReport(oReport,cAlias1)

Local oPrint    := Nil 
Local oFont16N  := Nil
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local cCliFor	  := '1'	      
Local cWhere 	  := " " 
Local nLin		  := 0
Local dDtPrev   := cTod("  /  /  ") // data prevista para faturamento
Local aDtprev	  := {cTod("  /  /  "),''}
Local cChPrev	  := " "
Local cExpSA1	:= cExpFil('SA1')
Local cExpG64	:= cExpFil('G64',,'G3Q')
Local cExpG5T	:= cExpFil('G5T')

If MV_PAR13 = 1 
	cWhere += " G4C.G4C_STATUS = '3' AND "
ElseIf MV_PAR13 = 2
	cWhere += " G4C.G4C_STATUS = '4' AND "

Else
	cWhere += " (G4C.G4C_STATUS = '3' OR G4C.G4C_STATUS = '4') AND "
  
Endif
cWhere +=	" G4C.G4C_CONINU = ' ' AND " 
cWhere += "(G4C.G4C_TIPO IN ('1','2') OR (G4C.G4C_TIPO = '3' AND G4C.G4C_CLASS = 'V01') OR G4C.G4C_IFPRIN <> ' ' ) AND "
cWhere		:= '%'+ cWhere +'%' 

#IFDEF TOP
	
	
	BeginSql alias cAlias1
		SELECT TMP2.*,TMP.G64_CODIGO,TMP.G64_ITEM,TMP.G64_TPFECH FROM (
			SELECT G4C.R_E_C_N_O_, G4C_IDIF, G4C.G4C_FILIAL,G4C.G4C_NUMID,G4C.G4C_IDITEM,G4C.G4C_NUMSEQ,G4C.G4C_SEGNEG,
				G4C.G4C_EMISS,G4C.G4C_CODIGO,G4C.G4C_LOJA,G4C.G4C_GRPPRD,G4C.G4C_VALOR,G4C.G4C_DTLIB,G4C.G4C_PAGREC,G4C.G4C_TIPO,
				G4C.G4C_FILFAT,G4C.G4C_NUMFAT,G4C.G4C_PREFIX,G3Q_DESGRP,G3Q_CLICMP,SA1.A1_NOME,G5T.G5T_SIMBOL,G84_EMISS, G64_CODIGO, G64_ITEM,G64_TPFECH
 			FROM %table:G4C% G4C
			    	INNER JOIN
					%table:G3Q% G3Q 
                  ON G4C_FILIAL = G3Q_FILIAL 
                     AND G4C_NUMID = G3Q_NUMID 
						AND G4C_IDITEM = G3Q_IDITEM 
						AND G4C_NUMSEQ = G3Q_NUMSEQ
						AND G4C_CONINU = G3Q_CONINU
						AND G4C_CONORI = G3Q_CONORI
                     AND G3Q.%notDel%						
					 INNER JOIN %table:G64% G64
					 ON %Exp:cExpG64%
					 	G64_CODIGO = G3Q_CLICMP
						AND G64_APLICA = '1' 
						AND G64_RELGRP = '2' 
						AND G64.%notDel%
					 INNER JOIN  %table:SA1% SA1 
					 ON %Exp:cExpSA1% 
					 	G4C.G4C_CODIGO = SA1.A1_COD
						AND G4C.G4C_LOJA = SA1.A1_LOJA 
					 	AND SA1.%notDel%
 					 	INNER JOIN  %table:G5T% G5T 
 					 ON %Exp:cExpG5T%
 					 	G4C.G4C_MOEDA = G5T.G5T_CODIGO
 					 	AND G5T.%notDel%	
 					 LEFT JOIN %table:G84% G84 
 					 ON G4C_FILFAT = G84.G84_FILIAL
   						AND G4C_PREFIX = G84.G84_PREFIX
   						AND G4C_NUMFAT = G84.G84_NUMFAT
   						AND G84.%notDel%	
  						AND G84.G84_STATUS = '1'		
					WHERE 	G4C.G4C_CLIFOR = %Exp:cClifor%  AND
							G4C.G4C_NUMID 	BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
							G4C.G4C_IDITEM 	BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04% AND
							G4C.G4C_CODIGO 	BETWEEN %Exp:MV_PAR05% AND %Exp:MV_PAR07% AND
							G4C.G4C_LOJA   	BETWEEN %Exp:MV_PAR06% AND %Exp:MV_PAR08% AND
							G4C.G4C_DTLIB   	BETWEEN %Exp:dtos(MV_PAR09)% AND %Exp:Dtos(MV_PAR10)% AND
							G4C.G4C_GRPPRD   	BETWEEN %Exp:MV_PAR11% AND %Exp:MV_PAR12% AND
							%Exp:cWhere%
							G4C.%notDel%
			UNION						
			SELECT G4C.R_E_C_N_O_, G4C_IDIF, G4C.G4C_FILIAL,G4C.G4C_NUMID,G4C.G4C_IDITEM,G4C.G4C_NUMSEQ,G4C.G4C_SEGNEG,
				G4C.G4C_EMISS,G4C.G4C_CODIGO,G4C.G4C_LOJA,G4C.G4C_GRPPRD,G4C.G4C_VALOR,G4C.G4C_DTLIB,G4C.G4C_PAGREC,G4C.G4C_TIPO,
				G4C.G4C_FILFAT,G4C.G4C_NUMFAT,G4C.G4C_PREFIX,G3Q_DESGRP,G3Q_CLICMP,SA1.A1_NOME,G5T.G5T_SIMBOL, G84_EMISS,G64_CODIGO, G64_ITEM, G64_TPFECH
 			FROM %table:G4C% G4C
			    	INNER JOIN
					%table:G3Q% G3Q 
                  ON G4C_FILIAL = G3Q_FILIAL 
                     AND G4C_NUMID = G3Q_NUMID 
						AND G4C_IDITEM = G3Q_IDITEM 
						AND G4C_NUMSEQ = G3Q_NUMSEQ
						AND G4C_CONINU = G3Q_CONINU
						AND G4C_CONORI = G3Q_CONORI
                     AND G3Q.%notDel%						
					 INNER JOIN %table:G64% G64
					 ON %Exp:cExpG64%
					 	G64_CODIGO = G3Q_CLICMP
						AND G64_APLICA = '1' 
						AND G64_RELGRP = '1' 
						AND G64.%notDel%
					 INNER JOIN %table:G68% G68 
			 		 ON G68.G68_FILIAL = G64_FILIAL 
			  			AND G68.G68_CODIGO = G64_CODIGO 
			  			AND G68.G68_ITEM = G64_ITEM 
			  			AND G68.G68_CODGRP = G4C_GRPPRD
			  			AND G68.D_E_L_E_T_ = ' '
					 INNER JOIN  %table:SA1% SA1 
					 ON %Exp:cExpSA1%
					 	G4C.G4C_CODIGO = SA1.A1_COD
						AND G4C.G4C_LOJA = SA1.A1_LOJA 
					 	AND SA1.%notDel%
 					 INNER JOIN  %table:G5T% G5T 
 					 ON %Exp:cExpG5T%
 					 	G4C.G4C_MOEDA = G5T.G5T_CODIGO
 					 	AND G5T.%notDel%	
 					 LEFT JOIN %table:G84% G84 
 					 ON G4C_FILFAT = G84.G84_FILIAL
   						AND G4C_PREFIX = G84.G84_PREFIX
   						AND G4C_NUMFAT = G84.G84_NUMFAT
   						AND G84.%notDel%	
  						AND G84.G84_STATUS = '1'		
					WHERE 	G4C.G4C_CLIFOR = %Exp:cClifor%  AND
							G4C.G4C_NUMID 	BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
							G4C.G4C_IDITEM 	BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04% AND
							G4C.G4C_CODIGO 	BETWEEN %Exp:MV_PAR05% AND %Exp:MV_PAR07% AND
							G4C.G4C_LOJA   	BETWEEN %Exp:MV_PAR06% AND %Exp:MV_PAR08% AND
							G4C.G4C_DTLIB   	BETWEEN %Exp:dtos(MV_PAR09)% AND %Exp:Dtos(MV_PAR10)% AND
							G4C.G4C_GRPPRD   	BETWEEN %Exp:MV_PAR11% AND %Exp:MV_PAR12% AND
							%Exp:cWhere%
							G4C.%notDel%
			)TMP RIGHT JOIN (
				SELECT G4C.R_E_C_N_O_, G4C_IDIF, G4C.G4C_FILIAL,G4C.G4C_NUMID,G4C.G4C_IDITEM,G4C.G4C_NUMSEQ,G4C.G4C_SEGNEG,
					G4C.G4C_EMISS,G4C.G4C_CODIGO,G4C.G4C_LOJA,G4C.G4C_GRPPRD,G4C.G4C_VALOR,G4C.G4C_DTLIB,G4C.G4C_PAGREC,G4C.G4C_TIPO,
					G4C.G4C_FILFAT,G4C.G4C_NUMFAT,G4C.G4C_PREFIX,G3Q_DESGRP,G3Q_CLICMP,SA1.A1_NOME,G5T.G5T_SIMBOL,G84_EMISS
	 			FROM %table:G4C% G4C
				    	INNER JOIN
						%table:G3Q% G3Q 
	                  ON G4C_FILIAL = G3Q_FILIAL 
	                     AND G4C_NUMID = G3Q_NUMID 
							AND G4C_IDITEM = G3Q_IDITEM 
							AND G4C_NUMSEQ = G3Q_NUMSEQ
							AND G4C_CONINU = G3Q_CONINU
							AND G4C_CONORI = G3Q_CONORI
	                     AND G3Q.%notDel%						
						 INNER JOIN  %table:SA1% SA1 
						 ON %Exp:cExpSA1% 
						 	G4C.G4C_CODIGO = SA1.A1_COD
							AND G4C.G4C_LOJA = SA1.A1_LOJA 
						 	AND SA1.%notDel%
	 					 INNER JOIN  %table:G5T% G5T 
	 					 ON %Exp:cExpG5T%
	 					 	G4C.G4C_MOEDA = G5T.G5T_CODIGO
	 					 	AND G5T.%notDel%	
	 					 LEFT JOIN %table:G84% G84 
 					 	 ON G4C_FILFAT = G84.G84_FILIAL
   							AND G4C_PREFIX = G84.G84_PREFIX
   							AND G4C_NUMFAT = G84.G84_NUMFAT
   							AND G84.%notDel%	
  							AND G84.G84_STATUS = '1'		
						WHERE 	G4C.G4C_CLIFOR = %Exp:cClifor%  AND
								G4C.G4C_NUMID 	BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02% AND
								G4C.G4C_IDITEM 	BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04% AND
								G4C.G4C_CODIGO 	BETWEEN %Exp:MV_PAR05% AND %Exp:MV_PAR07% AND
								G4C.G4C_LOJA   	BETWEEN %Exp:MV_PAR06% AND %Exp:MV_PAR08% AND
								G4C.G4C_DTLIB   	BETWEEN %Exp:dtos(MV_PAR09)% AND %Exp:Dtos(MV_PAR10)% AND
								G4C.G4C_GRPPRD   	BETWEEN %Exp:MV_PAR11% AND %Exp:MV_PAR12% AND
								%Exp:cWhere%
								G4C.%notDel%
				) TMP2 ON 	 
					TMP.G4C_FILIAL = TMP2.G4C_FILIAL AND 
					TMP.G4C_IDIF = TMP2.G4C_IDIF
		ORDER BY TMP2.G4C_FILIAL, TMP2.G4C_DTLIB,TMP2.G3Q_CLICMP,TMP2.G4C_GRPPRD, TMP2.G4C_NUMID
		
	EndSql
	
	(cAlias1)->(dbGoTop())
	
	oReport:SetMeter((cAlias1)->(LastRec()))	
	
	While !(cAlias1)->(Eof())
		nLin++
		
		
		oReport:IncMeter()

		If oReport:Cancel()
			Exit
		EndIf
		
		//primeira 
			If nLin == 1
				oSection1:Init()
				oSection1:Cell('FILIAL'			):SetValue(STR0002)
				oSection1:Cell('RV'				):SetValue(STR0003)
				oSection1:Cell('ITEM'			):SetValue(STR0004)
				oSection1:Cell('SEQ'				):SetValue(STR0005)
				oSection1:Cell('SEG'				):SetValue(STR0017)
				oSection1:Cell('INCLUSAO'		):SetValue(STR0006)
				oSection1:Cell('COD_CLIENTE'	):SetValue(STR0007)
				oSection1:Cell('LOJA_CLIENTE'	):SetValue(STR0008)
				oSection1:Cell('CLIENTE'			):SetValue(STR0009)	
				oSection1:Cell('GRUPO_PROD'		):SetValue(STR0010)
				oSection1:Cell('DESCRICAO'		):SetValue(STR0011)
				oSection1:Cell('MOEDA'			):SetValue(STR0018)
				oSection1:Cell("VALOR"  			):SetValue(STR0012)
				oSection1:Cell("TIPO"  			):SetValue(STR0025)
				oSection1:Cell("LIB_FAT"			):SetValue(STR0013)
				oSection1:Cell("FATURAMENTO"	):SetValue(STR0014)
				oSection1:Cell("PREV_FAT" 		):SetValue(STR0015)
				oSection1:Cell("DIA_SEM"			):SetValue(STR0016)	
				oSection1:Cell("STATUS"			):SetValue(STR0019)
				
				oSection1:Printline()
				oSection1:Finish()
				oReport:ThinLine()
				oSection2:Init()
				
			Endif
			If !Empty((cAlias1)->G64_CODIGO)
				If cChPrev <> alltrim((cAlias1)->G4C_DTLIB+(cAlias1)->G3Q_CLICMP+(cAlias1)->G4C_GRPPRD)
					aDtprev := BuscPrev( (cAlias1)->G64_CODIGO,(cAlias1)->G64_ITEM, StoD((cAlias1)->G4C_DTLIB),(cAlias1)->G64_TPFECH,@aDtprev)
					cChPrev := alltrim((cAlias1)->G4C_DTLIB+(cAlias1)->G3Q_CLICMP+(cAlias1)->G4C_GRPPRD)
				Endif
			Else
				aDtprev	:= {cTod("  /  /  "),''}
				cChPrev 	:= " "
			Endif
			oSection2:Cell("G4C_FILIAL"	):SetValue((cAlias1)->G4C_FILIAL)
			oSection2:Cell("G4C_NUMID" 	):SetValue((cAlias1)->G4C_NUMID)
			oSection2:Cell("G4C_IDITEM"	):SetValue((cAlias1)->G4C_IDITEM)
			oSection2:Cell("G4C_NUMSEQ"	):SetValue((cAlias1)->G4C_NUMSEQ)
			oSection2:Cell("G4C_SEGNEG"	):SetValue(If((cAlias1)->G4C_SEGNEG == '1',STR0020,If((cAlias1)->G4C_SEGNEG == '2',STR0021,STR0022)))  // "CORPORATIVO"##"EVENTO"##"LAZER"
			oSection2:Cell("G4C_EMISS"	):SetValue(STOD((cAlias1)->G4C_EMISS))
			oSection2:Cell("G4C_CODIGO"	):SetValue((cAlias1)->G4C_CODIGO)
			oSection2:Cell("G4C_LOJA"	):SetValue((cAlias1)->G4C_LOJA)
			oSection2:Cell("A1_NOME"		):SetValue((cAlias1)->A1_NOME)	
			oSection2:Cell("G4C_GRPPRD" ):SetValue((cAlias1)->G4C_GRPPRD)
			oSection2:Cell("G3Q_DESGRP" ):SetValue((cAlias1)->G3Q_DESGRP)
			oSection2:Cell("G5T_SIMBOL" ):SetValue((cAlias1)->G5T_SIMBOL)
			oSection2:Cell("G4C_VALOR"  ):SetValue(iF ((cAlias1)->G4C_PAGREC =='2',(cAlias1)->G4C_VALOR, ((cAlias1)->G4C_VALOR * -1 ) ) )
			oSection2:Cell("G4C_TIPO" 	):SetValue(iF ((cAlias1)->G4C_TIPO =='1',STR0026,If((cAlias1)->G4C_TIPO == '2',STR0027,If((cAlias1)->G4C_TIPO == '3',STR0028,STR0029))))  //"VENDA"###"REEMBOLSO"###"RECEITA"###"ABAT. RECEITA"
			oSection2:Cell("G4C_DTLIB"	):SetValue(StoD((cAlias1)->G4C_DTLIB))	
			oSection2:Cell("FATURAMENTO"):SetValue(If(!Empty((cAlias1)->G84_EMISS),STOD((cAlias1)->G84_EMISS),cTod("  /  /  ")))
			oSection2:Cell("PREV_FAT" 	):SetValue(aDtPrev[1])
			oSection2:Cell("DIA_SEM"		):SetValue(aDtPrev[2])
			oSection2:Cell("STATUS"		):SetValue(If(!Empty((cAlias1)->G84_EMISS),STR0023,STR0024))	 // "FATURADO" ##"LIBERADO P/ FAT."
			oSection2:Printline()
			
		

		
 		  
 		(cAlias1)->(dbSkip())
 	EndDo
 	oSection2:Finish()
  	oReport:EndPage() 
 	(cAlias1)->(dbCloseArea())
 	
#ENDIF

Return()




//------------------------------------------------------------------------------------------
/*/{Protheus.doc} BuscPrev()

Funcao para verificar a previsão pra o faturamento  

@sample 	BuscPrev( cCodig, cItem,dDtLib,cTpFh,aDtprev)
                 
@author  	Fernando Amorim(Cafu)
@since   	24/04/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function BuscPrev( cCodig,cItem, dDtLib,cTpFh,aDtprev)
Local dDtPrev 	:= cTod("  /  /  ") // data prevista para faturamento

Local nSomaD		:= 0
Local nDia			:= 0
Local cDiaS		:= ''
local lRet			:= .F.
aDtprev	  := {cTod("  /  /  "),''}
G65->(DbSetOrder(1))
If G65->(dbSeek(xFilial("G65")+cCodig+cItem))
	If cTpFh <> '2'
		While !lRet
			nSomaD++ 
			dDtPrev := DaySum(dDtlib,nSomaD)
			lRet := (Substr(G65->G65_DIAMES,Day(dDtPrev),1) == "S")
			// Verifica se UD esta marcada
			If !lRet .and. Substr(G65->G65_DIAMES,32,1) == "S"
				lRet := ( dDtPrev == LastDay(dDtPrev) )
			Endif
		
			If lRet
		 			 	
	 			cDiaS		:= DiaSemana(dDtPrev)
		 		aDtprev[1]	:= dDtPrev
		 		aDtprev[2]	:= cDiaS
		 		
			 
		 	Endif
		 	If nSomaD > 33
		 		lRet:= .T.
		 	Endif
		End
	Elseif cTpFh == '2'
		
		While !lRet
			nSomaD++
			dDtPrev 	:= DaySum(dDtlib, nSomaD)
			nDia 		:= If(Dow(dDtPrev)== 1,7,Dow(dDtPrev)-1)
			lRet 		:= ( Substr(G65->G65_DIASEM,nDia,1) == "S" )
		 	If lRet
		 		cDiaS		:= DiaSemana(dDtPrev)
		 		aDtprev[1]	:= dDtPrev
		 		aDtprev[2]	:= cDiaS
		 				 	
		 	Endif
		 	If nSomaD > 8
		 		lRet:= .T.
		 	Endif
		End
	Endif
Endif


Return aDtPrev


/*/{Protheus.doc} cExpFil
Retorna expressão para utilização na query de venda
@type function
@author osmar.junior
@since 27/04/2017
@version 1.0
@param cTabela, character, (Nome da tabela relacionada no Join)
@param cAliasTab, character, (Alias da tabela relacionada no Join, caso diferente do cTabela)
@param cTabBase, character, (Nome da tabela base do Join)
@return ${return}, ${return_description}
@example cExpFil('G4L','G4L1','G81')
@see (links_or_references)
/*/
Static Function cExpFil(cTabela,cAliasTab,cTabBase)
Local cCompE		:= FWModeAccess(cTabela,1)
Local cCompU		:= FWModeAccess(cTabela,2)
Local cCompF		:= FWModeAccess(cTabela,3)
Local nTam			:= FWSizeFilial()
Local cRet			:= '%%'

Default cAliasTab := cTabela
Default cTabBase := 'G4C'

If cCompE=='C' //Empresa Compartilhada
	nTam -= Len(FWSM0Layout(,1))                                                                                                          
EndIf

If cCompU=='C' //Unidade Compartilhada
	nTam -= Len(FWSM0Layout(,2))
EndIf

If cCompF=='C' //Filial Compartilhada
	nTam -= Len(FWSM0Layout(,3))
EndIf

If nTam > 0
	cRet := "%SUBSTRING("+cAliasTab+"."+PrefixoCpo(cTabela)+"_FILIAL,1,"+ALLTRIM(STR(nTam))+") = SUBSTRING("+cTabBase+"_FILIAL,1,"+ALLTRIM(STR(nTam))+") AND %"
EndIf

Return cRet
