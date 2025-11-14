/*
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

Observacao:
Em 14/12/2011 foi informado sobre o interropimento do projeto Australia, sendo 
assim todos os fontes ja realizados serao guardados para futuras utilizacoes
no retorno do projeto.
Situacao:
Este relatorio esta finalizado.  

@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
*/
#INCLUDE "protheus.ch"
#INCLUDE "report.ch"
#INCLUDE "gper180aus.ch"
/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPER180AUS³ Autor ³ Emerson Campos                  ³ Data ³ 28/11/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Superannuation Fund                           		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPER180AUS(void)                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico - Australia                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ FNC            ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³  /  /    ³           /    ³                                          ³±±
±±³            ³          ³                ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPER180AUS()  
Local oReport

// Variaveis para criar nome do arq temporario e indice permanente
Local cTPRDBF
Local cTPRNtx

Private cAliasSRA := "SRA"
                    
oReport := ReportDef(@cTPRDBF, @cTPRNtx)
oReport:SetLandScape()
oReport:PrintDialog()

//Fecha arquivo temporario
TPR->( dbCloseArea() )

//Limpa os arquivos temporarios 
//FErase (cTPRDBF+GetDBExtension())
//FErase (cTPRNtx+OrdBagExt()) 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Emerson Campos        ³ Data ³ 28/11/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function ReportDef(cTPRDBF, cTPRNtx)
Local oReport 
Local oSection, oSection1, oSection2
Local cTitle	:= OemToAnsi(STR0001)
Local cDesc		:= OemToAnsi(STR0002)
Local cParam	:= "GPER180AUS"
Local cTitSect	:= ""	
Local aOrdem 	:=	{ STR0003,STR0004 }
Local cTitFundo := ""
Local cTitFil   := ""	
Pergunte("GPER180AUS",.F.)  

	DEFINE REPORT oReport NAME "GPER180AUS" TITLE cTitle PARAMETER cParam ACTION {|oReport| PrintReport(oReport, cTPRDBF, cTPRNtx)} DESCRIPTION cDesc TOTAL IN COLUMN PAGE TOTAL IN COLUMN
        
       	DEFINE SECTION oSection OF oReport TABLES "TPR" ORDERS aOrdem TOTAL IN COLUMN TITLE cTitSect       
		oSection:SetHeaderBreak(.T.) // Imprimir o cabecalho qdo quebrar pg
			
	   		DEFINE CELL NAME "PR_FILIAL" 	OF oSection ALIAS "TPR" TITLE STR0016 SIZE 010 Picture "@!"	BOLD //[PT-BR]Filial            	//[EN]Company 
	   		DEFINE CELL NAME "PR_NMFIL" 	OF oSection ALIAS "TPR" TITLE STR0020 SIZE 030 Picture "@!"	BOLD //[PT-BR]Nome Filial           //[EN]Name Company 
	   		DEFINE CELL NAME "PR_CGC" 		OF oSection ALIAS "TPR" TITLE STR0021 SIZE 160 Picture "@!"	BOLD //[PT-BR]CGC            		//[EN]ABN 
	   		
		DEFINE SECTION oSection1 OF oSection TABLES "TPR" ORDERS aOrdem TOTAL IN COLUMN TITLE cTitSect       
		oSection1:SetHeaderBreak(.T.) // Imprimir o cabecalho qdo quebrar pg
			
	   		DEFINE CELL NAME "PR_SUPFUN" 	OF oSection1 ALIAS "TPR" TITLE STR0015 SIZE 200 Picture "@!" BOLD //[PT-BR]Fundo de Previdência	//[EN]Superannuation Fund	 
        	oSection1:SetLeftMargin(3)
        	
		DEFINE SECTION oSection2 OF oSection1 TABLES "TPR" ORDERS aOrdem TOTAL IN COLUMN TITLE cTitSect
		oSection2:SetHeaderBreak(.T.) // Imprimir o cabecalho qdo quebrar pg

		   	DEFINE CELL NAME "PR_MAT"		OF oSection2 ALIAS "TPR" TITLE STR0005	//[PT-BR]Matricula         //[EN]Code
		   	DEFINE CELL NAME "PR_ESTADO" 	OF oSection2 ALIAS "TPR" TITLE STR0006	//[PT-BR]Estado            //[EN]Location	 
			DEFINE CELL NAME "PR_NOME" 		OF oSection2 ALIAS "TPR" TITLE STR0007	//[PT-BR]Nome Funcionario  //[EN]Name
			DEFINE CELL NAME "PR_NSUPFU"	OF oSection2 ALIAS "TPR" TITLE STR0008	//[PT-BR]Nro. Filiacao     //[EN]Membership No.				 
			DEFINE CELL NAME "PR_CC" 		OF oSection2 ALIAS "TPR" TITLE STR0009	//[PT-BR]Centro Custo      //[EN]Cost Account	 
			DEFINE CELL NAME "PR_NASC" 		OF oSection2 ALIAS "TPR" TITLE STR0010	//[PT-BR]Data Nasc.        //[EN]Date of Birth	 
			DEFINE CELL NAME "PR_ADMISSA"	OF oSection2 ALIAS "TPR" TITLE STR0011	//[PT-BR]Data Admissao     //[EN]Join Date	 
			DEFINE CELL NAME "PR_DEMISSA"	OF oSection2 ALIAS "TPR" TITLE STR0012	//[PT-BR]Data Demissao     //[EN]Termination Date	 
			DEFINE CELL NAME "PR_MTD"		OF oSection2 ALIAS "TPR" TITLE STR0013 SIZE 20 Picture "@E 999,999,999.99" ALIGN RIGHT HEADER ALIGN RIGHT	//[PT-BR]MTD  //[EN]MTD 
			DEFINE CELL NAME "PR_YTD" 		OF oSection2 ALIAS "TPR" TITLE STR0014 SIZE 20 Picture "@E 999,999,999.99" ALIGN RIGHT HEADER ALIGN RIGHT 	//[PT-BR]YTD  //[EN]YTD
			oSection2:SetLeftMargin(6)
						
		// Quebra por Fundo de Previdencia
		DEFINE BREAK oBreakFun OF oReport   WHEN  {|| TPR->PR_SUPFUN} TITLE STR0017 + STR0015 //"Total por Fundo de Previdência " 
		oBreakFun:OnBreak({|x,y|cTitFundo:= STR0017 + STR0015 + ": " + x})	//"Total por Fundo de Previdência + Nome do Fundo de previdencia"
    	oBreakFun:SetTotalText({||cTitFundo})
				
			DEFINE FUNCTION NAME "TOTFIL"     FROM oSection2:Cell("PR_MTD" ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0013) PICTURE "@E 999,999,999.99"
		   	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSection2:Cell("PR_YTD" ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999,999.99"
		    
		// Quebra por Filial
		DEFINE BREAK oBreakFil OF oReport   WHEN  {|| TPR->PR_FILIAL} TITLE STR0017 + STR0016 //"Total por Filial "
		oBreakFil:OnBreak({|x,y|cTitFil:= STR0017 + STR0016 + ": " + x})	//"Total por Filial + Nome da Filial"
    	oBreakFil:SetTotalText({||cTitFil})
			
			DEFINE FUNCTION NAME "TOTFILMTD"  FROM oSection2:Cell("PR_MTD" ) FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0013) PICTURE "@E 999,999,999.99" 
			DEFINE FUNCTION NAME "TOTFIlYTD"  FROM oSection2:Cell("PR_YTD" ) FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999,999.99"
	   			   		 		
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrintReport³ Autor ³ Emerson Campos          ³ Data ³ 28.11.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Superannuation                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/  
Static Function PrintReport(oReport, cTPRDBF, cTPRNtx)
Local cFiltro, cOrdem
Local nReg 		
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cFdPreQuery	:= ""

// Secoes Relatorio
Local oSection  := oReport:Section(1)  			
Local oSection1 := oReport:Section(1):Section(1)     
Local oSection2 := oReport:Section(1):Section(1):Section(1)

Local nOrdem		:= oSection:GetOrder()
Local nDtMesIni		:= 1
Local nDtMesFin		:= 2
Local nDtRefIni 	:= 3
Local nDtRefFin   	:= 4
Local nDtIniM		:= 5
Local nDtIniP		:= 6
Local nDtFinP		:= 7
Local aFndPrev		:= {}
Local cTitCel, cTitRel
Local cPDSupFund 	:= fGetCodFol("0064")
		
Local cFil    		:= MV_PAR01
Local cMat	   		:= MV_PAR02
Local nIniMesAno	:= MV_PAR03
Local nFinMesAno 	:= MV_PAR04
Local cCat	   		:= MV_PAR05
Local cSit	   		:= MV_PAR06
Local cFundPrev  	:= MV_PAR07

If Empty(nFinMesAno) .OR. Empty(cCat) .OR. Empty(cSit) .OR. Empty(cFundPrev)
	//Return .F.	
EndIf

aDtCons := fAjustaDatas(nIniMesAno,nFinMesAno)

If !Empty(cFil)  		
	cFiltro	:= RANGESX1("RA_FILIAL",cFil)
Else
	cFiltro := "RA_FILIAL >= '0'"
EndIf

If !Empty(cMat)
	cFiltro := If(!Empty(cFiltro), cFiltro + " AND "," ") + RANGESX1("RA_MAT"   ,cMat)
Else
	cFiltro := If(!Empty(cFiltro), cFiltro + " AND "," ") + "RA_MAT >= '0'"
EndIf

If !Empty(cCat)
	cCatQuery := ""
	For nReg:=1 to Len(cCat)
		cCatQuery += "'"+Subs(cCat,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cCat)
			cCatQuery += "," 
		Endif
	Next nReg	
	cCatQuery	:= "%" + cCatQuery + "%"
EndIf

If !Empty(cSit)
	cSitQuery := ""
	For nReg:=1 to Len(cSit)
		cSitQuery += "'"+Subs(cSit,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cSit)
			cSitQuery += "," 
		Endif
	Next nReg     
	cSitQuery := "%" + cSitQuery + "%" 
EndIf

If !Empty(cFundPrev)
	cFdPreQuery := ""
	For nReg:=1 to (Len(cFundPrev)/3) Step 3
		If Subs(cFundPrev,nReg,3) <> '***'
			cFdPreQuery += "'"+Subs(cFundPrev,nReg,3)+"', "
			aAdd(aFndPrev,Subs(cFundPrev,nReg,3))
		EndIf
	Next nReg
   	cFdPreQuery += "'   '"		
	cFdPreQuery	:= "%" + cFdPreQuery + "%"
EndIf

If nOrdem == 1	 
	cOrdem 		:= "% RA_FILIAL, RGE_SUPFUN, RA_MAT%"
ElseIf nOrdem == 2
	cOrdem 		:= "% RA_FILIAL, RGE_SUPFUN, RA_NOME, RA_MAT%"
EndIf

If !Empty(cFiltro)
	cFiltro		:= "%"+cFiltro+"%"
EndIf

cAliasSRA 	:= getNextAlias()

/******************************************************************************************
* Esta query reproduz o mesmo resultado da query abaixo, pode ser utilizado para
* verificar performace e utilizar uma ou outra.
******************************************************************************************/
/*
//BEGIN REPORT QUERY oSection2	       
	BeginSql alias cAliasSRA
	        SELECT RA.RA_FILIAL
				 , RA.RA_MAT
		         , RA.RA_ESTADO
		         , RA.RA_NOME
		         , RA.RA_CC
		         , RA.RA_NASC
		         , RA.RA_ADMISSA
		         , RA.RA_DEMISSA
		         , RGE.RGE_NSUPFU
		         , RGE.RGE_SUPFUN
		         , RC.RC_VALOR MTD
		         , ((SELECT SUM(RD_VALOR) 
		              FROM SRDT10 
		             WHERE RD_FILIAL = RA.RA_FILIAL 
		               AND RD_MAT = RA.RA_MAT 
		               AND RD_DTREF >= %exp:aDtCons[nDtRefIni]% 
		               AND RD_DTREF <= %exp:aDtCons[nDtRefFin]% 
		               AND RD_PD = %exp:cPDSupFund%) +  RC.RC_VALOR) YTD 
		      FROM SRAT10 RA
		INNER JOIN RGET10 RGE
		        ON RGE.RGE_FILIAL = RA.RA_FILIAL
		       AND RGE.RGE_MAT = RA.RA_MAT 
		INNER JOIN SRCT10 RC
		        ON RC.RC_FILIAL = RA.RA_FILIAL
		       AND RC.RC_MAT = RA.RA_MAT            
		     WHERE %exp:cFiltro%
		       AND RA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)
		       AND RA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		       AND RGE.RGE_SUPFUN IN (%exp:Upper(cFdPreQuery)%)       
		       AND RC.RC_PD = %exp:cPDSupFund%
			   AND (RC.RC_DTREF >= %exp:aDtCons[nDtRefIni]% AND RC.RC_DTREF <= %exp:aDtCons[nDtMesFin]%)    
		       AND RA.D_E_L_E_T_ = ' '
		       AND RGE.D_E_L_E_T_ = ' '
		UNION  
		    SELECT RA.RA_FILIAL
				 , RA.RA_MAT
		         , RA.RA_ESTADO
		         , RA.RA_NOME
		         , RA.RA_CC
		         , RA.RA_NASC
		         , RA.RA_ADMISSA
		         , RA.RA_DEMISSA
		         , RGE.RGE_NSUPFU
		         , RGE.RGE_SUPFUN
		         , RD.RD_VALOR MTD
		         , (SELECT SUM(RD_VALOR) 
		              FROM SRDT10 
		             WHERE RD_FILIAL = RA.RA_FILIAL 
		               AND RD_MAT = RA.RA_MAT 
		               AND RD_DTREF >= %exp:aDtCons[nDtRefIni]% 
		               AND RD_DTREF <= %exp:aDtCons[nDtRefFin]% 
		               AND RD_PD = %exp:cPDSupFund%) YTD 
		      FROM SRAT10 RA
		INNER JOIN RGET10 RGE
		        ON RGE.RGE_FILIAL = RA.RA_FILIAL
		       AND RGE.RGE_MAT = RA.RA_MAT 
		INNER JOIN SRDT10 RD
		        ON RD.RD_FILIAL = RA.RA_FILIAL
		       AND RD.RD_MAT = RA.RA_MAT            
		     WHERE %exp:cFiltro%
		       AND RA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)
		       AND RA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		       AND RGE.RGE_SUPFUN IN (%exp:Upper(cFdPreQuery)%)       
		       AND RD.RD_PD = %exp:cPDSupFund%
			   AND (RD.RD_DTREF >= %exp:aDtCons[nDtMesIni]% AND RD.RD_DTREF <= %exp:aDtCons[nDtMesFin]%)    
		       AND RA.D_E_L_E_T_ = ' '
		       AND RGE.D_E_L_E_T_ = ' '
		  ORDER BY %exp:cOrdem%
 	EndSql  
//END REPORT QUERY oSection2	  
*/
BeginSql alias cAliasSRA
   SELECT RA_FILIAL 
     	, RA_MAT 
     	, RA_ESTADO 
     	, RA_NOME 
     	, RA_CC 
     	, RA_NASC 
     	, RA_ADMISSA 
     	, RA_DEMISSA 
     	, RGE_NSUPFU 
     	, RGE_SUPFUN 
     	, SUM(MTD) MTD 
     	, SUM(YTD) + SUM(MTD) YTD
   FROM (         
		    SELECT RA.RA_FILIAL 
		         , RA.RA_MAT 
		         , RA.RA_ESTADO 
		         , RA.RA_NOME 
		         , RA.RA_CC 
		         , RA.RA_NASC 
		         , RA.RA_ADMISSA 
		         , RA.RA_DEMISSA 
		         , RGE.RGE_NSUPFU 
		         , RGE.RGE_SUPFUN 
		         , RC.RC_VALOR MTD 
		         , 0 YTD 
		      FROM SRAT10 RA 
		INNER JOIN RGET10 RGE 
		        ON RGE.RGE_FILIAL = RA.RA_FILIAL 
		       AND RGE.RGE_MAT = RA.RA_MAT 
		INNER JOIN SRCT10 RC 
		        ON RC.RC_FILIAL = RA.RA_FILIAL 
		       AND RC.RC_MAT = RA.RA_MAT 
		     WHERE %exp:cFiltro%
		       AND RA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)
		       AND RA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		       AND RGE.RGE_SUPFUN IN (%exp:Upper(cFdPreQuery)%)       
		       AND RC.RC_PD = %exp:cPDSupFund% 
		       AND (RC.RC_DTREF >=  %exp:aDtCons[nDtRefIni]% AND RC.RC_DTREF <=  %exp:aDtCons[nDtRefFin]%) 
		       AND RA.%notDel% 
		       AND RGE.%notDel% 
		UNION 
		    SELECT RA.RA_FILIAL 
		         , RA.RA_MAT 
		         , RA.RA_ESTADO 
		         , RA.RA_NOME 
		         , RA.RA_CC 
		         , RA.RA_NASC 
		         , RA.RA_ADMISSA 
		         , RA.RA_DEMISSA 
		         , RGE.RGE_NSUPFU 
		         , RGE.RGE_SUPFUN 
		         , 0 MTD 
		         , RD.RD_VALOR YTD 
		      FROM SRAT10 RA 
		INNER JOIN RGET10 RGE 
		        ON RGE.RGE_FILIAL = RA.RA_FILIAL 
		       AND RGE.RGE_MAT = RA.RA_MAT 
		INNER JOIN SRDT10 RD 
		        ON RD.RD_FILIAL = RA.RA_FILIAL 
		       AND RD.RD_MAT = RA.RA_MAT 
		     WHERE %exp:cFiltro%
		       AND RA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)
		       AND RA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		       AND RGE.RGE_SUPFUN IN (%exp:Upper(cFdPreQuery)%)       
		       AND RD.RD_PD = %exp:cPDSupFund% 
		       AND (RD.RD_DTREF >=  %exp:aDtCons[nDtRefIni]% AND RD.RD_DTREF <=  %exp:aDtCons[nDtRefFin]%) 
		       AND RA.%notDel%
		       AND RGE.%notDel% 
        ) AS QuerySrcSrd
 GROUP BY RA_FILIAL , RA_MAT , RA_ESTADO , RA_NOME , RA_CC , RA_NASC , RA_ADMISSA , RA_DEMISSA , RGE_NSUPFU ,  RGE_SUPFUN
 ORDER BY %exp:cOrdem%
EndSql

//Cria o arquivo TPR
fCriaTPR(cTPRDBF, cTPRNtx)

dbSelectArea( cAliasSRA )
While (cAliasSRA)->(!Eof())
	If !Empty((cAliasSRA)->RGE_SUPFUN) .OR. Ascan(aFndPrev, {|x| x == substr(fFundPrevFilial((cAliasSRA)->RA_FILIAL, Nil),1,3)}) > 0
	   		    
	    DbSelectArea("SM0")
		Dbseek(cEmpAnt+(cAliasSRA)->RA_FILIAL) 
		cNomEmp	:=IIF(EMPTY(SM0->M0_NOMECOM),SM0->M0_NOME,SUBSTR(SM0->M0_NOMECOM,1,30))
		cCNPJ	:=SM0->M0_CGC
		
		dbSelectArea( "TPR" )
	    RecLock( "TPR", .T. )
		
		TPR->PR_FILIAL  	:= (cAliasSRA)->RA_FILIAL
		TPR->PR_NMFIL		:= cNomEmp
		TPR->PR_CGC			:= cCNPJ
		TPR->PR_MAT     	:= (cAliasSRA)->RA_MAT
		TPR->PR_ESTADO  	:= (cAliasSRA)->RA_ESTADO
		TPR->PR_NOME    	:= (cAliasSRA)->RA_NOME
		TPR->PR_CC     		:= (cAliasSRA)->RA_CC
		TPR->PR_NASC  		:= Stod((cAliasSRA)->RA_NASC)
		TPR->PR_ADMISSA		:= Stod((cAliasSRA)->RA_ADMISSA)
		TPR->PR_DEMISSA  	:= Stod((cAliasSRA)->RA_DEMISSA)
		TPR->PR_NSUPFU		:= (cAliasSRA)->RGE_NSUPFU
	
		If !Empty((cAliasSRA)->RGE_SUPFUN)
			TPR->PR_SUPFUN	:= fFundPrevFilial(Nil,(cAliasSRA)->RGE_SUPFUN, .F.)
		Else 
			TPR->PR_SUPFUN	:= fFundPrevFilial((cAliasSRA)->RA_FILIAL, Nil, .F.) 		
		EndIf
		
		TPR->PR_MTD			:= (cAliasSRA)->MTD 
		TPR->PR_YTD			:= (cAliasSRA)->YTD 
		MsUnlock()
	EndIf	
	 
	(cAliasSRA)->(dbSkip())
EndDo

//Filtro Filial
oSection1:SetParentFilter({|cParam|TPR->PR_FILIAL == cParam }	,{||TPR->PR_FILIAL})
//Filtro Filial + Fundo de Previdencia
oSection2:SetParentFilter({|cParam|TPR->PR_FILIAL + TPR->PR_SUPFUN == cParam }	,{||TPR->PR_FILIAL + TPR->PR_SUPFUN})

//Altera o Titulo do relatorio
cTitRel := STR0001 + " [ "+aDtCons[nDtIniP]+" - "+aDtCons[nDtFinP]+" ]"
oReport:SetTitle(cTitRel)
 
//Altera o titulo da celula
cTitCel := STR0013 + " ["+aDtCons[nDtFinP]+"]"
oSection2:Cell("PR_MTD"):SetTitle(cTitCel)

//Imprime o relatorio	  
oSection:Print()

//Fecha a Query
( cAliasSRA )->( dbCloseArea() )
 
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fAjustaDatas³ Autor ³ Emerson Campos        ³ Data ³01/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta as datas a serem utilizados na consulta    	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fAjustaDatas()											    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ nIniMesAno : No formato DAAAA ou DDAAAA					    ³±±
±±³          ³ nFinMesAno : No formato DAAAA ou DDAAAA					    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ aDtCons : {cDtMesIni,cDtMesFin,cDtRefIni,cDtRefFin,cDtIniM,  ³±±
±±³          ³ cDtIniP,cDtFinP}                                             ³±±
±±³          ³ As datas estarao no formato:                                 ³±±
±±³          ³ cDtMesIni,cDtMesFin,cDtRefIni,cDtRefFin:	'AAAAMMDD'          ³±±
±±³          ³ cDtIniM,cDtIniP,cDtFinP :	'MM/AAAA'                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fAjustaDatas(nIniMesAno,nFinMesAno)
Local cDtMesIni	:= '00000000'
Local cDtMesFin	:= '00000000'
Local cDtRefIni	:= '00000000'
Local cDtRefFin	:= '00000000'
Local cDtIniM 	:= '00/0000'
Local cDtIniP 	:= '00/0000'
Local cDtFinP 	:= '00/0000'
Local cIniMesAno := strzero(nIniMesAno,6)
Local cFinMesAno := strzero(nFinMesAno,6)
Local aDtCons

If nIniMesAno > 0	
	cDtRefIni := Substr(cIniMesAno,3,4)+Substr(cIniMesAno,1,2)+'01'
	cDtIniP	  := Substr(cIniMesAno,1,2)+"/"+Substr(cIniMesAno,3,4)
EndIf

If nFinMesAno > 0	
	cDtRefFin := Substr(cFinMesAno,3,4)+Substr(cFinMesAno,1,2)+Alltrim(str(Last_Day( '01'+cFinMesAno )))	
	cDtMesIni := Substr(cFinMesAno,3,4)+Substr(cFinMesAno,1,2)+'01'
	cDtMesFin := cDtRefFin
	cDtIniM	  := Substr(cDtMesFin,5,2)+"/"+Substr(cDtMesFin,1,4)
	cDtFinP   := Substr(cFinMesAno,1,2)+"/"+Substr(cFinMesAno,3,4)
EndIf
	
	aDtCons := {cDtMesIni,cDtMesFin,cDtRefIni,cDtRefFin,cDtIniM,cDtIniP,cDtFinP}	
Return aDtCons

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fCriaTPR      ³ Autor ³ Emerson Campos        ³ Data ³ 05/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria  Arquivo de Trabalho para impressao do SuperAnnuation        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fCriaTPR()	         									         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso  	 ³ Generico 												         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cTPRDBF                											 ³±±
±±³          ³ cTPRNtx                                         			         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fCriaTPR(cTPRDBF, cTPRNtx)
Local aFields := {}
Local aTamFilial	:= TamSX3("RA_FILIAL")
Local aTamMat		:= TamSX3("RA_MAT")
Local aTamEstado	:= TamSX3("RA_ESTADO")
Local aTamNome		:= TamSX3("RA_NOME")
Local aTamCC		:= TamSX3("RA_CC")
Local aTamNasc		:= TamSX3("RA_NASC")
Local aTamAdmissa	:= TamSX3("RA_ADMISSA")
Local aTamDemissa	:= TamSX3("RA_DEMISSA")
Local aTamNsupfu	:= TamSX3("RGE_NSUPFU")
Local aTamSupfun    := TamSX3("RGE_SUPFUN")
Local aTamRCVlr 	:= TamSX3("RC_VALOR")
Local aTamRDVlr 	:= TamSX3("RD_VALOR")
Local cIndCond 		:= "PR_FILIAL + PR_SUPFUN + PR_MAT"
Local cIndCond1 	:= "PR_FILIAL + PR_SUPFUN + PR_NOME + PR_MAT"	
		         
cTPRDBF := Subst(CriaTrab(NIL,.f.),1,7) + "B"

AADD(aFields,{"PR_FILIAL","C",aTamFilial[1],0})
AADD(aFields,{"PR_NMFIL","C",100,0})
AADD(aFields,{"PR_CGC","C",40,0})
AADD(aFields,{"PR_MAT","C",aTamMat[1],0})
AADD(aFields,{"PR_ESTADO","C",aTamEstado[1],0})
AADD(aFields,{"PR_NOME","C",aTamNome[1],0})
AADD(aFields,{"PR_CC","C",aTamCC[1],0})
AADD(aFields,{"PR_NASC","D",aTamNasc[1],0})
AADD(aFields,{"PR_ADMISSA","D",aTamAdmissa[1],0})
AADD(aFields,{"PR_DEMISSA","D",aTamDemissa[1],0})
AADD(aFields,{"PR_NSUPFU","C",aTamNsupfu[1],0})
AADD(aFields,{"PR_SUPFUN","C",150,0})
AADD(aFields,{"PR_MTD","N",aTamRCVlr[1],aTamRCVlr[2]})
AADD(aFields,{"PR_YTD","N",aTamRDVlr[1],aTamRCVlr[2]}) 

DbCreate(cTPRDbf,aFields)

If ( Select("TPR") > 0 )
	dbSelectArea("TPR")
	USE
EndIf

USE (cTPRDbf) ALIAS TPR EXCLUSIVE NEW

// No Linux existe um time para liberacao da criacao do arquivo. Quando nao encontrar 
// o arquivo para abrir, dever aguardar um tempo. Esperar no maximo 20 segundos
While NetErr() .and. nTry > 0 
	nTry--
	sleep(1000)	//-- 1 segundo
	USE (cTPRDbf) ALIAS TPR EXCLUSIVE NEW
Enddo

If NetErr()
	UserException( CRLF + STR0019 )// "Falha na criacao do arquivo temporario (TPR)!"
EndIf

// Cria nome para indice permanente 
cTPRNtx := Subst(CriaTrab(NIL,.f.),1,7) + "C"

// Cria indice permanente para a tabela
INDEX ON &(cIndCond)  TAG EX1 TO (cTPRNtx + OrdBagExt())
INDEX ON &(cIndCond1) TAG EX2 TO (cTPRNtx + OrdBagExt())
dbSetOrder(1)

#IFDEF TOP
	// Fecha a tabela 
	TPR->(DbCloseArea())
	// E reabre em modo compartilhado, com o indice
	fOpenTPR(cTPRDbf,cTPRNtx)
#ENDIF

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fOpenTPR  ºAutor  ³Emerson Campos      º Data ³  05/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para abertura do arquivo TPR (exclusivo ou compart.).º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gper180AUS                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fOpenTPR(cDbfProv,cNtxProv)

Local nTry		:= 20

// Reabre TPR em modo compartilhado 
USE (cDbfProv) ALIAS TPR SHARED NEW

// No Linux existe um time para liberacao da criacao do arquivo. Quando nao encontrar 
// o arquivo para abrir, dever aguardar um tempo. Esperar no maximo 20 segundos
While NetErr() .and. nTry > 0 
	nTry--
	sleep(1000)	//-- 1 segundo

	// Reabre TPR em modo compartilhado 
	USE (cDbfProv) ALIAS TPR SHARED NEW
Enddo

If NetErr()
	UserException( CRLF + STR0019 )// "Falha na abertura do arquivo temporario (TPR) em modo compartilhado!"
EndIf

dbSetIndex(cNtxProv + OrdBagExt())
dbSetOrder(1)

Return