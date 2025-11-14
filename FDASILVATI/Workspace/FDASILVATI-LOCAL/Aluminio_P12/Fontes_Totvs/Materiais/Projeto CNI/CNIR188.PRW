#include "protheus.ch"
#include "report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCNIR188   บAutor  ณFabricio Romera     บ Data ณ  09/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de avalia็ใo de fornecedores.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CNIR188()
Local oReport
Local oDBI
Local oDBI2
Local oDBJ1
Local oDBJ2

Local cTitulo := "Avalia็ใo de Fornecedores"

CriaSX1("CNIR188")
Pergunte("CNIR188",.F.)
cStatus := mv_par09

	DEFINE REPORT oReport NAME "CNIR188" TITLE cTitulo PARAMETER "CNIR188" ACTION {|oReport| PrintReport(oReport)}

		//FORNECEDOR
		DEFINE SECTION oDBI1 OF oReport TITLE "Sint้tico" TABLES "DBI" LEFT MARGIN 2
		
			DEFINE CELL NAME "DBI_FORNEC" 	OF oDBI1 ALIAS "DBI" TITLE "" SIZE 11 BLOCK {|| "Fornecedor:" } //Legenda Horizontal
			DEFINE CELL NAME "DBI_FORNEC" 	OF oDBI1 ALIAS "DBI" TITLE ""									//Fornecedor
			DEFINE CELL NAME "DBI_LOJA" 	OF oDBI1 ALIAS "DBI" TITLE ""									//Loja
			DEFINE CELL NAME "DBI_NOME" 	OF oDBI1 ALIAS "DBI" TITLE ""									//Nome

		//DOCUMENTO FISCAL
		DEFINE SECTION oDBI2 OF oDBI1 TITLE "" TABLES "DBI" LEFT MARGIN 5

			DEFINE CELL NAME "DBI_DOC" 		OF oDBI2 ALIAS "DBI"	//Nota Fiscal
			DEFINE CELL NAME "DBI_SERIE" 	OF oDBI2 ALIAS "DBI"	//Serie
			DEFINE CELL NAME "DBI_DATA" 	OF oDBI2 ALIAS "DBI"	//Emissใo
			DEFINE CELL NAME "DBI_PONTUA" 	OF oDBI2 ALIAS "DBI"	//Pontua็ใo

		//AVALIACAO SOLICITANTE
		DEFINE SECTION oDBJ1 OF oDBI2 TITLE "Avalia็ใo Solicitante" TABLES "DBJ" LEFT MARGIN 8 

			DEFINE CELL NAME "DBJ_CRIDES"	OF oDBJ1 ALIAS "DBJ" TITLE "Solicitante - Criterio"	//Criterio
			DEFINE CELL NAME "DBJ_PESO"  	OF oDBJ1 ALIAS "DBJ"	//Peso
			DEFINE CELL NAME "DBJ_NOTA" 	OF oDBJ1 ALIAS "DBJ"	//Nota
			DEFINE CELL NAME "DBJ_PONTUA"	OF oDBJ1 ALIAS "DBJ"	//Pontua็ใo

		//AVALIACAO COMPRADOR
		DEFINE SECTION oDBJ2 OF oDBI2 TITLE "Avalia็ใo Comprador" TABLES "DBJ" LEFT MARGIN 8 

			DEFINE CELL NAME "DBJ_CRIDES"	OF oDBJ2 ALIAS "DBJ" TITLE "Comprador - Criterio"	//Criterio
			DEFINE CELL NAME "DBJ_PESO"  	OF oDBJ2 ALIAS "DBJ"	//Peso
			DEFINE CELL NAME "DBJ_NOTA" 	OF oDBJ2 ALIAS "DBJ"	//Nota
			DEFINE CELL NAME "DBJ_PONTUA"	OF oDBJ2 ALIAS "DBJ"	//Pontua็ใo */
		
		DEFINE SECTION oDBI OF oReport TITLE "Fornecedor" TABLES "DBI" //TOTAL IN COLUMN //PAGE HEADER
	
			DEFINE CELL NAME "DBI_FORNEC" 	OF oDBI ALIAS "DBI" //Fornecedor
			DEFINE CELL NAME "DBI_LOJA" 	OF oDBI ALIAS "DBI"	//Loja
			DEFINE CELL NAME "DBI_NOME" 	OF oDBI ALIAS "DBI"	//Nome
			DEFINE CELL NAME "DBI_DOC" 		OF oDBI ALIAS "DBI"	//Nota Fiscal
			DEFINE CELL NAME "DBI_SERIE" 	OF oDBI ALIAS "DBI"	//Serie
			DEFINE CELL NAME "DBI_DATA" 	OF oDBI ALIAS "DBI"	//Emissใo
			DEFINE CELL NAME "DBI_PONTUA" 	OF oDBI ALIAS "DBI"	//Pontua็ใo
	
	oReport:PrintDialog()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReport บAutor  ณFabricio Romera   บ Data ณ  09/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca dados do relatorio. 				                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNIR188                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrintReport(oReport)                                                 
#IFDEF TOP
	Local cAlias  	:= GetNextAlias()
	Local cStatus 	:= mv_par09
	Local oSection2 := oReport:Section(1):Section(1)			
	Local oSection3 := oReport:Section(1):Section(1):Section(1)
	Local oSection4 := oReport:Section(1):Section(1):Section(2)
	
	If cStatus = 1
		oReport:Section(1):Disable()
	Else
		oReport:Section(2):Disable()
	End If
	
	
	//Sintetico			
	If cStatus = 1
	
		BEGIN REPORT QUERY oReport:Section(2)
		
		BeginSql alias cAlias
		
			SELECT 
					DBI_FORNEC, 
			       	DBI_LOJA,
			       	DBI_NOME,
			       	DBI_DOC,
			       	DBI_SERIE, 
			       	DBI_DATA,
			       	DBI_PONTUA
			FROM %table:DBI% DBI		
			WHERE 	
						DBI_FILIAL = %xfilial:DBI% 
			 		AND DBI_FORNEC  BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
					AND DBI_DOC 	BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
					AND DBI_SERIE	BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
					AND DBI_DATA 	BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
			 		AND DBI_STATUS	= "4"  
					AND DBI.%notDel%
					
			ORDER BY DBI_FORNEC, DBI_LOJA, DBI_DATA, DBI_DOC
		
		EndSql			
		
		END REPORT QUERY oReport:Section(2)			
		
	//Analitico
	ElseIf cStatus = 2
		
		BEGIN REPORT QUERY oReport:Section(1)
		
		BeginSql alias cAlias
		
			SELECT * FROM %table:DBJ% DBJ	
			INNER JOIN %table:DBI% DBI			
					ON  DBI_FILIAL = DBJ_FILIAL
					AND DBI_CODIGO = DBJ_CODIGO
			WHERE 	
					DBJ_FILIAL = %xfilial:DBI%
			 		AND DBI_FORNEC  BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
					AND DBI_DOC 	BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
					AND DBI_SERIE	BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
					AND DBI_DATA 	BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
			 		AND DBI_STATUS	= "4"  
					AND DBJ.%notDel%

			ORDER BY DBI_FORNEC, DBI_LOJA, DBI_DATA, DBI_DOC
	
		EndSql                             
		                     
		END REPORT QUERY oReport:Section(1)	
		
	End If
		
	If cStatus = 2	
		oSection2:SetParentQuery()
		oSection2:SetParentFilter({|cParam| (cAlias)->( DBI_FILIAL+DBI_FORNECE+DBI_LOJA ) == cParam},{|| (cAlias)->( DBI_FILIAL+DBI_FORNECE+DBI_LOJA ) })
		
		oSection3:SetParentQuery()
		oSection3:SetParentFilter({|cParam| (cAlias)->( DBI_DOC+DBI_SERIE+DBJ_TIPO ) == cParam},{|| (cAlias)->( DBI_DOC+DBI_SERIE+'1' ) })
		
		oSection4:SetParentQuery()
		oSection4:SetParentFilter({|cParam| (cAlias)->( DBI_DOC+DBI_SERIE+DBJ_TIPO ) == cParam},{|| (cAlias)->( DBI_DOC+DBI_SERIE+'2' ) })		
		
		oReport:Section(1):Print()
	Else
		oReport:Section(2):Print()		
	End If			
	
#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCNIR188   บAutor  ณMicrosiga           บ Data ณ  09/08/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria grupo de perguntas para o relat๓rio.	                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSx1( cPerg )
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

aAdd(aP,{"Fornecedor De"	,"C",6 ,0,"G","","SA2"	,"","","","",""})
aAdd(aP,{"Fornecedor Ate"	,"C",6 ,0,"G","","SA2"	,"","","","",""})
aAdd(aP,{"Nota Fiscal De"	,"C",12,0,"G","",""		,"","","","",""})
aAdd(aP,{"Nota Fiscal Ate"	,"C",12,0,"G","",""		,"","","","",""})
aAdd(aP,{"Serie De"			,"C",3 ,0,"G","",""		,"","","","",""})
aAdd(aP,{"Serie Ate"		,"C",3 ,0,"G","",""	  	,"","","","",""})
aAdd(aP,{"Periodo De"		,"D",8 ,0,"G","",""	  	,"","","","",""})
aAdd(aP,{"Periodo Ate"		,"D",8 ,0,"G","",""	  	,"","","","",""})
aAdd(aP,{"Emitir Relatorio"	,"C",1 ,0,"C","",""	  	,"Sintetico","Analitico","","",""})

aHelp := {"","","","","","","","","","","",""}

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i 

Return