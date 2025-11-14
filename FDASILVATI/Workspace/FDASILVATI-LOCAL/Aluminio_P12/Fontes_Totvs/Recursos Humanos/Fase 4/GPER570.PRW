#INCLUDE "FiveWin.CH"
#Include "GPEA1110.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF
#INCLUDE "Report.CH"
#INCLUDE "Protheus.CH" // Versao Corporativa

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ GPER570 ³ Autor ³ Natie Sugahara         ³ Data ³ 30/12/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relaciona os Lancamento Futuros do SRK                     ³±±±
±±³          ³                                                            ³±±±
±±³          ³                                                            ³±±±
±±³          ³                                                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ GPER570()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³29/11/2005|Proj. |Tania        |Inclusao dos parametros de selecao de  ³±±±
±±³          |Mex.  |             |Processos e opcao de Saldos. Permissao ³±±±
±±³          |      |             |para informar "*" para todas as verbas.³±±±
±±³11/07/06  ³100312|Tatiane      |Conversao para relatorio personalizavel³±±±
±±³20/09/2006|----- |Mauricio T.  |O totalizador de filiais nao estava fun³±±±
±±³          |      |             |cionando quando o ultimo funcionario   ³±±±
±±³          |      |             |nao tivesse lancamento.                ³±±±
±±³02/04/07  ³121293³Mauricio T.  ³Ajustes de descricao e traducoes.O erro³±±±
±±³          ³      ³             ³gerado na visual.Layout foi acertado p/³±±±
±±³          ³      ³             ³tecnologia disponibilizado em nova LIB ³±±±
±±³25/09/2007³Proj. ³Tania        ³Reconversao para TReport. Ordenacao e  ³±±±
±±³          |Mex.  |             |inclusao de quebras e totalizadores.   ³±±±
±±³          |      |             |Implementacao da Dynamic Section.      ³±±±
±±³21/11/2007³Proj. ³Tania        ³Inclusao da consistencia do MV_MODFOL, ³±±±
±±³          |Mex.  |             |para chamar versão com Dynamic ou nao. ³±±±
±±³23/11/2007³136591³Silvia Taguti³Ajuste no filtro de Processos          ³±±±
±±³18/02/2008³140682³Valdeci Lira ³Alter  na forma de chamada da funcao   ³±±±
±±³          ³      ³             ³ffiltro e filtragem apenas da SRA e SRK³±±±
±±³          ³      ³             ³e SRV ja que a somente estes campos sao³±±±
±±³          ³      ³             ³exibidos em tela                       ³±±±
±±³15/04/2008³------³Mauricio T.  ³Quando nao seleciona nenhuma verba esta³±±±
±±³          ³      ³             ³va gerando um erro na Query.           ³±±±
±±³29/05/2008³------³Erika        ³Ajuste dos indices da tabela SRK para  ³±±±
±±³          ³      ³             ³compatibilizar dicionarios Mexico eR1.2³±±±
±±³29/05/2008³------³Erika        ³Ajuste dos indices da tabela SRK para  ³±±±
±±³          ³      ³             ³compatibilizar dicionarios Mexico eR1.2³±±±
±±³27/06/2008³148665³Kelly        ³Ajuste no grupo de perguntas GP570R.   ³±±±
±±³30/12/2009³030905³Francisco    ³Compatibilizado para Versao Corporati- ³±±±
±±³          ³  2009³Junior       ³va - inclusão Grupo Perguntas GP570F4. ³±±±
±±³28/02/2012³003630³EmersonCampos³Substituicao do pergunte GP570R pelo   ³±±±
±±³          ³  2012³             ³GP570F4, para adequar os parametros in-³±±±
±±³          ³      ³             ³formados e a impressao do rel. na      ³±±±
±±³          ³      ³             ³funcao Rep_PrintReport.                ³±±±
±±³28/05/2012³013813³Glaucia M.   ³Ajuste de perguntas para GP570F4		  ³±±±
±±³          ³  2012³             ³GP570F4, para adequar os parametros in-³±±±
±±³          ³TFBPRD³             ³formados. Readequação de tratamento de ³±±±
±±³          ³      ³             ³relatório dinamico, e uso de ordem 3.  ³±±±
±±³          ³      ³             ³readequacao de uso de relatorio não    ³±±±
±±³          ³      ³             ³dinamico.							  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                
Function GPER570() 


If MV_MODFOL = "1"
	Rep_GPER570()    		//Uso de 2 ordens no relatório
Else
	Dyn_GPER570() 			//Uso de 3 ordens no relatório - A ordem adicional e por Verba
EndIf



Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Dyn_GPER570³ Autor ³ Tania Bronzeri        ³ Data ³21/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Emissao do relatorio com Dynamic Report                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Dyn_GPER570()
Local	aArea 	:= GetArea()
Local oReport 
Private aOrd	:={	OemToAnsi(STR0046)+"+"+OemToAnsi(STR0071)							,;	//-- "Matrícula+Lançamentos"	
					OemToAnsi(STR0069)+"+"+OemToAnsi(STR0046)+"+"+OemToAnsi(STR0071)	,;	//-- "C.Custo+Matrícula+Lançamentos"
					OemToAnsi(STR0068)+"+"+OemToAnsi(STR0071)}								//-- "Verba+Lançamentos"
Private cPerg		:= "GP570F4"
Private cVerbas		:= ""
Private cAliasDyn	:= "" 
    
//-- Interface de impressao
Pergunte(cPerg,.F.)
oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 11.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSecSRA
Local oSecSRV
Local oSecSRK
Local oSecCTT

DEFINE REPORT oReport NAME "GPER570" TITLE OemToAnsi(STR0009) PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION oEmToAnsi(STR0045) TOTAL IN COLUMN	
// "Valores Futuros"###"Esta rotina gera um extrato dos valores futuros lancados e que serão gerados em  folha de pagamento conforme  a data de vencimento. "
oReport:SetLandscape(.T.)
oReport:nFontBody	:= 8
oReport:SetDynamic()  		//Indica que é um relatório dinamico, ou seja, posso escolher a ordem do mesmo
  	
	DEFINE SECTION oSecSRA OF oReport TABLES "SRA" ORDERS aOrd TITLE OemToAnsi(STR0040) TOTAL IN COLUMN // "Funcionários"
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecSRA ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSecSRA ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"		OF oSecSRA ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"      	OF oSecSRA ALIAS "SRA" 

		oSecSRA:Disable()
		oSecSRA:SetDynamicKey(OemToAnsi(STR0046))	//"Matrícula"


	DEFINE SECTION oSecCTT OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0070) TOTAL IN COLUMN // "Centro de Custo"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCTT ALIAS "CTT"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCTT ALIAS "CTT" 

		oSecCTT:Disable()
		oSecCTT:SetDynamicKey(OemToAnsi(STR0069))	//"C.Custo"


	DEFINE SECTION oSecSRK OF oReport TABLES "SRA", "SRK", "SRV" TITLE OemToAnsi(STR0009) // " Valores Futuros "
	oSecSRK:AutoSize()
		TRPosition():New(oSecSRK,"SRV",1,{||RhFilial("SRV",(cAliasDyn)->RK_FILIAL)+(cAliasDyn)->RK_PD})
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecSRK ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSecSRK ALIAS "SRA" SIZE 6
		DEFINE CELL NAME "RA_NOME"		OF oSecSRK ALIAS "SRA" SIZE 15 

		DEFINE CELL NAME "RK_PD" 		OF oSecSRK ALIAS "SRK" TITLE STR0068 			// "Verba"
		DEFINE CELL NAME "RV_DESC"		OF oSecSRK ALIAS "SRV" SIZE 8
		DEFINE CELL NAME "RK_VALORTO"	OF oSecSRK ALIAS "SRK" TITLE STR0040 SIZE 12 	// "Vlr. Princ."
		DEFINE CELL NAME "RK_PARCELA"	OF oSecSRK ALIAS "SRK" TITLE STR0049 SIZE 4 	// "Parc."
		DEFINE CELL NAME "RK_VALORPA"	OF oSecSRK ALIAS "SRK" TITLE STR0042 SIZE 12 	// "Vlr Parc."
		DEFINE CELL NAME "RK_JUROANO"	OF oSecSRK ALIAS "SRK" TITLE STR0050			// "Jrs.Ano"
		DEFINE CELL NAME "RK_JUROMES"	OF oSecSRK ALIAS "SRK" TITLE STR0051			// "Jrs.Mes"
		DEFINE CELL NAME "VLCOMJUROS"	OF oSecSRK ALIAS "   " TITLE STR0041 PICTURE "@E 999,999,999.99" // "Vlr c/ Jrs"
		DEFINE CELL NAME "RK_VLRPAGO"	OF oSecSRK ALIAS "SRK" TITLE STR0043 SIZE 12	// "Vlr.Pago"
		DEFINE CELL NAME "RK_VALORAR"	OF oSecSRK ALIAS "SRK" TITLE STR0047 SIZE 12	// "Vlr.Residuo"
		DEFINE CELL NAME "RK_VLSALDO" 	OF oSecSRK ALIAS "SRK" SIZE 12
		DEFINE CELL NAME "RK_DTVENC"	OF oSecSRK ALIAS "SRK"
		DEFINE CELL NAME "RK_DTMOVI"	OF oSecSRK ALIAS "SRK" TITLE STR0052			// "Dt.Mov."
		DEFINE CELL NAME "RK_PERINI"	OF oSecSRK ALIAS "SRK" TITLE STR0053 SIZE 6		// "Per. Ini"
		DEFINE CELL NAME "RK_NUMPAGO"	OF oSecSRK ALIAS "SRK" TITLE "Pg" 	 SIZE 2

		
		oSecSRK:Cell("RA_FILIAL"):Disable()
		oSecSRK:Cell("RA_MAT"   ):Disable()
		oSecSRK:Cell("RA_NOME"  ):Disable()
		oSecSRK:Disable()
		oSecSRK:SetDynamicKey(OemToAnsi(STR0071))	//"Lançamentos"
 

	DEFINE SECTION oSecSRV OF oReport TABLES "SRV", "SRK" TITLE OemToAnsi(STR0068) // "Verba"
	oSecSRV:SetLineStyle()
	TRPosition():New(oSecSRV,"SRV",1,{||RhFilial("SRV",(cAliasDyn)->RK_FILIAL)+(cAliasDyn)->RK_PD})		

		DEFINE CELL NAME "RV_COD" 		OF oSecSRV ALIAS "SRV" TITLE STR0068 			// "Verba"
		DEFINE CELL NAME "RV_DESC"		OF oSecSRV ALIAS "SRV" SIZE 10



		oSecSRV:SetDynamicKey(OemToAnsi(STR0068))	//"Verba"
		oSecSRV:Disable()
Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintReport³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 11.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrintReport(oReport)
Local oSection1 	 
Local oSection2
Local oSection3 	
Local cFiltro		:= ""  
Local cOrdem		:= ""
Local cQVerba		:= ""  
Local cAcessaSRK	:= ChkRH( "GPER570" , "SRK" , "2" )
Local cTopAcessaSrk	:= If( Type(cAcessaSRK)!="L", " AND ("+GPEParSQL(cAcessaSRK)+")","")
Local cAliasSRK		:= "" 
Local cRProc		:= ""
Local cAuxPrc 		:= ""
Local cIndCond		:= ""
Local cTitCc		:= ""
Local cTitFil 		:= ""
Local cTitPd		:= ""
Local cFilVerba		:= ""
Local nReg			:= 0
Local nTamCod		:= 0
Local nOrdem		:= oReport:GetOrder()												//Obtencao da ordem escolhida pelo usuario no relatório dinamico
Local nSRKOrdem		:= RetOrdem("SRK","RK_FILIAL+RK_MAT+RK_PD+DTOS(RK_DTMOVI)" )
 
cAcessaSRK	:= &( " { || " + cAcessaSRK + " } " )                         
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cVerbas 		:= mv_par06												//--  Verbas 
cProcessos	:= If( Empty(mv_par07),"", AllTrim(mv_par07) )				//--  Processos para Impressao
nSaldo		:= mv_par08													//--  Opcao Impressao Saldo
cPeriodoDe	:= mv_par09		  											//--  Periodo De
cNroPagoDe	:= mv_par10													//--  Numero de Pagamento De
cPeriodoAte	:= mv_par11		  											//--  Periodo Ate
cNroPagoAte	:= mv_par12		  											//--  Numero de Pagamento Ate
                                                      
#IFDEF TOP
	If nOrdem == 1
		cOrdem := "%RA_FILIAL,RA_MAT,RK_PD,RK_DTMOVI%"			//Matrícula + Verba
		oSection1	:= oReport:Section(1)                                                   
		oSection2	:= oReport:Section(3)
		oSection2:SetCellBorder("ALL",,,.T.)
		oSection2:SetCellBorder("RIGHT")
		oSection2:SetCellBorder("LEFT")
		oSection2:SetCellBorder("BOTTOM") 
		oSection1:SetLineStyle()
	ElseIf nOrdem == 2
		cOrdem := "%RA_FILIAL,RA_CC,RA_MAT,RK_PD,RK_DTMOVI%"	//Centro de Custo + Matrícula + Verba                 
		oSection1	:= oReport:Section(2)
		oSection2	:= oReport:Section(1)
		oSection3	:= oReport:Section(3)
		oSection2:Cell("RA_FILIAL"):Disable()
		oSection2:Cell("RA_CC"    ):Disable()
		oSection3:SetCellBorder("ALL",,,.T.)
		oSection3:SetCellBorder("RIGHT")
		oSection3:SetCellBorder("LEFT")
		oSection3:SetCellBorder("BOTTOM") 
		oSection1:SetLineStyle()
		oSection2:SetLineStyle()
	ElseIf nOrdem == 3
		cOrdem := "%RK_FILIAL,RK_PD,RK_MAT%"					//Verba + Matrícula 
		oSection1	:= oReport:Section(4)
		oSection2	:= oReport:Section(3)
		oSection2:SetLeftMargin(5)
		oSection2:Cell("RA_FILIAL"):Enable()
		oSection2:Cell("RA_MAT"   ):Enable()
		oSection2:Cell("RA_NOME"  ):Enable()
		oSection2:Cell("RK_PD"    ):Disable()
		oSection2:Cell("RV_DESC"  ):Disable()
	EndIf
#ELSE
	oSection1 	:= oReport:Section(1)
	oSection2 	:= oReport:Section(3)
	oSection1:Enable()
	oSection2:Enable()
#ENDIF
	
If nOrdem == 1 
	DEFINE BREAK oBreak OF oReport WHEN oSection1:Cell("RA_FILIAL") TITLE OemToAnsi(STR0021)		// "Total da Filial"
		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORTO") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORPA") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection2:Cell("VLCOMJUROS") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection2:Cell("RK_VLRPAGO") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORAR") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection2:Cell("RK_VLSALDO") FUNCTION SUM BREAK oBreak NO END SECTION
	
		oBreak:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0021)+": "+x}) //"Total da Filial"
		oBreak:SetTotalText({||cTitFil})
		
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) + " - " + oSection2:Cell("RV_DESC"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORTO") 	BREAK oBreak  TITLE OemToAnsi(STR0040) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr. Princ."
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORPA") 	BREAK oBreak  TITLE OemToAnsi(STR0042) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr.Parc."
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("VLCOMJUROS") 	BREAK oBreak  TITLE OemToAnsi(STR0041) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr c/ Jrs"
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VLRPAGO") 	BREAK oBreak  TITLE OemToAnsi(STR0043) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr Pago"
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORAR") 	BREAK oBreak  TITLE OemToAnsi(STR0047) PICTURE "@E 999,999.99" 		NO END SECTION	// "Vlr Residuo"
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VLSALDO") 	BREAK oBreak  TITLE OemToAnsi(STR0048) PICTURE "@E 999,999,999.99"	NO END SECTION	// "Saldo"

ElseIf nOrdem == 2
	DEFINE BREAK oBreakCC OF oReport WHEN  oSection1:Cell("CTT_CUSTO") TITLE OemToAnsi(STR0044) //"Total do Centro de Custo "
		DEFINE FUNCTION NAME "CVALORTO" FROM oSection3:Cell("RK_VALORTO") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0040) PICTURE "@E 999,999.99"           	//"Vlr.Princ."
		DEFINE FUNCTION NAME "CVALORPA" FROM oSection3:Cell("RK_VALORPA") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0042) PICTURE "@E 999,999.99"         	//"Vlr.Parc."
		DEFINE FUNCTION NAME "CVLCJURS" FROM oSection3:Cell("VLCOMJUROS") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0041) PICTURE "@E 99,999,999,999.99"  	//"Vlr.c/Jrs."
		DEFINE FUNCTION NAME "CVLRPAGO" FROM oSection3:Cell("RK_VLRPAGO") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0043) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Pago"
		DEFINE FUNCTION NAME "CVALORAR" FROM oSection3:Cell("RK_VALORAR") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0047) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Residuo"
		DEFINE FUNCTION NAME "CVLSALDO" FROM oSection3:Cell("RK_VLSALDO") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0048) PICTURE "@E 99,999,999,999.99"  	//"Saldo"
		oBreakCc:OnBreak({|x,y|cTitCc:=OemToAnsi(STR0044)+" "+x})	//"Total do Centro de Custo"
    	oBreakCc:SetTotalText({||cTitCc})
    	oBreakCc:SetTotalInLine(.F.)                                        

	DEFINE BREAK oBreak OF oReport WHEN oSection1:Cell("CTT_FILIAL") TITLE OemToAnsi(STR0021)		// "Total da Filial"
		DEFINE FUNCTION FROM oSection3:Cell("RK_VALORTO") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection3:Cell("RK_VALORPA") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection3:Cell("VLCOMJUROS") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection3:Cell("RK_VLRPAGO") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection3:Cell("RK_VALORAR") FUNCTION SUM BREAK oBreak NO END SECTION
		DEFINE FUNCTION FROM oSection3:Cell("RK_VLSALDO") FUNCTION SUM BREAK oBreak NO END SECTION
	
		oBreak:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0021)+": "+x}) //"Total da Filial"
		oBreak:SetTotalText({||cTitFil})
		
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) + " - " + oSection3:Cell("RV_DESC"):GetValue(.T.) } CONTENT oSection3:Cell("RK_VALORTO") 	BREAK oBreak  TITLE OemToAnsi(STR0040) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr. Princ."
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection3:Cell("RK_VALORPA") 	BREAK oBreak  TITLE OemToAnsi(STR0042) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr Parc."
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection3:Cell("VLCOMJUROS") 	BREAK oBreak  TITLE OemToAnsi(STR0041) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr c/ Jrs"
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection3:Cell("RK_VLRPAGO") 	BREAK oBreak  TITLE OemToAnsi(STR0043) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr Pago"
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection3:Cell("RK_VALORAR") 	BREAK oBreak  TITLE OemToAnsi(STR0047) PICTURE "@E 999,999.99" 		NO END SECTION	// "Vlr Residuo"
		DEFINE COLLECTION OF oSection3 FUNCTION SUM FORMULA {|| oSection3:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection3:Cell("RK_VLSALDO") 	BREAK oBreak  TITLE OemToAnsi(STR0048) PICTURE "@E 999,999,999.99"	NO END SECTION	// "Saldo"
		
ElseIf nOrdem == 3
	DEFINE BREAK oBreakPd OF oReport WHEN  oSection1:Cell("RV_COD") TITLE OemToAnsi(STR0038) //"Total da Verba"
		DEFINE FUNCTION NAME "VVALORTO" FROM oSection2:Cell("RK_VALORTO") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0040) PICTURE "@E 999,999.99"           //"Vlr.Princ."
		DEFINE FUNCTION NAME "VVALORPA" FROM oSection2:Cell("RK_VALORPA") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0042) PICTURE "@E 999,999.99"         	//"Vlr.Parc."
		DEFINE FUNCTION NAME "VVLCJURS" FROM oSection2:Cell("VLCOMJUROS") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0041) PICTURE "@E 99,999,999,999.99"  	//"Vlr.c/Jrs."
		DEFINE FUNCTION NAME "VVLRPAGO" FROM oSection2:Cell("RK_VLRPAGO") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0043) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Pago"
		DEFINE FUNCTION NAME "VVALORAR" FROM oSection2:Cell("RK_VALORAR") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0047) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Residuo"
		DEFINE FUNCTION NAME "VVLSALDO" FROM oSection2:Cell("RK_VLSALDO") FUNCTION SUM     BREAK oBreakPd NO END SECTION TITLE OemToAnsi(STR0048) PICTURE "@E 99,999,999,999.99"  	//"Saldo"
		oBreakPd:OnBreak({|x,y|cTitPd:=OemToAnsi(STR0038)+" "+x})	//"Total da Verba"
    	oBreakPd:SetTotalText({||cTitPd})
    	oBreakPd:SetTotalInLine(.F.)                                        
	
EndIf	                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cAliasDyn 		:= GetNextAlias()

	MakeSqlExpr(cPerg)

	cFiltro := ""
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Gerar lista de Itens dos Processos.  										  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If AllTrim( cProcessos  ) <> "*"
		nTamCod := GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )
		For nReg := 1 to Len(cProcessos) step 5
			If Len(Subs(cProcessos,nReg,5)) < nTamCod
				cAuxPrc := Subs(cProcessos,nReg,5) + Space(nTamCod - Len(Subs(cProcessos,nReg,5)))
			Else
				cAuxPrc := Subs(cProcessos,nReg,5)
			EndIf
			cRProc += "'" + cAuxPrc + "',"
		Next nReg
		cRProc := Substr( cRProc, 1, Len(cRProc)-1)
	    If !Empty(cRProc)
			cFiltro += " SRA.RA_PROCES  IN (" + cRProc + ") AND "
		Endif	

	EndIf         

	//-- Monta o as Verbas                                            ³
	If AllTrim( cVerbas  ) <> "*"
		cVerbas := Alltrim(cVerbas)
		cQVerba := ""
		For nReg := 1 To Len(cVerbas) Step 3
			cQVerba += "'"+Subs(cVerbas,nReg,3)+"'"
			If ( nReg+3 ) <= Len(cVerbas)
				cQVerba += "," 
			Endif
		Next
		If !Empty(cQVerba)
			cFiltro += "SRK.RK_PD IN (" + cQVerba + ") AND "
		EndIf
	EndIf
                                  
	If nSaldo == 1
		cFiltro += " SRK.RK_VLSALDO	<> 0 AND "
	ElseIf nSaldo == 2
		cFiltro += " SRK.RK_VLSALDO = 0 AND "
	EndIf             
	
	cFiltro += " ((SRK.RK_PERINI BETWEEN '" + cPeriodoDe + "' AND '" + cPeriodoAte + "') OR " + ;
 			  	" (SRK.RK_PERINI = '" + cPeriodoDe + "' AND SRK.RK_NUMPAGO >= '" + cNroPagoDe + "') OR " + ;
 			  	" (SRK.RK_PERINI = '" + cPeriodoAte + "' AND SRK.RK_NUMPAGO <= '" + cNroPagoAte + "'))"
   
	cFiltro := If( !Empty(cTopAcessaSRK), cFiltro := "(" + cFiltro + cTopAcessaSrk + ")", cFiltro)
	cFiltro := "%" + cFiltro + "%"

	cFilVerba:= Iif(RhFilial("SRV",SRK->RK_FILIAL) == Space(FWGETTAMFILIAL), "%SRV.RV_FILIAL  = '"+ Space(FWGETTAMFILIAL)+"'%","%SRV.RV_FILIAL = SRK.RK_FILIAL%")	

	If nOrdem == 1 
		BEGIN REPORT QUERY oSection1
	
		BeginSql alias cAliasDyn                             
			%noparser% //nao passa pelo topconnect
			SELECT 	SRA.RA_FILIAL,  SRA.RA_MAT,     SRA.RA_NOME,    SRA.RA_CC,      SRK.RK_FILIAL,  SRK.RK_MAT, 
					SRK.RK_PD,      SRK.RK_VALORTO, SRK.RK_PARCELA, SRK.RK_VALORPA, SRK.RK_JUROANO, SRK.RK_JUROMES, 
					SRK.RK_VLRPAGO, SRK.RK_VALORAR, SRK.RK_VLSALDO, SRK.RK_DTVENC,  SRK.RK_DTMOVI,  SRK.RK_PERINI,
					SRK.RK_NUMPAGO, (SRK.RK_VALORPA * SRK.RK_PARCELA) VLCOMJUROS, SRV.RV_FILIAL,	 SRV.RV_COD,     SRV.RV_DESC 
			FROM 	%table:SRA% SRA 
			INNER JOIN %table:SRK% SRK 
			ON 		SRA.RA_FILIAL 	= SRK.RK_FILIAL 	AND
					SRA.RA_MAT 		= SRK.RK_MAT 		
			INNER JOIN %table:SRV% SRV 
			ON		SRV.RV_FILIAL = %exp:FwxFilial("SRV")% AND 
					SRK.RK_PD		= SRV.RV_COD		 					
			WHERE	%exp:cFiltro%	AND
				 	SRA.%notDel%   	AND
				  	SRK.%notDel%	
			ORDER BY %exp:cOrdem%
	
		EndSql
	
		END REPORT QUERY oSection1 PARAM MV_PAR01, MV_PAR02, MV_PAR03
		
	ElseIf nOrdem == 2

		BEGIN REPORT QUERY oSection1
	
		BeginSql alias cAliasDyn                             
			%noparser% //nao passa pelo topconnect
			SELECT 	SRA.RA_FILIAL,  SRA.RA_MAT,     SRA.RA_NOME,    SRA.RA_CC,      SRK.RK_FILIAL,  SRK.RK_MAT, 
					SRK.RK_PD,      SRK.RK_VALORTO, SRK.RK_PARCELA, SRK.RK_VALORPA, SRK.RK_JUROANO, SRK.RK_JUROMES,
					SRK.RK_VLRPAGO, SRK.RK_VALORAR, SRK.RK_VLSALDO, SRK.RK_DTVENC,  SRK.RK_DTMOVI,  SRK.RK_PERINI,
					SRK.RK_NUMPAGO, (SRK.RK_VALORPA * SRK.RK_PARCELA) VLCOMJUROS,   CTT.CTT_FILIAL, CTT.CTT_CUSTO,
					SRV.RV_FILIAL,	 SRV.RV_COD,     SRV.RV_DESC 
			FROM 	%table:SRA% SRA 
			INNER JOIN %table:SRK% SRK 
			ON 		SRA.RA_FILIAL 	= SRK.RK_FILIAL 	AND
					SRA.RA_MAT 		= SRK.RK_MAT 		
			LEFT JOIN %table:CTT% CTT
			ON		SRA.RA_FILIAL	= CTT.CTT_FILIAL	AND
					SRA.RA_CC		= CTT.CTT_CUSTO
			INNER JOIN %table:SRV% SRV 
			ON		SRV.RV_FILIAL = %exp:FwxFilial("SRV")% AND 
					SRK.RK_PD		= SRV.RV_COD
			WHERE	%exp:cFiltro%	AND
				 	SRA.%notDel%   	AND
				  	SRK.%notDel%	AND
				  	CTT.%notDel%
			ORDER BY %exp:cOrdem%
	
		EndSql
	
		END REPORT QUERY oSection1 PARAM MV_PAR01, MV_PAR02, MV_PAR03
		
	Else
		BEGIN REPORT QUERY oSection1
	
		cFilVerba:= Iif(RhFilial("SRV",SRK->RK_FILIAL) == Space(FWGETTAMFILIAL), "%SRV.RV_FILIAL  = '"+ Space(FWGETTAMFILIAL)+"'%","%SRV.RV_FILIAL = SRK.RK_FILIAL%")

		BeginSql alias cAliasDyn                             
			%noparser% //nao passa pelo topconnect
			SELECT 	SRK.RK_FILIAL,  SRK.RK_MAT,     SRK.RK_PD,      SRK.RK_VALORTO, SRK.RK_PARCELA, 
					SRK.RK_VALORPA, SRK.RK_JUROANO, SRK.RK_JUROMES, SRK.RK_VLRPAGO, SRK.RK_VALORAR, 
					SRK.RK_VLSALDO, SRK.RK_DTVENC,  SRK.RK_DTMOVI,  SRK.RK_PERINI,  SRK.RK_NUMPAGO, 
					(SRK.RK_VALORPA * SRK.RK_PARCELA) VLCOMJUROS,   SRA.RA_FILIAL,  SRA.RA_MAT,     
					SRA.RA_NOME,    SRA.RA_CC,      SRV.RV_FILIAL,	 SRV.RV_COD,     SRV.RV_DESC      
			FROM 	%table:SRK% SRK
			INNER JOIN %table:SRV% SRV 
			ON		SRV.RV_FILIAL = %exp:FwxFilial("SRV")% AND 
					SRK.RK_PD		= SRV.RV_COD		 
			INNER JOIN %table:SRA% SRA 
			ON 		SRK.RK_FILIAL 	= SRA.RA_FILIAL 	AND
					SRK.RK_MAT 		= SRA.RA_MAT 		
			WHERE	%exp:cFiltro%	AND
				 	SRK.%notDel%   	AND
				  	SRA.%notDel%	AND
				  	SRV.%notDel%
			ORDER BY %exp:cOrdem%
	
		EndSql
	
		END REPORT QUERY oSection1 PARAM MV_PAR01, MV_PAR02, MV_PAR03
	
	EndIf
	
	//-- Relaciona a Section Filha (Valores Futuros) com a Section Pai (Funcionario)
	If nOrdem == 1
		//-- Matrícula x Lançamentos
		oSection2:SetParentQuery()                   
		oSection2:SetParentFilter({|cParam|RK_FILIAL+RK_MAT==cParam},{||(cAliasDyn)->RA_FILIAL+(cAliasDyn)->RA_MAT })
		oSection2:SetLineCondition({|| (cAliasDyn)->( ( RK_FILIAL $ fValidFil() )/* .And. Eval( cAcessaSRK )*/) } )
	ElseIf nOrdem == 2
		//-- C.Custo x Matrícula
		oSection2:SetParentQuery()    
		oSection2:SetParentFilter({|cParam|RA_FILIAL+RA_CC==cParam},{||(cAliasDyn)->CTT_FILIAL+(cAliasDyn)->CTT_CUSTO})
		//-- Matrícula x Lançamentos
	    oSection3:SetParentQuery()
		oSection3:SetParentFilter({|cParam|RK_FILIAL+RK_MAT==cParam},{||(cAliasDyn)->RA_FILIAL+(cAliasDyn)->RA_MAT})
		oSection3:SetLineCondition({|| (cAliasDyn)->( ( RK_FILIAL $ fValidFil() ) /*.And. Eval( cAcessaSRK )*/) } )
	ElseIf nOrdem == 3
		//-- Verba x Lançamentos 
		oSection2:SetParentQuery()
        oSection2:SetParentFilter({|cParam|RK_FILIAL+RK_PD==cParam},{||(cAliasDyn)->RK_FILIAL+(cAliasDyn)->RK_PD})
		oSection2:SetLineCondition({|| (cAliasDyn)->( RK_FILIAL $ fValidFil() ) /*.And. Eval( cAcessaSRK )*/ } )
	EndIf

#ELSE                      
	cAliasDyn 	:= "SRA"  
	cAliasSRK 	:= "SRK"
	
	MakeAdvplExpr(cPerg)  
         
	cFiltro := ""
	//-- Filial
	If !Empty(mv_par01)
		cFiltro := mv_par01
	EndIf

	//-- Matricula
	If !Empty(mv_par02) 
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += mv_par02
	EndIf

	//-- Centro de Custo
	If !Empty(mv_par03)
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += mv_par03
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta a string de Processos para Impressao                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If AllTrim( cProcessos  ) <> "*"
		cRProc := ""
		nTamCod := GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )
		For nReg := 1 to Len(cProcessos) step 5
			If Len(Subs(cProcessos,nReg,5)) < nTamCod
				cAuxPrc := Subs(cProcessos,nReg,5) + Space(nTamCod - Len(Subs(cProcessos,nReg,5)))
			Else
				cAuxPrc := Subs(cProcessos,nReg,5)
			EndIf
			cRProc += cAuxPrc
			cRProc += "#"
		Next nReg
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += 'RA_PROCES $ "' + cRProc + '"'
	EndIf

	If nOrdem == 1
		//RA_FILIAL,RA_MAT
		SRA->( dbSetOrder( RetOrdem( "SRA", "RA_FILIAL + RA_MAT" ) ) )
		cIndCond := "SRA->RA_FILIAL + SRA->RA_MAT"
	ElseIf nOrdem == 2
		//RA_FILIAL,RA_CC,RA_MAT
		SRA->( dbSetOrder( RetOrdem( "SRA", "RA_FILIAL + RA_CC + RA_MAT" ) ) )
		cIndCond := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT" 
	Endif

	oSection1:SetFilter(cFiltro, cIndCond, , "SRA") 

	cFiltro := ""
	//-- Data de Movimento
	If !Empty(mv_par04)
		cFiltro := mv_par04 + " .AND. "
	EndIf

	//-- Data de Vencimento
	If !Empty(mv_par05)
		cFiltro += mv_par05 + " .AND. "
	EndIf

	//-- Monta o as Verbas                                            ³
	If AllTrim( cVerbas  ) <> "*"
		cVerbas 	:= Alltrim(cVerbas)
		For nReg := 1 To Len(cVerbas) Step 3
			cQVerba	+= Substr(cVerbas,nReg,3)
			cQVerba 	+= "*"
		Next               
		cFiltro += 'RK_PD $ "' + cQVerba + '" .AND. '
	EndIf

	If nSaldo == 1
		cFiltro += " RK_VLSALDO	<> 0 .AND. "
	ElseIf nSaldo == 2
		cFiltro += " RK_VLSALDO == 0 .AND. "
	EndIf
             
	cFiltro += 	"((RK_PERINI > '" + cPeriodoDe + "' .and. RK_PERINI < '" + cPeriodoAte + "') .or. " + ;
 			  	" (RK_PERINI = '" + cPeriodoDe + "' .and. RK_NUMPAGO >= '" + cNroPagoDe + "') .or. " + ;
 			  	" (RK_PERINI = '" + cPeriodoAte + "' .and. RK_NUMPAGO <= '" + cNroPagoAte + "'))"

	oSection2:SetFilter(cFiltro)
	
	oSection2:Cell("VLCOMJUROS"):SetBlock({|| Val(oSection2:Cell("RK_VALORPA"):GetText()) * Val(oSection2:Cell("RK_PARCELA"):GetText())}) 

	//-- Relaciona a Section Filha (Valores Futuros) com a Section Pai (Funcionario)
	oSection2:SetRelation({|| (cAliasDyn)->RA_FILIAL + (cAliasDyn)->RA_MAT },"SRK",nSRKOrdem,.T.)
	oSection2:SetParentFilter({|cParam| (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT == cParam},{|| (cAliasDyn)->RA_FILIAL + (cAliasDyn)->RA_MAT })

	oSection1:SetLineCondition({|| (cAliasSRK)->( dbSeek( (cAliasDyn)->RA_FILIAL + (cAliasDyn)->RA_MAT ) ) .AND. (cAliasSRK)->( ( RK_FILIAL $ fValidFil() ) .And. Eval( cAcessaSRK )) } )
#ENDIF	

oSection1:Print()
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ Gp570ValidVerba()  ³ Autor ³ Tatiane Matias	  ³ Data ³ 11/07/2006     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Verbas para Impressao dos Valores Futuros - Rel. Personalisavel ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	       	 	  	 	 	 	 	 	 	      					  ³±±
±±³			 ³    	 	       	 	 	 	 			 	  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GPER570        ³	       	   	   	 	   	   	   	 	                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp570ValidVerba( )

Local lValid	:=	.F.  
            
lValid	:=	IIF ( Substr ( cVerbas , 1 , 1 ) == "*" , .T. , .F. )

IF !lValid
	lValid := fVerbas()
EndIF

IF !lValid
	lValid := IIF ( Empty ( cVerbas ) , .F. , .T. )
EndIF
     
Return lValid       




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Rep_GPER570³ Autor ³ Tania Bronzeri        ³ Data ³21/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Emissao do relatorio com TReport normal.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rep_GPER570()
Local	aArea 	:= GetArea()
Local oReport 
Private cPerg	:= "GP570F4"
Private aOrd	:={	OemToansi(STR0072)		,;	//-- "Matricula + Verba"	
					OemToAnsi(STR0073) }		//-- "C.Custo + Matricula"
Private oBreak             
Private cVerbas	:= ""
 

//-- Interface de impressao
Pergunte(cPerg,.F.)
oReport := Rep_ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 11.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Rep_ReportDef()
Local oReport 
Local oSection1
Local oSection2

DEFINE REPORT oReport NAME "GPER570" TITLE OemToAnsi(STR0009) PARAMETER cPerg ACTION {|oReport| Rep_PrintReport(oReport)} DESCRIPTION oEmToAnsi(STR0067) TOTAL IN COLUMN	// "Valores Futuros"###"Impressao de lançamentos futuros dos funcionarios."
oReport:SetLandscape(.T.)
oReport:nFontBody	:= 8
  	
	DEFINE SECTION oSection1 OF oReport TABLES "SRA", "SQB" ORDERS aOrd TITLE STR0040 TOTAL IN COLUMN // "Funcionários"
	oSection1:SetLineStyle()
	oSection1:SetAutoSize()	
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSection1 ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSection1 ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"		OF oSection1 ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"      	OF oSection1 ALIAS "SRA" 
                                        

	DEFINE SECTION oSection2 OF oSection1 TABLES "SRK", "SRV" TITLE STR0009 // " Valores Futuros "
	oSection2:AutoSize()
		
		DEFINE CELL NAME "RK_PD" 		OF oSection2 ALIAS "SRK" TITLE STR0068 			// "Verba"
		DEFINE CELL NAME "RV_DESC"		OF oSection2 ALIAS "SRV" SIZE 10
		DEFINE CELL NAME "RK_VALORTO"	OF oSection2 ALIAS "SRK" TITLE STR0040 SIZE 10 	// "Vlr. Princ."
		DEFINE CELL NAME "RK_PARCELA"	OF oSection2 ALIAS "SRK" TITLE STR0049 SIZE 2 	// "Parc."
		DEFINE CELL NAME "RK_VALORPA"	OF oSection2 ALIAS "SRK" TITLE STR0042 SIZE 10 	// "Vlr Parc."
		DEFINE CELL NAME "RK_JUROANO"	OF oSection2 ALIAS "SRK" TITLE STR0050			// "Jrs Ano"
		DEFINE CELL NAME "RK_JUROMES"	OF oSection2 ALIAS "SRK" TITLE STR0051			// "Jrs Mes"
		DEFINE CELL NAME "VLCOMJUROS"	OF oSection2 ALIAS "   " TITLE STR0041 PICTURE "@E 999,999,999.99" // "Vlr c/ Jrs"
		DEFINE CELL NAME "RK_VLRPAGO"	OF oSection2 ALIAS "SRK" TITLE STR0043 SIZE 10	// "Vlr Pago"
		DEFINE CELL NAME "RK_VALORAR"	OF oSection2 ALIAS "SRK" TITLE STR0047 SIZE 10	// "Vlr Residuo"
		DEFINE CELL NAME "RK_VLSALDO" 	OF oSection2 ALIAS "SRK" SIZE 10
		DEFINE CELL NAME "RK_DTVENC"	OF oSection2 ALIAS "SRK"
		DEFINE CELL NAME "RK_DTMOVI"	OF oSection2 ALIAS "SRK" TITLE STR0052			// "Dt. Mov."
		DEFINE CELL NAME "RK_PERINI"	OF oSection2 ALIAS "SRK" TITLE STR0053			// "Per. Ini"
		DEFINE CELL NAME "RK_NUMPAGO"	OF oSection2 ALIAS "SRK"

		TRPosition():New(oSection2,"SRV",1,{|| xFilial("SRV")+SRK->RK_PD})
		oSection2:SetCellBorder("ALL",,,.T.)
		oSection2:SetCellBorder("RIGHT")
		oSection2:SetCellBorder("LEFT")
		oSection2:SetCellBorder("BOTTOM")

	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) + " - " + oSection2:Cell("RV_DESC"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORTO") 	BREAK oBreak  TITLE OemToAnsi(STR0040) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr. Princ."
	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORPA") 	BREAK oBreak  TITLE OemToAnsi(STR0042) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr Parc."
	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("VLCOMJUROS") 	BREAK oBreak  TITLE OemToAnsi(STR0041) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr c/ Jrs"
	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VLRPAGO") 	BREAK oBreak  TITLE OemToAnsi(STR0043) PICTURE "@E 999,999,999.99" 	NO END SECTION	// "Vlr Pago"
	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VALORAR") 	BREAK oBreak  TITLE OemToAnsi(STR0047) PICTURE "@E 999,999.99" 		NO END SECTION	// "Vlr Residuo"
	DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA {|| oSection2:Cell("RK_PD"):GetValue(.T.) } CONTENT oSection2:Cell("RK_VLSALDO") 	BREAK oBreak  TITLE OemToAnsi(STR0048) PICTURE "@E 999,999,999.99"	NO END SECTION	// "Saldo"
	
Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintReport³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 11.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Rep_PrintReport(oReport)
Local oSection1 	:= oReport:Section(1)
Local oSection2 	:= oReport:Section(1):Section(1)
Local cFiltro		:= ""  
Local cOrdem		:= ""
Local cQVerba		:= ""  
Local cAcessaSRK	:= &( " { || " + ChkRH( "GPER570" , "SRK" , "2" ) + " } " )
Local cAlias		:= "" 
Local cAliasSRK		:= "" 
Local cRProc		:= ""
Local cAuxPrc 		:= ""
Local cIndCond		:= ""
Local cTitCc		:= ""
Local cTitFil 		:= ""
Local nReg			:= 0
Local nTamCod		:= 0
Local nOrdem		:= oSection1:GetOrder()  
Local nSRKOrdem		:= RetOrdem("SRK","RK_FILIAL+RK_MAT+RK_PD+DTOS(RK_DTMOVI)" )
                        
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cVerbas 		:= mv_par06												//--  Verbas 
cProcessos	:= If( Empty(mv_par07),"", AllTrim(mv_par07) )				//--  Processos para Impressao
nSaldo		:= mv_par08													//--  Opcao Impressao Saldo
cPeriodoDe	:= mv_par09		  											//--  Periodo De
cNroPagoDe	:= mv_par10													//--  Numero de Pagamento De
cPeriodoAte	:= mv_par11		  											//--  Periodo Ate
cNroPagoAte	:= mv_par12		  											//--  Numero de Pagamento Ate

If nOrdem == 2 
	DEFINE BREAK oBreakCC OF oReport WHEN  oSection1:Cell("RA_CC") TITLE STR0070 //"Total do Centro de Custo "
		DEFINE FUNCTION NAME "CVALORTO" FROM oSection2:Cell("RK_VALORTO") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0040) PICTURE "@E 999,999.99"           	//"Vlr.Princ."
		DEFINE FUNCTION NAME "CVALORPA" FROM oSection2:Cell("RK_VALORPA") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0042) PICTURE "@E 999,999.99"         	//"Vlr.Parc."
		DEFINE FUNCTION NAME "CVLCJURS" FROM oSection2:Cell("VLCOMJUROS") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0041) PICTURE "@E 99,999,999,999.99"  	//"Vlr.c/Jrs."
		DEFINE FUNCTION NAME "CVLRPAGO" FROM oSection2:Cell("RK_VLRPAGO") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0043) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Pago"
		DEFINE FUNCTION NAME "CVALORAR" FROM oSection2:Cell("RK_VALORAR") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0047) PICTURE "@E 99,999,999,999.99"  	//"Vlr.Residuo"
		DEFINE FUNCTION NAME "CVLSALDO" FROM oSection2:Cell("RK_VLSALDO") FUNCTION SUM     BREAK oBreakCC NO END SECTION NO END REPORT TITLE OemToAnsi(STR0048) PICTURE "@E 99,999,999,999.99"  	//"Saldo"
		oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0070)+" "+x})	//"Total do Centro de Custo"
    	oBreakCc:SetTotalText({||cTitCC})
    	oBreakCc:SetTotalInLine(.F.)                                                                
EndIf

DEFINE BREAK oBreak OF oReport WHEN oSection1:Cell("RA_FILIAL") TITLE STR0021		// "Total da Filial"
	DEFINE FUNCTION FROM oSection2:Cell("RK_VALORTO") FUNCTION SUM BREAK oBreak NO END SECTION
	DEFINE FUNCTION FROM oSection2:Cell("RK_VALORPA") FUNCTION SUM BREAK oBreak NO END SECTION
	DEFINE FUNCTION FROM oSection2:Cell("VLCOMJUROS") FUNCTION SUM BREAK oBreak NO END SECTION
	DEFINE FUNCTION FROM oSection2:Cell("RK_VLRPAGO") FUNCTION SUM BREAK oBreak NO END SECTION
	DEFINE FUNCTION FROM oSection2:Cell("RK_VALORAR") FUNCTION SUM BREAK oBreak NO END SECTION
	DEFINE FUNCTION FROM oSection2:Cell("RK_VLSALDO") FUNCTION SUM BREAK oBreak NO END SECTION

	oBreak:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0021)+": "+x}) //"Total da Filial"
	oBreak:SetTotalText({||cTitFil})
                       
                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cAlias 		:= GetNextAlias()
	cAliasSRK 	:= cAlias

	MakeSqlExpr(cPerg)

	cFiltro := ""
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Gerar lista de Itens dos Processos.  										  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If AllTrim( cProcessos  ) <> "*"
		nTamCod := GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )
		For nReg := 1 to Len(cProcessos) step 5
			If Len(Subs(cProcessos,nReg,5)) < nTamCod
				cAuxPrc := Subs(cProcessos,nReg,5) + Space(nTamCod - Len(Subs(cProcessos,nReg,5)))
			Else
				cAuxPrc := Subs(cProcessos,nReg,5)
			EndIf
			cRProc += "'" + cAuxPrc + "',"
		Next nReg
		cRProc := Substr( cRProc, 1, Len(cRProc)-1)
        If !Empty(cRProc)
			cFiltro += " SRA.RA_PROCES  IN (" + cRProc + ") AND "
		Endif	
	EndIf         

	//-- Monta o as Verbas                                            ³
	If AllTrim( cVerbas  ) <> "*"
		cVerbas := Alltrim(cVerbas)
		cQVerba := ""
		For nReg := 1 To Len(cVerbas) Step 3
			cQVerba += "'"+Subs(cVerbas,nReg,3)+"'"
			If ( nReg+3 ) <= Len(cVerbas)
				cQVerba += "," 
			Endif
		Next                  
		If !Empty(cQVerba)
			cFiltro += "RK_PD IN (" + cQVerba + ") AND "
		EndIf
	EndIf  
	               
	If nSaldo == 1
		cFiltro += " RK_VLSALDO	<> 0 AND "
	ElseIf nSaldo == 2
		cFiltro += " RK_VLSALDO = 0 AND "
	EndIf             
	
	cFiltro += " ((SRK.RK_PERINI BETWEEN '" + cPeriodoDe + "' AND '" + cPeriodoAte + "') OR " + ;
 			  	" (SRK.RK_PERINI = '" + cPeriodoDe + "' AND SRK.RK_NUMPAGO >= '" + cNroPagoDe + "') OR " + ;
 			  	" (SRK.RK_PERINI = '" + cPeriodoAte + "' AND SRK.RK_NUMPAGO <= '" + cNroPagoAte + "'))"

	cFiltro := "%" + cFiltro + "%"
	
	If nOrdem == 1
		cOrdem += "%RA_FILIAL,RA_MAT,RK_PD,RK_DTMOVI%"			//Matricula + Verba
	ElseIf nOrdem == 2
		cOrdem += "%RA_FILIAL,RA_CC,RA_MAT,RK_PD,RK_DTMOVI%"	//Centro de Custo + Matricula
	EndIf

	BEGIN REPORT QUERY oSection1

	BeginSql alias cAlias                             
		%noparser% //nao passa pelo topconnect
		SELECT 	RA_FILIAL,  RA_MAT,     RA_NOME,    RA_CC,      RK_FILIAL, RK_MAT,      RK_PD,      RV_DESC, 
				RK_VALORTO, RK_PARCELA, RK_VALORPA, RK_JUROANO, RK_JUROMES, RK_VLRPAGO, RK_VALORAR, 
				RK_VLSALDO, RK_DTVENC,  RK_DTMOVI,  RK_PERINI,  RK_NUMPAGO,
				(RK_VALORPA * RK_PARCELA) VLCOMJUROS

		FROM %table:SRK% SRK
			INNER JOIN %table:SRV% SRV 
			ON		SRV.RV_FILIAL = %exp:FwxFilial("SRV")% AND 
					SRK.RK_PD		= SRV.RV_COD		 
			INNER JOIN %table:SRA% SRA 
			ON 		SRK.RK_FILIAL 	= SRA.RA_FILIAL 	AND
					SRK.RK_MAT 		= SRA.RA_MAT        
		WHERE  	%exp:cFiltro%                   	AND
			 	SRA.%notDel%   						AND
			  	SRK.%notDel%						AND
			  	SRV.%notDel%

		ORDER BY %exp:cOrdem%

	EndSql

	END REPORT QUERY oSection1 PARAM mv_par01, mv_par02, mv_par03

	//-- Relaciona a Section Filha (Valores Futuros) com a Section Pai (Funcionario)
	oSection2:SetParentQuery()
	oSection2:SetParentFilter({|cParam| (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT == cParam},{|| (cAlias)->RA_FILIAL + (cAlias)->RA_MAT })

	oSection1:SetLineCondition({|| (cAliasSRK)->( ( RK_FILIAL $ fValidFil() ) .And. Eval( cAcessaSRK )) } )
#ELSE                      
	cAlias 		:= "SRA"  
	cAliasSRK 	:= "SRK"
	
	MakeAdvplExpr(cPerg)  
         
	cFiltro := ""
	//-- Filial
	If !Empty(mv_par01)
		cFiltro := mv_par01
	EndIf

	//-- Matricula
	If !Empty(mv_par02) 
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += mv_par02
	EndIf

	//-- Centro de Custo
	If !Empty(mv_par03)
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += mv_par03
	EndIf

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta a string de Processos para Impressao                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If AllTrim( cProcessos  ) <> "*"
		cRProc := ""
		nTamCod := GetSx3Cache( "RCJ_CODIGO" , "X3_TAMANHO" )
		For nReg := 1 to Len(cProcessos) step 5
			If Len(Subs(cProcessos,nReg,5)) < nTamCod
				cAuxPrc := Subs(cProcessos,nReg,5) + Space(nTamCod - Len(Subs(cProcessos,nReg,5)))
			Else
				cAuxPrc := Subs(cProcessos,nReg,5)
			EndIf
			cRProc += cAuxPrc
			cRProc += "#"
		Next nReg
		If !Empty(cFiltro)
			cFiltro += " .AND. "			
		EndIf
		cFiltro += 'RA_PROCES $ "' + cRProc + '"'
	EndIf

	If nOrdem == 1
		//RA_FILIAL,RA_MAT
		SRA->( dbSetOrder( RetOrdem( "SRA", "RA_FILIAL + RA_MAT" ) ) )
		cIndCond := "SRA->RA_FILIAL + SRA->RA_MAT"
	ElseIf nOrdem == 2
		//RA_FILIAL,RA_CC,RA_MAT
		SRA->( dbSetOrder( RetOrdem( "SRA", "RA_FILIAL + RA_CC + RA_MAT" ) ) )
		cIndCond := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT" 
	Endif

	oSection1:SetFilter(cFiltro, cIndCond, , "SRA") 

	cFiltro := ""
	//-- Data de Movimento
	If !Empty(mv_par04)
		cFiltro := mv_par04 + " .AND. "
	EndIf

	//-- Data de Vencimento
	If !Empty(mv_par05)
		cFiltro += mv_par05 + " .AND. "
	EndIf

	//-- Monta o as Verbas                                            ³
	If AllTrim( cVerbas  ) <> "*"
		cVerbas 	:= Alltrim(cVerbas)
		For nReg := 1 To Len(cVerbas) Step 3
			cQVerba	+= Substr(cVerbas,nReg,3)
			cQVerba 	+= "*"
		Next               
		cFiltro += 'RK_PD $ "' + cQVerba + '" .AND. '
	EndIf

	If nSaldo == 1
		cFiltro += " RK_VLSALDO	<> 0 .AND. "
	ElseIf nSaldo == 2
		cFiltro += " RK_VLSALDO == 0 .AND. "
	EndIf
             
	cFiltro += 	"((RK_PERINI > '" + cPeriodoDe + "' .and. RK_PERINI < '" + cPeriodoAte + "') .or. " + ;
 			  	" (RK_PERINI = '" + cPeriodoDe + "' .and. RK_NUMPAGO >= '" + cNroPagoDe + "') .or. " + ;
 			  	" (RK_PERINI = '" + cPeriodoAte + "' .and. RK_NUMPAGO <= '" + cNroPagoAte + "'))"

	oSection2:SetFilter(cFiltro)
	
	oSection2:Cell("VLCOMJUROS"):SetBlock({|| Val(oSection2:Cell("RK_VALORPA"):GetText()) * Val(oSection2:Cell("RK_PARCELA"):GetText())}) 

	//-- Relaciona a Section Filha (Valores Futuros) com a Section Pai (Funcionario)
	oSection2:SetRelation({|| (cAlias)->RA_FILIAL + (cAlias)->RA_MAT },"SRK", nSRKOrdem,.T.)
	oSection2:SetParentFilter({|cParam| (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT == cParam},{|| (cAlias)->RA_FILIAL + (cAlias)->RA_MAT })

	oSection1:SetLineCondition({|| (cAliasSRK)->( dbSeek( (cAlias)->RA_FILIAL + (cAlias)->RA_MAT ) ) .AND. (cAliasSRK)->( ( RK_FILIAL $ fValidFil() ) .And. Eval( cAcessaSRK )) } )
#ENDIF	

oSection1:Print()  
	
Return





