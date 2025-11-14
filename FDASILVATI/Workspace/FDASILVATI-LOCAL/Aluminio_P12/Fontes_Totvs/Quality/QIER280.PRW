#INCLUDE "QIER280.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

#DEFINE TAMANHO_ATUAL 1
#DEFINE TAMANHO_MIN   3
#DEFINE TAMANHO_MAX   4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ QIER280  ³ Autor ³ Cleber Souza          ³ Data ³ 31/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio Fornecedores Avaliados mod. Insp. Entrada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaQie                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³ 		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Qier280()

Local oReport	

Private cPerg    	:= "QER280"
Private cQEV_PRODUT := ""
Private cQEV_FORNEC := "" 
Private cLoja       := ""
Private cQEV_IQI  	:= ""
Private cQEV_IQIA 	:= ""
Private cQEV_IQF  	:= ""
Private cQEV_IQFA 	:= ""
Private cQEV_IQS  	:= ""
Private cQEV_ANO  	:= ""
Private cQEV_MES  	:= ""      

If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()
 	oReport:PrintDialog()
Else
	Qier280R3()
EndIf   

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ReportDef  ºAutor  ³Cleber Souza        º Data ³  31/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicoes do relatorio de Formulas R4.		              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER280                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local cPrograma  	:="QIER280"
Local cDesc1  	 	:=STR0001  // "Este relatorio relaciona os Fornecedores de cada Produto,"
Local cDesc2  	 	:=STR0002	// "informando seus índices de avaliação." 
Local cTitulo    	:=STR0003  // "FORNECEDORES AVALIADOS" 

DEFINE REPORT oReport NAME cPrograma TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)

DEFINE SECTION oSection1 OF oReport TITLE TitSX3("A5_PRODUTO")[1] LINE STYLE
DEFINE CELL NAME "cProduto"  OF oSection1 SIZE 30  TITLE  AllTrim(TitSx3("A5_PRODUTO")[1])  		 

DEFINE SECTION oSection2 OF oReport TABLES "QEV" TITLE STR0008
DEFINE CELL NAME "cFornecedor"  OF oSection2 SIZE TamSx3("A2_NREDUZ")[1] 	TITLE  AllTrim(TitSX3("A2_NREDUZ")[1]) 		BLOCK {||POSICIONE('SA2',1,xFilial('SA2')+cQEV_FORNEC,'A2_NREDUZ')  }		 
DEFINE CELL NAME "cFR"			OF oSection2 SIZE TamSx3("A5_FABREV")[1]   	TITLE  Subst(TitSx3("A5_FABREV")[1],1,3)	BLOCK {||POSICIONE('SA5',2,xFilial('SA5')+cQEV_PRODUT+cQEV_FORNEC+cLoja ,'A5_FABREV') }  		 
DEFINE CELL NAME "cCodFor"  	OF oSection2 SIZE TamSx3("A5_FORNECE")[1]+TamSx3("A5_FORNECE")[1]  	TITLE  TitSx3("A5_LOJA")[1]  		 	BLOCK {||Alltrim(POSICIONE('SA5',2,xFilial('SA5')+cQEV_PRODUT+cQEV_FORNEC+cLoja ,'A5_FORNECE'))+" - "+SA5->A5_LOJA }  		 
DEFINE CELL NAME "cNivel"	  	OF oSection2 SIZE TamSx3("QEG_NIVEL")[1]  	TITLE  Subs(TitSx3("QEG_NIVEL")[1],1,15)  		 	
DEFINE CELL NAME "cQEV_IQI"	  	OF oSection2 SIZE TamSx3("QEV_IQI")[1] 		TITLE  AllTrim(TitSX3("QEV_IQI")[1]) 	BLOCK {|| IIF(cQEV_IQI==999.99 ,"N/A",AllTrim(Str(cQEV_IQI)))}
DEFINE CELL NAME "cQEV_IQIA"	OF oSection2 SIZE TamSx3("QEV_IQIA")[1] 	TITLE  AllTrim(TitSX3("QEV_IQIA")[1]) 	BLOCK {|| IIF(cQEV_IQIA==999.99,"N/A",AllTrim(Str(cQEV_IQIA)))}
DEFINE CELL NAME "cQEV_IQF"	  	OF oSection2 SIZE TamSx3("QEV_IQF")[1] 		TITLE  AllTrim(TitSX3("QEV_IQF")[1]) 	BLOCK {|| IIF(cQEV_IQF==999.99 ,"N/A",AllTrim(Str(cQEV_IQF)))}
DEFINE CELL NAME "cQEV_IQFA"	OF oSection2 SIZE TamSx3("QEV_IQFA")[1] 	TITLE  AllTrim(TitSX3("QEV_IQFA")[1]) 	BLOCK {|| IIF(cQEV_IQFA==999.99,"N/A",AllTrim(Str(cQEV_IQFA)))}
DEFINE CELL NAME "cQEV_IQS"	  	OF oSection2 SIZE TamSx3("QEV_IQS")[1] 		TITLE  AllTrim(TitSX3("QEV_IQS")[1]) 	BLOCK {|| IIF(cQEV_IQS==999.99 ,"N/A",AllTrim(Str(cQEV_IQS)))}
DEFINE CELL NAME "cRef"		  	OF oSection2 SIZE 7						  	TITLE  STR0007  // "Ref. "  

Return(oReport) 		 	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Cleber Souza		 º Data ³  31/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao relatorio R4.                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER280                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)   

Local oSection1    := oReport:Section(1)
Local oSection2    := oReport:Section(2)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Guarda aquivo e indices correntes    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias	:= Alias()
Local nOldOrder := IndexOrd()
Local nOldSA5 	:= 0 
Local nOldSA2   := 0
Local nOldQEV   := 0
Local nOldQE6   := 0
Local nOldQEG   := 0
Local nRecAnt   := 0
Local nRec 	  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando areas de trabalho                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA5")             // PRODUTOxFORNECEDOR
nOldSA5 := SA5->(IndexOrd())
SA5->(dbSetOrder(2))                      // Filial/Produto/fornecedor/loja
dbSelectArea("SA2")             // Cadastro de Fornecedor
nOldSA2 := SA2->(IndexOrd())
SA2->(dbSetOrder(1))                     // Filial/Codigo/Loja
dbSelectArea("QEV")             // Relatorio de Indice de Qualidade
nOldQEV := QEV->(IndexOrd())
QEV->(dbSetOrder(4))                      // Filial/Fornecedor/Produto/Ano/Mes
dbSelectArea("QE6")             // Cadastro de Produto
nOldQE6 := QE6->(IndexOrd())
QE6->(dbSetOrder(1))                      // Filial/Codigo
dbSelectArea("QEG")             // Classes e Situacao Fornecedores
nOldQEG := QEG->(IndexOrd())
QEG->(dbSetOrder(1))                     // Filial/Stuacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01			  // Produto de   						 ³
//³ mv_par02			  // Produto ate    	    			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

dbSelectArea("QEV")                //Seleciona arquivo de Prod X Forn
QEV->(dbSeek(xFilial("QEV")+mv_par01,.T.))
oReport:SetMeter(QEV->(RecCount()))

While QEV->(!Eof()) .and. QEV->QEV_PRODUT <= mv_par02 ;
				.And. xFilial("QEV") == QEV->QEV_FILIAL
	
	If oReport:Cancel()
		Exit
	EndIf
	oReport:IncMeter()	

	cQEV_PRODUT := QEV->QEV_PRODUT
	cQEV_FORNEC := QEV->QEV_FORNEC
	
	While cQEV_PRODUT == QEV->QEV_PRODUT .And. ;
				cQEV_FORNEC == QEV->QEV_FORNEC .And. !QEV->(Eof())
		cQEV_IQI  := QEV->QEV_IQI
		cQEV_IQIA := QEV->QEV_IQIA
		cQEV_IQIA := QEV->QEV_IQIA
		cQEV_IQF  := QEV->QEV_IQF
		cQEV_IQFA := QEV->QEV_IQFA
		cQEV_IQS  := QEV->QEV_IQS
		cQEV_ANO  := QEV->QEV_ANO
		cQEV_MES  := QEV->QEV_MES
		
		QEV->(dbSkip())

	EndDo
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Cadastro de produto                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	dbSelectArea("QE6")
  	QE6->(dbSeek(xFilial("QE6")+cQEV_PRODUT))
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Fornecedores                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA2")
  	If !SA2->(dbSeek(xFilial("SA2")+cQEV_FORNEC))
		dbSelectArea("QEV")
		Loop
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo Fornc./Prod.       			           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA5->(dbSetOrder(2))
	SA5->(dbSeek(xFilial("SA5")+cQEV_PRODUT+cQEV_FORNEC)) 
	cLoja := SA5->A5_LOJA

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Classe Fornc./Prod.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QEG")             // Classes e Situacao Fornecedores
	QEG->(dbSeek(xFilial("QEG")+SA5->A5_SITU)) 
	
	oSection1:Init()   
	oReport:SkipLine(2)	
	oSection1:Cell("cProduto"):SetValue(AllTrim(SA5->A5_PRODUTO)+" - "+AllTrim(QE6->QE6_DESCPO))
	oSection1:PrintLine()
	oSection1:Finish()
	
	oSection2:Init()    
	
	oSection2:Cell("cNivel"):SetValue(QEG->QEG_NIVEL)
	oSection2:Cell("cRef"):SetValue(cQEV_MES+"/"+cQEV_ANO)

	oSection2:PrintLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem outras lojas do mesmo fornecedor, amarrados ³
	//³ ao mesmo Produto: mostra somente a Situacao                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	SA5->(dbSkip())
	While SA5->A5_FORNECE == cQEV_FORNEC .And. ;
			SA5->A5_PRODUTO == cQEV_PRODUTO .And. ;
			SA5->A5_FILIAL  == xFilial("SA5") .And. !Eof()			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona arquivo de Classe Fornc./Prod.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QEG")             // Classes e Situacao Fornecedores
	    QEG->(dbSeek(xFilial("QEG")+SA5->A5_SITU))
        
		cLoja := SA5->A5_LOJA
		
		oSection2:Cell("cFornecedor"):HIDE()
		oSection2:Cell("cQEV_IQI"):HIDE()
		oSection2:Cell("cQEV_IQIA"):HIDE()
		oSection2:Cell("cQEV_IQF"):HIDE()
		oSection2:Cell("cQEV_IQFA"):HIDE()
		oSection2:Cell("cQEV_IQS"):HIDE()
		oSection2:Cell("cRef"):HIDE()
	    oSection2:Cell("cFR"):SHOW()
	    oSection2:Cell("cCodFor"):SHOW()
	    oSection2:Cell("cNivel"):SHOW()

	    //oSection2:Cell("cFR"):SetValue(AllTrim(SA5->A5_FABREV))
	    //oSection2:Cell("cCodFor"):SetValue(AllTrim(SA5->A5_FORNECE)+"-"+SA5->A5_LOJA)
	    oSection2:Cell("cNivel"):SetValue(QEG->QEG_NIVEL)
		
		nRecAnt := SA5->(Recno())
		oSection2:PrintLine()
		nRec :=  SA5->(Recno())
		If nRecAnt <> nRec
			SA5->(dbSkip())
		EndIf	
		
		SA5->(dbSkip())
	EndDo
    
	oSection2:Cell("cFornecedor"):SHOW()
	oSection2:Cell("cQEV_IQI"):SHOW()
	oSection2:Cell("cQEV_IQIA"):SHOW()
	oSection2:Cell("cQEV_IQF"):SHOW()
	oSection2:Cell("cQEV_IQFA"):SHOW()
	oSection2:Cell("cQEV_IQS"):SHOW()
	oSection2:Cell("cRef"):SHOW()
	oSection2:Finish()
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obs. O dbSkip ja foi dado no while antes da impressao        ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	dbSelectArea("QEV")                //Seleciona arquivo de Prod X Forn
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o arq anterior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA5")             // PRODUTOxFORNECEDOR
SA5->(dbSetOrder(nOldSA5))      // Filial/Produto/fornecedor/loja
dbSelectArea("SA2")             // Cadastro de Fornecedor
SA2->(dbSetOrder(nOldSA2))             // Filial/Codigo/Loja
dbSelectArea("QEV")             // Relatorio de Indice de Qualidade
QEV->(dbSetOrder(nOldQEV))             // Filial/Fornecedor/Produto/Ano/Mes
dbSelectArea("QE6")             // Cadastro de Produto
QE6->(dbSetOrder(nOldQE6))             // Filial/Codigo
dbSelectArea("QEG")             // Classes e Situacao Fornecedores
QEG->(dbSetOrder(nOldQEG))             // Filial/Stuacao

dbSelectArea(cAlias)
dbSetOrder(nOldOrder)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ QIER280  ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 17/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio Fornecedores Avaliados mod. Insp. Entrada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaQie                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Antonio     ³13/12/99³ÄÄÄÄÄÄ³ Ajustes na utilizacao da Cabec.          ³±±
±±³Antonio     ³10/01/00³------³ Ajustar Lay-out para mudan‡as de tam.    ³±±
±±³            ³        ³------³  no c¢digo do fornecedor.                ³±±
±±³Paulo Em¡dio³22/05/00³------³ Inclusao do parametro lEnd na RptStatus  ³±±
±±³Paulo Emidio³29/9/00 ³------³ Alteracao na exibicao de caracteres inva-³±±
±±³            ³        ³      ³ lidos.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Qier280R3()
Local wnrel   := "QIER280"
Local cString := "QEK"
Local cDesc1  := STR0001  // "Este relatorio relaciona os Fornecedores de cada Produto,"
Local cDesc2  := STR0002	// "informando seus índices de avaliação." 
Local cDesc3  := ""

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o SetPrint ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTitulo  := STR0003 // "FORNECEDORES AVALIADOS"
Local cTamanho := "M"
Local nLargura := 132

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Guarda aquivo e indices correntes    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias	:= Alias()
Local nOldOrder := IndexOrd()
Local nOldSA5 	:= 0 
Local nOldSA2   := 0
Local nOldQEV   := 0
Local nOldQE6   := 0
Local nOldQEG   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas pela fun‡„o SetDefault    ³
//³  e SetPrint                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cPerg    := "QER280"
Private aReturn  := {STR0004, 1,STR0005,  1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private nLastKey := 0 
Private lEnd     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando areas de trabalho                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA5")             // PRODUTOxFORNECEDOR
nOldSA5 := SA5->(IndexOrd())
SA5->(dbSetOrder(2))                      // Filial/Produto/fornecedor/loja
dbSelectArea("SA2")             // Cadastro de Fornecedor
nOldSA2 := SA2->(IndexOrd())
SA2->(dbSetOrder(1))                     // Filial/Codigo/Loja
dbSelectArea("QEV")             // Relatorio de Indice de Qualidade
nOldQEV := QEV->(IndexOrd())
QEV->(dbSetOrder(4))                      // Filial/Fornecedor/Produto/Ano/Mes
dbSelectArea("QE6")             // Cadastro de Produto
nOldQE6 := QE6->(IndexOrd())
QE6->(dbSetOrder(1))                      // Filial/Codigo
dbSelectArea("QEG")             // Classes e Situacao Fornecedores
nOldQEG := QEG->(IndexOrd())
QEG->(dbSetOrder(1))                     // Filial/Stuacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01			  // Produto de   						 ³
//³ mv_par02			  // Produto ate    	    			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
If nLastKey == 27
   Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se apertou o botao cancela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey == 27
	Return Nil
EndIf
	
SetDefault(aReturn,cString)

If nLastKey == 27
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprimindo relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd|A280Imp(@lEnd,wnrel,cTitulo,cTamanho,nLargura)},OemToAnsi(cTitulo))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o arq anterior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA5")             // PRODUTOxFORNECEDOR
SA5->(dbSetOrder(nOldSA5))      // Filial/Produto/fornecedor/loja
dbSelectArea("SA2")             // Cadastro de Fornecedor
SA2->(dbSetOrder(nOldSA2))             // Filial/Codigo/Loja
dbSelectArea("QEV")             // Relatorio de Indice de Qualidade
QEV->(dbSetOrder(nOldQEV))             // Filial/Fornecedor/Produto/Ano/Mes
dbSelectArea("QE6")             // Cadastro de Produto
QE6->(dbSetOrder(nOldQE6))             // Filial/Codigo
dbSelectArea("QEG")             // Classes e Situacao Fornecedores
QEG->(dbSetOrder(nOldQEG))             // Filial/Stuacao

dbSelectArea(cAlias)
dbSetOrder(nOldOrder)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ A280Imp  ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 17/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime o relatorio de Fornc. Avaliados                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIER280                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A280Imp(lEnd,wnrel,cTitulo,cTamanho,nLargura)
Local cbTxt     := Space(10)
Local cbCont    := 00
Local cCabec1   := STR0003 // "Fornecedores Avaliados"
Local cCabec2   := ""
Local cNomeProg := "QIER280"
Local nPosIQI   := 0
Local nPosIQIA  := 0
Local nPosIQF   := 0
Local nPosIQFA  := 0
Local nPosIQS   := 0
Local nPosRef   := 0
Local cDetalhe  := ""
Local aTamSXG   := TamSXG("001")
Local aTamSXG2  := TamSXG("002")

Private li      := 80
Private m_pag   := 1 

dbSelectArea("QEV")                //Seleciona arquivo de Prod X Forn
QEV->(dbSeek(xFilial("QEV")+mv_par01,.T.))

SetRegua(QEV->(RecCount()))

While QEV->(!Eof()) .and. QEV->QEV_PRODUT <= mv_par02 ;
				.And. xFilial("QEV") == QEV->QEV_FILIAL
	
	If LastKey() == 286 
		lEnd := .T.
	EndIf
	
	If lEnd
		@ PRow()+1 ,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf 

	IncRegua()
	
	dbSelectArea("QEV")

	cQEV_PRODUT := QEV->QEV_PRODUT
	cQEV_FORNEC := QEV->QEV_FORNEC
	
	While cQEV_PRODUT == QEV->QEV_PRODUT .And. ;
				cQEV_FORNEC == QEV->QEV_FORNEC .And. !QEV->(Eof())
		cQEV_IQI  := QEV->QEV_IQI
		cQEV_IQIA := QEV->QEV_IQIA
		cQEV_IQIA := QEV->QEV_IQIA
		cQEV_IQF  := QEV->QEV_IQF
		cQEV_IQFA := QEV->QEV_IQFA
		cQEV_IQS  := QEV->QEV_IQS
		cQEV_ANO  := QEV->QEV_ANO
		cQEV_MES  := QEV->QEV_MES
		
		QEV->(dbSkip())

	EndDo
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Cadastro de produto                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	dbSelectArea("QE6")
  	QE6->(dbSeek(xFilial("QE6")+cQEV_PRODUT))
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Fornecedores                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA2")
  	If !SA2->(dbSeek(xFilial("SA2")+cQEV_FORNEC))
		dbSelectArea("QEV")
		Loop
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Cadastro de produto                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodigo  := ""
	cProduto := ""
	cFabRev  := ""
	dbSelectArea("SA5")
  	If SA5->(dbSeek(xFilial("SA5")+cQEV_PRODUT+cQEV_FORNEC))
		cFabRev  := AllTrim(SA5->A5_FABREV)
 		cCodigo  := AllTrim(SA5->A5_FORNECE)+" - "+SA5->A5_LOJA
		cProduto := AllTrim(SA5->A5_PRODUTO)+" - "+AllTrim(QE6->QE6_DESCPO)
 	EndIf
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona arquivo de Classe Fornc./Prod.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QEG")             // Classes e Situacao Fornecedores
   QEG->(dbSeek(xFilial("QEG")+SA5->A5_SITU))
	
	If aTamSXG[TAMANHO_ATUAL] != aTamSXG[TAMANHO_MIN] .Or. ;
		aTamSXG2[TAMANHO_ATUAL] != aTamSXG2[TAMANHO_MIN]
		
		//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901		
		//0         1         2         3         4         5         6         7         8         9        10        11        12        13                  
		//Produto.......: "+SA5->A5_PRODUTO+"-"+QE6->QE6_DESC
  		//Fornecedor           F/R Codigo                       Situacao        IQI       IQI-A     IQF       IQF-A     IQS       Ref.        
		//-------------------- --- ---------------------------- --------------- --------- --------- --------- --------- --------- ------------
		//01234567890123456789  0  012345678901234567890 - 9999 012345678901234 012345    012345    012345    012345    012345    mm/yyyy
		//-------------------- --- ---------------------------- --------------- --------- --------- --------- --------- --------- ------------
		nPosSit  := 54
		nPosIQI  := 70
		nPosIQIA := 80
		nPosIQF  := 90
		nPosIQFA := 100
		nPosIQS  := 110
		nPosRef  := 120
		cDetalhe := "-------------------- --- ---------------------------- --------------- --------- --------- --------- --------- --------- ------------"
	Else
		//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901		
		//0         1         2         3         4         5         6         7         8         9        10        11        12        13                  
		//Produto.......: "+SA5->A5_PRODUTO+"-"+QE6->QE6_DESC
  		//Fornecedor           F/R Codigo       Situacao        IQI          IQI-A        IQF          IQF-A        IQS          Ref.    
		//-------------------- --- ------------ --------------- ------------ ------------ ------------ ------------ ------------ ------------
		//01234567890123456789  0  012345-99    012345678901234 012345       012345       012345       012345       012345       mm/yyyy
		//-------------------- --- ------------ --------------- ------------ ------------ ------------ ------------ ------------ ------------
		nPosSit  := 38
		nPosIQI  := 54
		nPosIQIA := 67
		nPosIQF  := 80
		nPosIQFA := 93
		nPosIQS  := 106
		nPosRef  := 119
		cDetalhe := "-------------------- --- ------------ --------------- ------------ ------------ ------------ ------------ ------------ -------"
	EndIf
	
	If li > 48 //  + 3 + 2 + 1 + 1 linhas que devem ser impressas no mesmo bloco
 		Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho)
	Else
		li := li + 3
	EndIf
 			 	
	@ li,000 PSAY AllTrim(TitSx3("A5_PRODUTO")[1])+": "+cProduto // 

	li := li + 2

	@ li,000      PSAY TitSX3("A2_NREDUZ")[1]             // Fornecedor
	@ li,021      PSAY Subst(TitSx3("A5_FABREV")[1],1,3)  // F/R
	@ li,025      PSAY TitSx3("A5_FORNECE")[1]            // Cod. Fornecedor
	@ li,nPosSit  PSAY Subs(TitSx3("QEG_NIVEL")[1],1,15)  // Situacao
	@ li,nPosIQI  PSAY Subs(TitSx3("QEV_IQI")[1],1,9)     // IQI
	@ li,nPosIQIA PSAY Subs(TitSx3("QEV_IQIA")[1],1,9)    // IQIA
	@ li,nPosIQF  PSAY Subs(TitSx3("QEV_IQF")[1],1,9)     // IQF
	@ li,nPosIQFA PSAY Subs(TitSx3("QEV_IQFA")[1],1,9)    // IQFA
	@ li,nPosIQS  PSAY Subs(TitSx3("QEV_IQS")[1],1,9)     // IQS
	@ li,nPosRef  PSAY STR0007  // "Ref. " 
		
	li := li + 1
	@Li,000 PSAY cDetalhe // "-------------------- --- ------------ --------------- ------------ ------------ ------------ ------------ ------------ -------"

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Imprimindo Fornecedores com as respectivas notas - 1§ linha  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li := li + 1 
	@ li,000      PSAY SA2->A2_NREDUZ
	@ li,022      PSAY cFabRev 
	@ li,025      PSAY cCodigo 
    @ li,nPosSit  PSAY QEG->QEG_NIVEL
   @ li,nPosIQI  PSAY IIF(cQEV_IQI==999.99,"N/A",AllTrim(Str(cQEV_IQI)))
	@ li,nPosIQIA PSAY IIF(cQEV_IQIA==999.99,"N/A",AllTrim(Str(cQEV_IQIA)))
	@ li,nPosIQF  PSAY IIF(cQEV_IQF==999.99,"N/A",AllTrim(Str(cQEV_IQF)))	
	@ li,nPosIQFA PSAY IIF(cQEV_IQFA==999.99,"N/A",AllTrim(Str(cQEV_IQFA)))
	@ li,nPosIQS  PSAY IIF(cQEV_IQS==999.99,"N/A",AllTrim(Str(cQEV_IQS)))
	@ li,nPosRef  PSAY cQEV_MES+"/"+cQEV_ANO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem outras lojas do mesmo fornecedor, amarrados ³
	//³ ao mesmo Produto: mostra somente a Situacao                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	SA5->(dbSkip())
	While SA5->A5_FORNECE == cQEV_FORNEC .And. ;
			SA5->A5_PRODUTO == cQEV_PRODUTO .And. ;
			SA5->A5_FILIAL  == xFilial("SA5") .And. !Eof()			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona arquivo de Classe Fornc./Prod.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QEG")             // Classes e Situacao Fornecedores
	    QEG->(dbSeek(xFilial("QEG")+SA5->A5_SITU))

		dbSelectArea("SA5")
		cFabRev  := AllTrim(SA5->A5_FABREV)
		cCodigo  := AllTrim(SA5->A5_FORNECE)+"-"+SA5->A5_LOJA
	
		li := li + 1	
		If li > 55
 			Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho)
		EndIf
		@ li,022 PSAY cFabRev
		@ li,025 PSAY cCodigo
		@ li,038 PSAY QEG->QEG_NIVEL 		
		SA5->(dbSkip())
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obs. O dbSkip ja foi dado no while antes da impressao        ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	dbSelectArea("QEV")                //Seleciona arquivo de Prod X Forn
EndDo

If li != 80
	Roda(cbCont,cbTxt)
EndIf

If aReturn[5] == 1           // relatorio em tela
   Set Printer To
   dbCommitAll()
   Ourspool(wnrel)
EndIf

MS_FLUSH()

Return .T.
