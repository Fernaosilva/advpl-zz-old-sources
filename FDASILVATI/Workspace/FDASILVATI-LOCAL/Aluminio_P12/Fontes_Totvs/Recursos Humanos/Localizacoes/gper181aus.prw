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
- Este relatorio esta aguardando a entrega da funcao FBTFunc que se encontra no
fonte GPEA551AUS. 
- Finalizar o bloco de codigo da celula "TOTFBT" com informacoes da funcao acima
- Testar o relatorio  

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
*/#INCLUDE "protheus.ch"
#INCLUDE "report.ch"
#INCLUDE "gper181aus.ch"
/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPER181AUS³ Autor ³ Emerson Campos                  ³ Data ³ 07/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PAYG Payment Summary                           		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPER181AUS(void)                                                       ³±±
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
Function GPER181AUS()  
Local oReport

Private cAliasSRA := "SRA"
                    
oReport := ReportDef()
oReport:SetLandScape()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Emerson Campos        ³ Data ³ 07/12/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function ReportDef()
Local oReport 
Local oSection, oSection1
Local cTitle	:= OemToAnsi(STR0001) //"Relatório de resumo de imposto de renda retido na fonte"    
Local cDesc		:= OemToAnsi(STR0002) //"Resumo de imposto de renda retido na fonte dos funcionários, conforme período selecionado."
Local cParam	:= "GPER181AUS"
Local cTitSect	:= ""	
Local aOrdem 	:=	{ STR0003,STR0004 } // "Matrícula" , "Nome + Matrícula"
Local cTitFil   := ""

cAliasSRA 	:= getNextAlias()
	
Pergunte("GPER181AUS",.F.)  

	DEFINE REPORT oReport NAME "GPER181AUS" TITLE cTitle PARAMETER cParam ACTION {|oReport| PrintReport(oReport)} DESCRIPTION cDesc TOTAL IN COLUMN PAGE TOTAL IN COLUMN
        
       	DEFINE SECTION oSection OF oReport ORDERS aOrdem TOTAL IN COLUMN TITLE cTitSect       
		oSection:SetHeaderBreak(.T.) // Imprimir o cabecalho qdo quebrar pg
			
	   		DEFINE CELL NAME "RA_FILIAL" 	OF oSection TITLE STR0005 SIZE 010 Picture "@!"	BOLD BLOCK {|| (cAliasSRA)->RA_FILIAL}//[PT-BR]Cod. da Filial       	//[EN]Company 
	   		DEFINE CELL NAME "NMFIL" 		OF oSection TITLE STR0006 SIZE 030 Picture "@!"	BOLD BLOCK {|| ""}//[PT-BR]Nome da Filial        //[EN]Name Company 
	   		DEFINE CELL NAME "CGC" 	   		OF oSection TITLE STR0007 SIZE 160 Picture "@!"	BOLD BLOCK {|| ""}//[PT-BR]CGC            		//[EN]ABN 
		        	
		DEFINE SECTION oSection1 OF oSection ORDERS aOrdem TOTAL IN COLUMN TITLE cTitSect
		oSection1:SetHeaderBreak(.T.) // Imprimir o cabecalho qdo quebrar pg

		   	DEFINE CELL NAME "RA_NOME" 		OF oSection1 TITLE STR0008	BLOCK {|| (cAliasSRA)->RA_NOME}		//[PT-BR]Nome Funcionario  	//[EN]Name
			DEFINE CELL NAME "RA_ENDEREC"	OF oSection1 TITLE STR0009	BLOCK {|| (cAliasSRA)->RA_ENDEREC}	//[PT-BR]Endereço          	//[EN]Adress
		   	DEFINE CELL NAME "RA_MUNICIP" 	OF oSection1 TITLE STR0010	BLOCK {|| (cAliasSRA)->RA_MUNICIP}	//[PT-BR]Municipio		   	//[EN]
			DEFINE CELL NAME "RA_ESTADO" 	OF oSection1 TITLE STR0011	BLOCK {|| (cAliasSRA)->RA_ESTADO}	//[PT-BR]Estado            	//[EN]Location	 
			DEFINE CELL NAME "RA_CEP" 		OF oSection1 TITLE STR0012	BLOCK {|| (cAliasSRA)->RA_CEP}		//[PT-BR]CEP			   	//[EN]
			DEFINE CELL NAME "RA_NASC" 		OF oSection1 TITLE STR0013	BLOCK {|| (cAliasSRA)->RA_NASC}		//[PT-BR]Data Nasc.        	//[EN]Date of Birth			 
			DEFINE CELL NAME "RA_RG" 		OF oSection1 TITLE STR0014  BLOCK {|| (cAliasSRA)->RA_RG}		//[PT-BR]RG      		   	//[EN]	 	 
			DEFINE CELL NAME "PD466"		OF oSection1 TITLE STR0015	SIZE 20 Picture "@E 999,999,999.99"	ALIGN RIGHT HEADER ALIGN RIGHT	BLOCK {|| (cAliasSRA)->PD466}	//[PT-BR]Tot. imp. sobre renda	//[EN]Join Date	 
			DEFINE CELL NAME "TOTPROV"		OF oSection1 TITLE STR0016	SIZE 20 Picture "@E 999,999,999.99"	ALIGN RIGHT HEADER ALIGN RIGHT	BLOCK {|| (cAliasSRA)->TOTPROV}	//[PT-BR]Tot. pagtos recebidos   //[EN]Termination Date	 
			DEFINE CELL NAME "TOTFBT"		OF oSection1 TITLE STR0017  SIZE 20 Picture "@E 999,999,999.99" ALIGN RIGHT HEADER ALIGN RIGHT	BLOCK {|| 0}	//[PT-BR]Tot. benefícios extras	//[EN]Fringe Benefits 
			DEFINE CELL NAME "PD864" 		OF oSection1 TITLE STR0018  SIZE 20 Picture "@E 999,999,999.99" ALIGN RIGHT HEADER ALIGN RIGHT	BLOCK {|| (cAliasSRA)->PD864}	//[PT-BR]Tot. previdência social//[EN]Superannuation
			oSection1:SetLeftMargin(3)
			
		// Quebra por Filial
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSection:Cell("RA_FILIAL") TITLE STR0005 //"Filial "
		oBreakFil:OnBreak({|x,y|cTitFil:= STR0005 + ": " + x})	//"Filial + Nome da Filial"
    	oBreakFil:SetTotalText({||cTitFil})
				   		 		
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrintReport³ Autor ³ Emerson Campos          ³ Data ³ 07.12.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PAYG Payment Summary                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/  
Static Function PrintReport(oReport)
Local cFiltro, cOrdem
Local nReg 		
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cFdPreQuery	:= ""

// Secoes Relatorio
Local oSection  := oReport:Section(1)  			
Local oSection1 := oReport:Section(1):Section(1)
Local nOrdem	:= oSection:GetOrder()

Local nDtMesIni		:= 1
Local nDtMesFin		:= 2
Local nDtRefIni 	:= 3
Local nDtRefFin   	:= 4
Local nDtIniM		:= 5
Local nDtIniP		:= 6
Local nDtFinP		:= 7
Local cTitCel, cTitRel
Local cPDIR 		:= fGetCodFol("0066")
Local cPDSupFund 	:= fGetCodFol("0064")
Local cProvento		:= "1"
		
Local cFil    		:= MV_PAR01
Local cMat	   		:= MV_PAR02
Local nIniMesAno	:= MV_PAR03
Local nFinMesAno 	:= MV_PAR04
Local cCat	   		:= MV_PAR05
Local cSit	   		:= MV_PAR06

aDtCons := fAjustaDatas(nIniMesAno,nFinMesAno)

If !Empty(cFil)  		
	cFiltro	:= "RA."+RANGESX1("RA_FILIAL",cFil)
EndIf

If !Empty(cMat)
	cFiltro := If(!Empty(cFiltro), cFiltro + " AND "," ") + "RA."+RANGESX1("RA_MAT"   ,cMat)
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

If nOrdem == 1	 
	cOrdem 		:= "%RA_FILIAL, RA.RA_MAT%"
ElseIf nOrdem == 2
	cOrdem 		:= "%RA_FILIAL, RA.RA_NOME, RA.RA_MAT%"
EndIf

cFiltro		:= "%"+cFiltro+"%"

BEGIN REPORT QUERY oSection	       
	BeginSql alias cAliasSRA
			SELECT RA.RA_FILIAL
				 , RA.RA_MAT
				 , RA.RA_NOME
		         , RA.RA_ENDEREC
		         , RA.RA_MUNICIP
		         , RA.RA_ESTADO
		         , RA.RA_CEP
		         , RA.RA_NASC
		         , RA.RA_RG
		         , (SELECT SUM(RD_VALOR)
		              FROM SRDT10
                     WHERE RD_FILIAL = RA.RA_FILIAL
                       AND RD_MAT = RA.RA_MAT
		               AND (RD_DTREF >= %exp:aDtCons[nDtRefIni]% AND RD_DTREF <= %exp:aDtCons[nDtRefFin]%)
		               AND RD_PD = %exp:cPDIR%) PD466
		         , (SELECT SUM(RD_VALOR)
		              FROM SRDT10
		             WHERE RD_FILIAL = RA.RA_FILIAL
		               AND RD_MAT = RA.RA_MAT 
		               AND (RD_DTREF >= %exp:aDtCons[nDtRefIni]% AND RD_DTREF <= %exp:aDtCons[nDtRefFin]%)
		               AND RD_PD = %exp:cPDSupFund%) PD864
		         , (SELECT SUM(RD.RD_VALOR)
		              FROM SRDT10 RD
		        INNER JOIN SRVT10 RV
		                ON RD.RD_PD = RV.RV_COD
		             WHERE RD.RD_FILIAL = RA.RA_FILIAL
		               AND RD.RD_MAT = RA.RA_MAT 
		               AND (RD.RD_DTREF >= %exp:aDtCons[nDtRefIni]% AND RD.RD_DTREF <= %exp:aDtCons[nDtRefFin]%)
		               AND RV.RV_TIPOCOD = %exp:cProvento%) TOTPROV
		      FROM SRDT10 RD
		INNER JOIN SRAT10 RA
		        ON RD.RD_FILIAL = RA.RA_FILIAL
		       AND RD.RD_MAT = RA.RA_MAT
		     WHERE %exp:cFiltro%
		       AND RA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)
		       AND RA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)
		  GROUP BY RA.RA_FILIAL, RA.RA_MAT, RA.RA_NOME, RA.RA_ENDEREC, RA.RA_MUNICIP, RA.RA_ESTADO, RA.RA_CEP, RA.RA_NASC, RA.RA_RG
		  ORDER BY %exp:cOrdem%        
 	EndSql  
END REPORT QUERY oSection	  

//Filtro Filial
oSection1:SetParentFilter({|cParam| (cAliasSRA)->RA_FILIAL == cParam }	,{||(cAliasSRA)->RA_FILIAL})

//Altera o Titulo do relatorio
cTitRel := STR0001 + " [ "+aDtCons[nDtIniP]+" - "+aDtCons[nDtFinP]+" ]"
oReport:SetTitle(cTitRel)
 
// Utiliza a query do Pai
oSection1:SetParentQuery()

//Imprime o relatorio	  
oSection:Print()
 
Return Nil