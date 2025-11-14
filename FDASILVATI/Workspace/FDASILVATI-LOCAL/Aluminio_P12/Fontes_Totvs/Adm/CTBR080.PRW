#Include "Ctbr080.Ch"
#Include "PROTHEUS.Ch"

#DEFINE TAM_VALOR 17


// 17/08/2009 -- Filial com mais de 2 caracteres
// 09/09/2011 - Alterado tradução das colunas de Debito e Credito para Pais Mexico

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR080	³ Autor ³ Cicero J. Silva   	³ Data ³ 24.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao Lancamentos Classificados por Sublote   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR080()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR080()

Local aArea 	:= GetArea()
Local oReport

Private cPerg		:= "CTR080"
Private nomeProg	:= "CTBR080"

Private oFncTxt01D
Private oFncTxt01C
Private oFncTxt02D
Private oFncTxt02C
Private oFncTxt03D
Private oFncTxt03C
Private oFncTxt04D

Private dData		:= CtoD(" / / ")
Private cLote		:= ""
Private cSubLote	:= ""
Private cDoc		:= ""
Private lQuebra	:= .T.

CtAjustSx1( "CTR080" )

AlterSX1 ( "CTR080" )

// carrega as perguntas antes da impressão
Pergunte( "CTR080" , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros       							³
//³ mv_par01    Orcamento De           									³
//³ mv_par02    Orcamento Ate          									³
//³ mv_par03    Calendario De          									³
//³ mv_par04    Calendario Ate         									³
//³ mv_par05    Moeda De               									³
//³ mv_par06    Moeda Ate              									³
//³ mv_par07    Revisao De               								³
//³ mv_par08    Revisao Ate              								³
//³ mv_par09 	Status Listados = Aberto/Gerado Saldo/Revisado/Todos	³
//³ mv_par10 	Filtra Por = Periodo/Data/Ambas/Nenhum               	³
//³ mv_par11    Periodo De             									³
//³ mv_par12    Periodo Ate            									³
//³ mv_par13    Data Inicial           									³
//³ mv_par14    Data Final             									³
//³ mv_par15    Valores Zerados        									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()

    If valtype( oReport ) == 'O'
		oReport:PrintDialog()
	Endif
	
	oReport := nil
Else
	CTBR080R3() // Executa versão anterior do fonte
Endif
	
RestArea(aArea)

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  27/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Indica se esta sendo chamado da rotina de consulta º±±
±±º          ³         da visao gerencial                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oSection1 
Local oSection2
Local oTotais
Local cDesc1 	:= OemToAnsi(STR0001)	//"Este programa ira imprimir o Relatorio de Lancamentos"
Local cDesc2 	:= OemToansi(STR0002) //"por SubLote."
Local cDesc3	:= OemToansi(STR0003) //"    "
Local titulo 	:= OemToAnsi(STR0004) 	//"Lancamentos Classificados por SubLote"
Local lUseDocHis	:= X3USADO("CTC_DOCHIS")

Public aTamHist	:= TAMSX3("CT2_HIST")

oReport:= TReport():New(nomeProg,titulo,cPerg, {|oReport| Pergunte(cPerg,.F.), Iif(ReportPrint(oReport),.T.,oReport:CancelPrint())},cDesc1+" "+cDesc2+" "+cDesc3)
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,STR0049,{"CT2"},/*aOrdem*/)	//"Lancamentos Contabeis-Lote"
TRCell():New(oSection1,"CT2_SBLOTE"	,"CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CT2_DATA"	,"CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CT2_LOTE"	,"CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If cPaisLoc == "ARG" .And. lUseDocHis
	TRCell():New(oSection1,"CTC_DOCHIS"	,"CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| CTBR080HCL()})
EndIf

oSection2 := TRSection():New(oReport,STR0050,{"CT2"},/*aOrdem*/)	//"Lancamentos Contabeis-Detalhes"
oSection2:SetHeaderPage()
oSection2:SetNoFilter("CT2")


TRCell():New(oSection2,"CT2_DOC"	,"CT2",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| }*/)	//"DOC"
TRCell():New(oSection2,"CT2_LINHA"	,"CT2",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| }*/)	//"LI"
TRCell():New(oSection2,"CT2_DC"		,"CT2",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| }*/)    //"TP"
TRCell():New(oSection2,"CT2_DEB"	,""   ,STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| IIF (MV_PAR10 == 2,CodRed(CT2->CT2_DEBITO,"D"),CT2->CT2_DEBITO) })	//"CONTA DEBITO"
TRCell():New(oSection2,"CT2_CRED"	,""   ,STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| IIF (MV_PAR10 == 2,CodRed(CT2->CT2_CREDIT,"C"),CT2->CT2_CREDIT) })	//"CONTA CREDITO"
TRCell():New(oSection2,"CT2_HP"		,"CT2",STR0036,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| }*/)	//"HP"
TRCell():New(oSection2,"CT2_HIST"	,"CT2",STR0037,/*Picture*/,aTamHist[1]+10/*Tamanho*/,/*lPixel*/,/*{|| }*/)    //"HISTORICO"
TRCell():New(oSection2,"CT2DEB"		,""   ,STR0038,/*Picture*/,TAM_VALOR,/*lPixel*/,{|| IIF( CT2->CT2_DC $ "1/3",ValorCTB( CT2->CT2_VALOR,,,TAM_VALOR,2,.F.,"","1",,,,,,,.F.),"" ) },"RIGHT",,"RIGHT" )	//"VALOR DEB"
TRCell():New(oSection2,"CT2CRD"		,""   ,STR0039,/*Picture*/,TAM_VALOR,/*lPixel*/,{|| IIF( CT2->CT2_DC $ "2/3",ValorCTB( CT2->CT2_VALOR,,,TAM_VALOR,2,.F.,"","2",,,,,,,.F.),"" ) },"RIGHT",,"RIGHT" )	//"VALOR CRED"
          
TRCell():New(oSection2,"CT2_CCD"  ,"CT2",STR0040,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"C.CUSTO DB"
TRCell():New(oSection2,"CT2_CCC"  ,"CT2",STR0041,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"C.CUSTO CR"
TRCell():New(oSection2,"CT2_ITEMD","CT2",STR0042,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"ITEM CONT. DB"
TRCell():New(oSection2,"CT2_ITEMC","CT2",STR0043,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"ITEM CONT. CR"
TRCell():New(oSection2,"CT2_CLVLDB","CT2",STR0044,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"CL.VAL. DB"
TRCell():New(oSection2,"CT2_CLVLCR","CT2",STR0045,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"CL.VAL. CR"

oSection2:Cell("CT2_CCD"):Disable()
oSection2:Cell("CT2_CCC"):Disable()
oSection2:Cell("CT2_ITEMD"):Disable()
oSection2:Cell("CT2_ITEMC"):Disable()
oSection2:Cell("CT2_CLVLDB"):Disable()
oSection2:Cell("CT2_CLVLCR"):Disable()

oTotais := TRSection():New( oReport,STR0048,,, .F., .F. )	//"TOTAL"
TRCell():New( oTotais,"TOT"			,,""	 ,/*Picture*/,123		,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotais,"TOT_CT2DEB"	,,STR0046,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")		//"TOTAL DEBITO"
TRCell():New( oTotais,"TOT_CT2CRD"	,,STR0047,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")		//"TOTAL CREDITO"

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  27/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±³          ³ Imprime o relatorio do cadastro de plano gerencial         ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ReportPrint(oReport)					                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)

Local oSection1		:= oReport:Section(1)
Local oSection2		:= oReport:Section(2)
Local oTotais		:= oReport:Section(3)
                          
Local aCtbMoeda		:= CtbMoeda(mv_par09)

Local bCond			:= {||.T.}
Local cCondicao		:= ""
Local cWhere		:= ""

Local cMoeda		:= mv_par09
Local lCusto		:= (mv_par18==1)
Local lItem			:= (mv_par19==1)
Local lCLVL			:= (mv_par20==1)

Local lTotDoc		:= (mv_par13==1)
Local lTotLote		:= (mv_par14==1)
Local lTotSbLt		:= (mv_par15==1)
Local lTotSbLtGrl	:= (mv_par21==1)

Local cPicture
Local nTotDeb		:= 0
Local nTotGerDeb	:= 0
Local nTotDocDeb	:= 0
Local nTotLotDeb	:= 0
Local nTotSbLtDb	:= 0
Local nTotGrlSbD	:= 0
Local nTotCrd		:= 0
Local nTotGerCrd	:= 0
Local nTotDocCrd	:= 0
Local nTotLotCrd	:= 0
Local nTotSbLtCr	:= 0
Local nTotGrlSbC	:= 0
Local lAllSL		:= If(Empty(mv_par11) .or. mv_par11=="*",.T.,.F.)

If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
	Return .F.
Endif

If lCusto .Or. lItem .Or. lCLVL
	oReport:SetLandScape(.T.)
Else
	oReport:SetPortrait(.T.)
EndIf       

If lCusto// Imprimir Centro de Custo
	oSection2:Cell("CT2_CCD"):Enable()
	oSection2:Cell("CT2_CCC"):Enable()
EndIf
If lItem// Imprimir Item Contabil
	oSection2:Cell("CT2_ITEMD"):Enable()
	oSection2:Cell("CT2_ITEMC"):Enable()
EndIf
If lCLVL// Imprimir Classe de Valor
	oSection2:Cell("CT2_CLVLDB"):Enable()
	oSection2:Cell("CT2_CLVLCR"):Enable()
EndIf                                

dbSelectArea("CT2")
dbSetOrder(10) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Filtra dados somente para top connect, porque em codebase quando muda de ordem, perde o filtro. Eh necessario
// mudar de ordem para a impressao do historico complementar.
#IFDEF TOP
	CTR080Fil(lAllSL)
#ELSE
	MsSeek( xFilial()+ DTOS(mv_par01)+ mv_par03 + mv_par05 + mv_par07,.T.)
	bCond	:= {||CT2->CT2_FILIAL == xFilial("CT2") .And. CT2->CT2_DATA <= mv_par02}
#ENDIF

oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataBase,oReport:Title(),,,,,oReport) } )

Do While !Eof() .And. !oReport:Cancel() .And. Eval(bCond)
         
	If oReport:Cancel()
		Exit
	EndIf	

	#IFNDEF TOP
		If	(CT2->CT2_LOTE < mv_par03 .Or. CT2->CT2_LOTE > mv_par04) .Or.;
			(CT2->CT2_SBLOTE < mv_par05 .Or. CT2->CT2_SBLOTE > mv_par06) .Or.;
			(CT2->CT2_DOC < mv_par07 .Or. CT2->CT2_DOC > mv_par08) .Or.;
			(CT2->CT2_DC == '4') .Or.;
			(CT2->CT2_MOEDLC <> mv_par09)
			CT2->(dbSkip())
			Loop		
		EndIf			
		
		If !lAllSL
			If (CT2->CT2_TPSALD <> mv_par11)
				CT2->(dbSkip())
				Loop		
			EndIf
		EndIf
	#ENDIF
	
	oSection1:Init()
	oSection1:Printline()
	oSection1:Finish()

	dData		:= CT2->CT2_DATA
	cLote		:= CT2->CT2_LOTE
	cSubLote	:= CT2->CT2_SBLOTE
	cDoc 		:= CT2->CT2_DOC
	
	Do While !Eof() .And. !oReport:Cancel() .And. CT2->( ( DtoS(CT2_DATA) + CT2_LOTE + CT2_SBLOTE ) == ( DTOS(dData) + cLote + cSubLote ))

		oReport:IncMeter()
		
		If oReport:Cancel()
			Exit
		EndIf
		
		If ( CT2->CT2_DC <> "4" )       // Complemento de historico nao imprime valores

			oSection2:Init()
			oSection2:Printline()
			oSection2:Finish()

			
			If CT2->CT2_DC == "1" .Or. CT2->CT2_DC == "3"	
				nTotDeb 	+= CT2->CT2_VALOR
				nTotGerDeb	+= CT2->CT2_VALOR
				nTotDocDeb  += CT2->CT2_VALOR
				nTotLotDeb  += CT2->CT2_VALOR
				nTotSbLtDb  += CT2->CT2_VALOR
            	nTotGrlSbD	+= CT2->CT2_VALOR
			EndIf
			If CT2->CT2_DC == "2" .Or. CT2->CT2_DC == "3"
				nTotCrd    += CT2->CT2_VALOR
				nTotGerCrd	+= CT2->CT2_VALOR
				nTotDocCrd  += CT2->CT2_VALOR
				nTotLotCrd  += CT2->CT2_VALOR
				nTotSbLtCr  += CT2->CT2_VALOR
    			nTotGrlSbC	+= CT2->CT2_VALOR
			EndIf
		Else
			If cPaisLoc == "CHI"
				cSegOfi := CT2->CT2_SEGOFI
			EndIf		

			// Procura complemento de historico e imprime
			ImpCompl( oSection2 )
     	EndIf
		CT2->( dbskip()  )  
		
		If lTotDoc    
			If (cLote <> CT2->CT2_LOTE .Or.;
			 	 cSubLote <> CT2->CT2_SBLOTE .Or. ;
			  	  cDoc <> CT2->CT2_DOC .Or.;
			   	   Dtos(dData) <> Dtos(CT2->CT2_DATA) )
				
				oTotais:Cell("TOT"):SetTitle(STR0017 + cDoc)//TOTAL DOCUMENTO :

				If cPaisLoc == "CHI"
					oTotais:Cell("TOT"):SetTitle(STR0023 + cSegOfi)
				EndIf				

				oTotais:Cell("TOT_CT2DEB"	):SetBlock( { || ValorCTB(nTotDocDeb,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )
				oTotais:Cell("TOT_CT2CRD"	):SetBlock( { || ValorCTB(nTotDocCrd,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )

				oTotais:init()
				oTotais:Printline()
				oTotais:finish()

				fTxtTotal("CTC",dData,cLote,cSubLote,cDoc,cMoeda,oReport)
				
				nTotDocDeb 	:= 0	
				nTotDocCrd 	:= 0
				cDoc 		:= CT2->CT2_DOC
				
			EndIf    
		EndIf          
  		
  		// TOTALIZA O LOTE	
		If lTotLote			   
			If ( cLote <> CT2->CT2_LOTE 	 .Or.;
			     cSubLote <> CT2->CT2_SBLOTE .Or.;
			      Dtos(dData) <> Dtos(CT2->CT2_DATA) )
				
				oTotais:Cell("TOT"):SetTitle(STR0018 + cLote)//TOTAL LOTE

				oTotais:Cell("TOT_CT2DEB"	):SetBlock( { || ValorCTB(nTotLotDeb,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )
				oTotais:Cell("TOT_CT2CRD"	):SetBlock( { || ValorCTB(nTotLotCrd,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )

				oTotais:Init()
				oTotais:Printline()
				oTotais:Finish()

				fTxtTotal("CT6",dData,cLote,cSubLote,cDoc,cMoeda,oReport)
								
				nTotLotDeb := 0	
				nTotLotCrd := 0		
	   		EndIf		
	   EndIf
	   
		//TOTALIZA O SUBLOTE DENTRO DA DATA
		If lTotSbLt			   
			If (cLote <> CT2->CT2_LOTE .Or.;
			 	 cSubLote <> CT2->CT2_SBLOTE .Or. ;
			      Dtos(dData) <> Dtos(CT2->CT2_DATA) )

				oTotais:Cell("TOT"):SetTitle(STR0022 + cSubLote)//TOTAL SUBLOTE :

				oTotais:Cell("TOT_CT2DEB"	):SetBlock( { || ValorCTB(nTotSbLtDb,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )
				oTotais:Cell("TOT_CT2CRD"	):SetBlock( { || ValorCTB(nTotSbLtCr,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )

				oTotais:Init()
				oTotais:Printline()
				oTotais:Finish()
				
				nTotSbLtDb := 0	
				nTotSbLtCr := 0	 
				
		  		If mv_par12 == 1 .And. ! lTotSbLtGrl   // Se quebra Pagina igual a Sim e nao  exibe total geral por sublote 
					oReport:EndPage()
			 	Endif
					
			EndIf
		Endif
		   
		//TOTALIZA O SUBLOTE
		If lTotSbLtGrl
			If	cSubLote <> CT2->CT2_SBLOTE

				oTotais:Cell("TOT"):SetTitle(STR0028 + cSubLote)

				oTotais:Cell("TOT_CT2DEB"	):SetBlock( { || ValorCTB(nTotGrlSbD,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )
				oTotais:Cell("TOT_CT2CRD"	):SetBlock( { || ValorCTB(nTotGrlSbC,,,TAM_VALOR,2,.F.,cPicture,,,,,,,,.F.) } )

				oTotais:Init()
				oTotais:Printline()
				oTotais:Finish()

				nTotGrlSbD := 0
				nTotGrlSbc := 0  
				
				If mv_par12 == 1   // Se quebra Pagina igual a Sim e exibe total geral por sublote
					oReport:EndPage()
				Endif
				
			Endif
		EndIf

	EndDo
	
EndDo

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Cicero J. Silva     º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTxtTotal(cAlias,dData,cLote,cSubLote,cDoc,cMoeda,oReport)

Local aArea 	:= GetArea()

	Do Case
		Case calias == "CTC"
			CTC->(MsSeek(xFilial(cAlias)+DtoS(dData)+cLote+cSubLote+cDoc+cMoeda))
			oReport:SkipLine()
			oReport:PrintText(STR0019 + Trans(CTC->CTC_INF,Tm(CTC->CTC_INF,17)) +" "+ STR0020 + Trans(CTC->CTC_DIG, Tm(CTC->CTC_DIG,17))+" "+STR0021 + Trans(Abs(CTC->CTC_DIG-CTC->CTC_INF),Tm(CTC->CTC_DIG,17)) )
		Case calias == "CT6"
			CT6->(MsSeek( xFilial(cAlias)+DtoS(dData)+cLote+cSubLote+cMoeda) )
			oReport:SkipLine()
			oReport:PrintText(STR0019 + Trans(CT6->CT6_INF,Tm(CT6->CT6_INF,17)) +" "+	STR0020 + Trans(CT6->CT6_DIG, Tm(CT6->CT6_DIG,17))+" "+STR0021 + Trans(Abs(CT6->CT6_DIG-CT6->CT6_INF),Tm(CT6->CT6_DIG,17)) ) //"INFORMADO "//"DIGITADO " //"DIFERENCA"
	End Case
	
RestArea(aArea)
		
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCompl  ºAutor  ³Cicero J. Silva     º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao, da conta contabil, item, centro de     º±±
±±º          ³custo ou classe valor                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR390                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ImpCompl(oSection2)
Local nRecOld   := 0
Local cChave    := CT2->CT2_FILIAL + DTOS(CT2->CT2_DATA) + CT2->CT2_LOTE + CT2->CT2_SBLOTE +  CT2->CT2_DOC  + CT2->CT2_SEQLAN

If ( CT2->CT2_DC == "4"	)		//// TRATAMENTO PARA IMPRESSAO DAS CONTINUACOES DE HISTORICO
	While !CT2->(Eof()) .And.;
	CT2->CT2_FILIAL + DTOS(CT2->CT2_DATA) + CT2->CT2_LOTE + CT2->CT2_SBLOTE +  CT2->CT2_DOC  + CT2->CT2_SEQLAN == cChave .And.;
	CT2->CT2_DC 		== "4" 

		nRecOld := CT2->(Recno())
		
		oSection2:Cell("CT2_HP"):hide()
		oSection2:Cell("CT2DEB"):hide()
		oSection2:Cell("CT2CRD"):hide()
		
		If mv_par18 == 1// Imprimir Centro de Custo
			oSection2:Cell("CT2_CCD"):hide()
			oSection2:Cell("CT2_CCC"):hide()
		EndIf
		
		If mv_par19 == 1// Imprimir Item Contabil
			oSection2:Cell("CT2_ITEMD"):hide()
			oSection2:Cell("CT2_ITEMC"):hide()
		EndIf
		
		If mv_par20 == 1// Imprimir Classe de Valor
			oSection2:Cell("CT2_CLVLDB"):hide()
			oSection2:Cell("CT2_CLVLCR"):hide()
		EndIf
		
		oSection2:init()
		oSection2:Printline()
		oSection2:finish()
		
		oSection2:Cell("CT2_HP"):show()
		oSection2:Cell("CT2DEB"):show()
		oSection2:Cell("CT2CRD"):show()
		
		If mv_par18==1// Imprimir Centro de Custo
			oSection2:Cell("CT2_CCD"):show()
			oSection2:Cell("CT2_CCC"):show()
		EndIf
		If mv_par19==1// Imprimir Item Contabil
			oSection2:Cell("CT2_ITEMD"):show()
			oSection2:Cell("CT2_ITEMC"):show()
		EndIf
		If mv_par20==1// Imprimir Classe de Valor
			oSection2:Cell("CT2_CLVLDB"):show()
			oSection2:Cell("CT2_CLVLCR"):show()
		EndIf
		
		CT2->(dbSkip())
	EndDo
	                
	If nRecOld > 0 
		CT2->(dbGoto(nRecOld))
	EndIf	
	
EndIf

Return


/*
------------------------------------------------------------------ RELEASE 3 -------------------------------------------------------------------
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr080R3³ Autor ³ Pilar S Albaladejo	³ Data ³ 17.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao Lancamentos Classificados por Sublote   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr080R3()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR080R3()

Local aCtbMoeda		:= {}
Local cDesc1 		:= OemToAnsi(STR0001)	//"Este programa ira imprimir o Relatorio de Lancamentos"
Local cDesc2 		:= OemToansi(STR0002)  //"por SubLote."
Local cDesc3		:= OemToansi(STR0003)  //"    "
Local wnrel
Local cString		:= "CT2"
Local titulo 		:= OemToAnsi(STR0004) 	//"Lancamentos Classificados por SubLote"
Local lRet			:= .T.
Local lCusto		:= .F.
Local lItem		   := .F.
Local lCLVL		   := .F.
Private Tamanho		:= "M"
Private nLastKey 	:= 0
Private cPerg	 	:= "CTR080"
Private aReturn 	:= { OemToAnsi(STR0005), 1,OemToAnsi(STR0006), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private aLinha		:= {}
Private nomeProg  := "CTBR080"

li 	  := 80
m_pag := 1

if ! Pergunte("CTR080",.T.)   
	Return
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 	³
//³ mv_par01				// Data Inicial                  	 	³
//³ mv_par02				// Data Final                         	³
//³ mv_par03				// Lote  Inicial                        ³
//³ mv_par04				// Lote  Final  						³
//³ mv_par05				// Sublote Inicial                  	³
//³ mv_par06				// Sub-Lote Final  						³
//³ mv_par07				// Documento Inicial                    ³
//³ mv_par08				// Documento Final			    		³
//³ mv_par09				// Moeda?						     	³
//³ mv_par10				// Codigos? Normal / Reduzido 			³
//³ mv_par11				// Imprime Lcto? Real/Ger/Orc/Pre/Todos ³
//³ mv_par12				// Quebra Pagina? Sim / Nao		    	³   
//³ mv_par13				// Totaliza por Documento? Sim / Nao  	³    
//³ mv_par14				// Totaliza por Lote? Sim / Nao      	³ 
//³ mv_par15				// Totaliza por Sublote? Sim / Nao  	³
//³ mv_par16				// Do Corrrelativo               	 	³
//³ mv_par17				// Ate Correlativo                    	³
//³ mv_par18				// Imprime Centro de Custo? Sim / Nao	³
//³ mv_par19				// Imprime Item Contabil? Sim / Nao     ³
//³ mv_par20				// Imprime Classe de Valor? Sim / Nao  	³
//³ mv_par21				// Total Geral por Sublote? Sim / Nao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lCusto := (mv_par18 == 1)
lItem  := (mv_par19 == 1)
lCLVL  := (mv_par20 == 1)  

if (lCusto) .or. (lItem) .or. (lCLVL)
	Tamanho := "G"
endif       

wnrel := "CTBR080"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par09)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

RptStatus({|lEnd| CTR080Imp(@lEnd,wnRel,cString,Titulo,lCusto,lItem,lCLVL)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR080IMP ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 17.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Lancamentos Classificados por Sublote ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr080Imp(lEnd,WnRel,cString,Titulo,lCusto,lItem,lCLVL)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd       - A‡ao do Codeblock                             ³±±
±±³          ³ wnRel      - Nome do Relatorio                             ³±±
±±³          ³ cString    - Mensagem                                      ³±±
±±³          ³ Titulo     - Titulo do Relatorio                           ³±±
±±³          ³ lCusto     - Imprime Centro de Custo?                      ³±±
±±³          ³ lItem      - Imprime Item Contabil?                        ³±±
±±³          ³ lCLVL      - Imprime Classe de Valor?                      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR080Imp(lEnd,WnRel,cString,Titulo,lCusto,lItem,lCLVL)

LOCAL CbTxt		:= Space(10)
Local CbCont	:= 0
LOCAL limite	:= 132
Local cabec1  	:= ""                                       
Local cabec2  	:= " "
Local cLote		:= CriaVar("CT2_LOTE")
Local cSubLote	:= CriaVar("CT2_SBLOTE")
Local cDoc    	:= CriaVar("CT2_DOC")            
Local cMoeda	:= mv_par09
Local dData		:= CriaVar("CT2_DATA")
Local lFirst	:= .T.
Local nValor   
Local cPicture		:= ""
Local cSegOfi 		:= ""
Local cSeqLan		:= ""
Local cEmpOri		:= ""
Local cFilOri		:= ""
Local cDocHis		:= If ("ARG" $ cPaisLoc,CriaVar("CTC_DOCHIS"),"")

Local nTotDeb		:= 0
Local nTotCrd		:= 0
Local nTotGerDeb	:= 0
Local nTotGerCrd	:= 0
Local nTotDocDeb	:= 0
Local nTotDocCrd	:= 0
Local nTotLotDeb	:= 0
Local nTotLotCrd	:= 0
Local nTotSbLtDb	:= 0
Local nTotSbLtCr	:= 0
Local nRegCT2		:= 0 
Local nOrdCT2		:= 0
Local nTotGrlSbD	:= 0  //  Total Geral do SubLote a Debito
Local nTotGrlSbC	:= 0  //  Total Geral do SubLote a Credito

Local lTotDoc		:= Iif(mv_par13 == 1,.T.,.F.)
Local lTotLote		:= Iif(mv_par14 == 1,.T.,.F.)
Local lTotSbLt		:= Iif(mv_par15 == 1,.T.,.F.)
Local lTotSbLtGrl := Iif(mv_par21 == 1,.T.,.F.)
Local lTraco		:= .F.
Local lSkip
Local lFim
Local lInterPriVez          
Local lForaInter
Local lImpTotSL
Local lAllSL		:= If(Empty(mv_par11) .or. mv_par11=="*",.T.,.F.)

Local bCond			:= {||.T.}

/*
DOC    LI TP CONTA DEBITO         CONTA CREDITO         HP  HISTORICO                                VALOR             "
999999 999 9 99999999999999999999 999999999999999999999 999 9999999999999999999999999999999999999999 99999999999999999
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        17           */

li := 80  

if (lCusto) .or. (lItem) .or. (lCLVL)
	Limite := 220
	Cabec1 := OemToAnsi(STR0024)	
else                 
	Limite := 132
	Cabec1 := OemToAnsi(STR0007)	// LI TP CONTA DEBITO         CONTA CREDITO         HP  HISTORICO                                VALOR            "
endif

dbSelectArea("CT2")
dbSetOrder(1)

#IFDEF TOP
	// Filtra dados somente para top connect, porque em codebase quando muda de ordem, perde o filtro. Eh necessario
	// mudar de ordem para a impressao do historico complementar.
	CTR080Fil(lAllSL)
#ELSE
	MsSeek(xFilial()+DTOS(mv_par01)+mv_par03+mv_par05+mv_par07,.T.)
	bCond	:= {||CT2->CT2_FILIAL == xFilial("CT2") .And. CT2->CT2_DATA <= mv_par02}
#ENDIF

SetRegua(RecCount())

cSubLote:= CT2->CT2_SBLOTE

While !Eof() .And. Eval(bCond)
	If lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0009)   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF                        
	IncRegua()
	
	#IFNDEF TOP
		If CT2->CT2_LOTE < mv_par03 .Or. CT2->CT2_LOTE > mv_par04 
			dbSkip()
			Loop
		EndIf
	
		If CT2->CT2_SBLOTE < mv_par05 .Or. CT2->CT2_SBLOTE > mv_par06 
			dbSkip()
			Loop
		EndIf
		
		If CT2->CT2_DOC < mv_par07 .Or. CT2->CT2_DOC > mv_par08 
			dbSkip()
			Loop
		EndIf
		
		If CT2->CT2_DC == '4' 
			dbSkip()
			Loop
		EndIf
		
		If CT2->CT2_MOEDLC <> mv_par09
			dbSkip()
			Loop
		EndIf		
		
		If !lAllSL
			If CT2->CT2_TPSALD <> mv_par11
				dbSkip()
				Loop		
			EndIf	
		EndIf
	
	#ENDIF
	
	IF  li > 58
		CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)				
		Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.t.,CTBR080HCL())
	ElseIf mv_par12 == 1					// Quebra pagina
		If CT2->CT2_SBLOTE != cSubLote 
			CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)				
			Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.t.,CTBR080HCL())
		Else
			Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.f.,CTBR080HCL())
		EndIf		
	Else           
		If CT2->CT2_SBLOTE != cSubLote
			Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.t.,CTBR080HCL())
		Else
			Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.f.,CTBR080HCL())
		EndIf			
	EndIf

	dData 	:= CT2->CT2_DATA
	cLote	:= CT2->CT2_LOTE
	cSubLote:= CT2->CT2_SBLOTE  
	cDoc 	:= CT2->CT2_DOC
	lFirst	:= .T.
		
	lFim         := .F.
	lInterPriVez := .T.             
	lForaInter   := .F.
	lImpTotSL    := .F.

	While !Eof() .And. DTOS(CT2->CT2_DATA) == DTOS(dData) .And.;
		CT2->CT2_LOTE == cLote .And. CT2->CT2_SBLOTE == cSubLote
		
		If li > 58 .Or. !lFirst
         CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)				
         Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.T.,CTBR080HCL())
		EndIf	 
		
		lSkip := .F.
		
		If ! lFim
			If CT2->CT2_DC == "4"		
				lSkip := .T.
			EndIf
	
			#IFNDEF TOP		
				// Se está fora dos intervalos de LOTE, SUBLOTE e DOCUMENTO solicitados
				If ( CT2->CT2_LOTE   < mv_par03 .Or. CT2->CT2_LOTE   > mv_par04 ) .Or.;
				   ( CT2->CT2_SBLOTE < mv_par05 .Or. CT2->CT2_SBLOTE > mv_par06 ) .Or.;
				   ( CT2->CT2_DOC    < mv_par07 .Or. CT2->CT2_DOC    > mv_par08 )
					
					// Se já passou por esta situacao, ja totalizou; então pode retornar
					if ! lInterPriVez
						dbSkip()
						Loop
					Else
						lForaInter := .T.
						lInterPriVez := .F.
					EndIf
				EndIf

				If CT2->CT2_MOEDLC <> mv_par09
					lSkip := .T.
				EndIf		
		
	  			If !lAllSL
		  			If CT2->CT2_TPSALD <> mv_par11
						lSkip := .T.
					EndIf	
				EndIf
			#ENDIF		
		EndIf
				

		lTraco := .F.
	   
		//TOTALIZA O DOCUMENTO		
	  	If lTotDoc    
			If (lFim) .Or. (lForaInter) .Or.;
			   ( cLote != CT2->CT2_LOTE .Or. cSubLote != CT2->CT2_SBLOTE .Or. ;
			     cDoc  != CT2->CT2_DOC .Or. Dtos(dData) != Dtos(CT2->CT2_DATA) )
				
			  	If !lTraco
 				  	li++                                                  
					@ li,00 PSAY Replicate("-",Limite)
					li++
					lTraco := .T.			
 				EndIf	
				
				@ li,00 PSAY STR0017 + cDoc		//TOTAL DOCUMENTO :
				If cPaisLoc == "CHI"
					@ Li,30 PSAY STR0023 + cSegOfi
				EndIf				

				
				CTC->(MsSeek(xFilial()+dtos(dData)+cLote+cSubLote+cDoc+cMoeda))
				
				ValorCTB(nTotDocDeb,li,100,16,2,;
						         .F.,cPicture)
		 		ValorCTB(nTotDocCrd,li,117,15,2,;
							         .F.,cPicture)
				li++			         
			  				
				@ li, 00 	PSAY STR0019 + Trans(CTC->CTC_INF,Tm(CTC->CTC_INF,17)) //"INFORMADO "
				@ li, 50    PSAY STR0020 + Trans(CTC->CTC_DIG, Tm(CTC->CTC_DIG,17)) //"DIGITADO "
				@ li, 104   PSAY STR0021 + Trans(Abs(CTC->CTC_DIG-CTC->CTC_INF),Tm(CTC->CTC_DIG,17)) //"DIFERENCA"								 
												 
				
				li++  			
				@ li,00 PSAY Replicate("-",Limite)
				li++
				lTraco := .T.
				
				nTotDocDeb 	:= 0	
				nTotDocCrd 	:= 0
				
			EndIf    
		EndIf          
		
  		// TOTALIZA O LOTE	
		If lTotLote			   
			If (lFim) .Or. (lForaInter) .Or.;
			   ( cLote != CT2->CT2_LOTE 	 .Or.;
			     cSubLote != CT2->CT2_SBLOTE .Or.;
			     Dtos(dData) != Dtos(CT2->CT2_DATA) )
     						
				If !lTraco
 					li++                                                  
					@ li,00 PSAY Replicate("-",Limite)
					li++
 				EndIf	
				
				@ li,00 PSAY STR0018 + cLote //TOTAL LOTE
				CT6->(MsSeek(xFilial()+dtos(dData)+cLote+cSubLote+cMoeda))
			
	 			ValorCTB(nTotLotDeb,li,102,15,2,;
				         .F.,cPicture)
				ValorCTB(nTotLotCrd,li,118,15,2,;
				         .F.,cPicture)			
				li++
				
								
				@ li, 00 	PSAY STR0019 + Trans(CT6->CT6_INF,Tm(CT6->CT6_INF,17)) //"INFORMADO "
				@ li, 50    PSAY STR0020 + Trans(CT6->CT6_DIG, Tm(CT6->CT6_DIG,17)) //"DIGITADO "
				@ li, 104   PSAY STR0021 + Trans(Abs(CT6->CT6_DIG-CT6->CT6_INF),Tm(CT6->CT6_DIG,17)) //"DIFERENCA"
													
				li++ 
				@li,00 PSAY	Replicate("-",limite)
	      		li++
				  			
				nTotLotDeb := 0	
				nTotLotCrd := 0		
	   	EndIf		
	   EndIf
	   
		//TOTALIZA O SUBLOTE DENTRO DA DATA
		If lTotSbLt			   
			If (lFim) .Or. (lForaInter) .Or.;
			   ( cSubLote != CT2->CT2_SBLOTE )

 				If !lTraco
 				  	li++                                                  
					@ li,00 PSAY Replicate("-",Limite)
					li++
					lTraco := .T.			
 				EndIf	
 				
			   
    			@ li,00 PSAY STR0022 + cSubLote //TOTAL SUBLOTE :
				ValorCTB(nTotSbLtDb,li,101,15,2,;
		   			      .F.,cPicture)
				ValorCTB(nTotSbLtCr,li,117,15,2,;
		   			      .F.,cPicture)			
				
				li++   			
				@ li,00 PSAY Replicate("-",Limite)			
				li++
				
				nTotSbLtDb := 0	
				nTotSbLtCr := 0	
			EndIf
		Endif
		   
		//TOTALIZA O SUBLOTE
		If lTotSbLtGrl .And. lImpTotSL

			If !lTraco
			  	li++                                                  
				@ li,00 PSAY Replicate("-",Limite)
				li++
				lTraco := .T.			
			EndIf	

  			@ li,00 PSAY STR0028 + cSubLote //TOTAL GERAL DO SUBLOTE :
			ValorCTB(nTotGrlSbD,li,101,15,2,;
	   			      .F.,cPicture)
			ValorCTB(nTotGrlSbC,li,117,15,2,;
	   			      .F.,cPicture)			

			li++   			
			@ li,00 PSAY Replicate("-",Limite)			
			li++

			nTotGrlSbD := 0
			nTotGrlSbc := 0
			lImpTotSL  := .F.	
		Endif
		   
      cLote    := CT2->CT2_LOTE
      cDoc     := CT2->CT2_DOC
      dData    := CT2->CT2_DATA
      cSubLote := CT2->CT2_SBLOTE
		
		If lSkip .Or. lFim .Or. lForaInter
			dbSkip()          
         lImpTotSL := (Eof()) .Or. (CT2->CT2_SBLOTE <> cSubLote)
 			if lSkip
				If Eof() .Or. DTOS(CT2->CT2_DATA) <> DTOS(dData) .Or.;
				   CT2->CT2_LOTE <> cLote .Or. CT2->CT2_SBLOTE <> cSubLote
		                                                          
					dbSkip(-1)
	   			lFim := .T.
				EndIf
			EndIf
			Loop
		EndIf
				
		li++
		@ li, 000 PSAY CT2->CT2_DOC
		@ li, 007 PSAY CT2->CT2_LINHA
		@ li, 014 PSAY CT2->CT2_DC

		If CT2->CT2_DC != "4"				// Complemento de historico nao imprime contas
			If mv_par10 == 2				// Imprime Cod Reduzido
				dbSelectArea("CT1")
				dbSeek(xFilial()+CT2->CT2_DEBITO)
				@ li, 016 PSAY CT1->CT1_RES
				dbSeek(xFilial()+CT2->CT2_CREDIT)				
				@ li, 037 PSAY CT1->CT1_RES
				dbSelectArea("CT2")				
			Else							// Imprime Cod Normal
				@ li, 016 PSAY CT2->CT2_DEBITO
				@ li, 037 PSAY CT2->CT2_CREDIT
			Endif			
		EndIf
		
		@ li, 058 PSAY CT2->CT2_HP
		@ li, 062 PSAY CT2->CT2_HIST
			
		If CT2->CT2_DC != "4"       // Complemento de historico nao imprime valores
		   nValor := CT2->CT2_VALOR
		    If CT2->CT2_DC == "1" .Or. CT2->CT2_DC == "3"
				ValorCTB(nValor,li,102,15,2,.F.,cPicture,"1")
			EndIf
			If CT2->CT2_DC == "2" .Or. CT2->CT2_DC == "3"
				ValorCTB(nValor,li,118,15,2,.F.,cPicture,"2")
			EndIf 
			
			If CT2->CT2_DC == "1" .Or. CT2->CT2_DC == "3"	
					nTotDeb 	   += CT2->CT2_VALOR
					nTotGerDeb	+= CT2->CT2_VALOR
					nTotDocDeb  += CT2->CT2_VALOR
					nTotLotDeb  += CT2->CT2_VALOR
					nTotSbLtDb  += CT2->CT2_VALOR
               nTotGrlSbD	+= CT2->CT2_VALOR
			EndIf
			If CT2->CT2_DC == "2" .Or. CT2->CT2_DC == "3"
				nTotCrd    += CT2->CT2_VALOR
				nTotGerCrd	+= CT2->CT2_VALOR
				nTotDocCrd  += CT2->CT2_VALOR
				nTotLotCrd  += CT2->CT2_VALOR
				nTotSbLtCr  += CT2->CT2_VALOR
    			nTotGrlSbC	+= CT2->CT2_VALOR
			EndIf
     	EndIf
		
		// Imprimir Centro de Custo
		if lCusto
			@ li, 139 PSAY CT2->CT2_CCD
			@ li, 152 PSAY CT2->CT2_CCC
		endif		

		// Imprimir Item Contabil
		if lItem
			@ li, 167 PSAY CT2->CT2_ITEMD
			@ li, 182 PSAY CT2->CT2_ITEMC
		endif
		
		// Imprimir Classe de Valor
		if lCLVL
			@ li, 199 PSAY CT2->CT2_CLVLDB
			@ li, 214 PSAY CT2->CT2_CLVLCR
		endif                        
		
	    If cPaisLoc == "CHI"
			cSegOfi := CT2->CT2_SEGOFI
		EndIf		
	      		
		cSeqLan	:= CT2->CT2_SEQLAN
		cEmpOri	:= CT2->CT2_EMPORI
		cFilOri	:= CT2->CT2_FILORI
		nRegCT2	:= CT2->(Recno())
		nOrdCT2	:= CT2->(IndexOrd())
	
		// Procura pelo complemento de historico
		dbSelectArea("CT2")
		dbSetOrder(10)
		If MsSeek(xFilial("CT2")+DTOS(dData)+cLote+cSubLote+cDoc+cSeqLan+cEmpOri+cFilori+'01')
			#IFDEF TOP
				If cMoeda == '01' 
					dbSkip()         
				EndIf
			#ELSE
				dbSkip()		
			#ENDIF
			If CT2->CT2_DC == "4"			//// TRATAMENTO PARA IMPRESSAO DAS CONTINUACOES DE HISTORICO
				While !CT2->(Eof()) .And. CT2->CT2_FILIAL == xFilial("CT2") 	.And.;
						CT2->CT2_LOTE == cLote 	   		.And.;
						CT2->CT2_SBLOTE == cSubLote 	.And.;
						CT2->CT2_DOC == cDoc			.And.;
						CT2->CT2_SEQLAN == cSeqLan	 	.And.;
						CT2->CT2_DC == "4" 				.And.;
						DTOS(CT2->CT2_DATA) == DTOS(dData)        					                					
					li++
					If li > 58 .Or. !lFirst
				         CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)				
			    	     Ctr080Cabec(Titulo,Cabec1,Cabec2,CT2->CT2_SBLOTE,CT2->CT2_DATA,CT2->CT2_LOTE,CT2->CT2_DOC,.T.,CTBR080HCL())
					EndIf	 				
					@ li, 000 PSAY CT2->CT2_DOC
					@ li, 007 PSAY CT2->CT2_LINHA
					@ li, 014 PSAY CT2->CT2_DC
					@ li, 062 PSAY CT2->CT2_HIST					

					CT2->(dbSkip())
				EndDo	
			EndIf	
		EndIf	
		
		dbSelectArea("CT2")  
		dbSetOrder(nOrdCT2)    
	   	
		dbGoto(nRegCT2)
		dbSkip()   

		lFim := ( Eof() ) .Or.;
		        ( DTOS(CT2->CT2_DATA) <> DTOS(dData) ) .Or.;
		        ( CT2->CT2_LOTE <> cLote .Or. CT2->CT2_SBLOTE <> cSubLote )	             
      
      lImpTotSL := ( Eof() ) .Or. ( CT2->CT2_SBLOTE <> cSubLote )
      
		If lFim
			dbSkip(-1)
		EndIf
   		
	EndDo	     
	

EndDo


If li != 80
	roda(cbcont,cbtxt,"M")
EndIf	

Set Filter To

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR080Fil ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 17.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr080Fil()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctr080Fil(lAllSL)

Local cIndex
Local cChave
Local cFiltro

DEFAULT lAllSL := .F.

cIndex	:= CriaTrab(nil,.f.)

cChave	:= "CT2_FILIAL + CT2_SBLOTE + DTOS(CT2_DATA) + CT2_LOTE + CT2_DOC + CT2_MOEDLC + CT2->CT2_SEQLAN"

cFiltro :=  'CT2_FILIAL = "'  + xFilial("CT2") + '".And. '
cFiltro += 	'DTOS(CT2_DATA) >= "' + DTOS(mv_par01)+'" .And. '
cFiltro +=  'DTOS(CT2_DATA) <= "' + DTOS(mv_par02)+'" .And. '
cFiltro += 	'CT2_LOTE >= "'	+ mv_par03+'" .And. '
cFiltro += 	'CT2_LOTE <= "'	+ mv_par04+'" .And. '
cFiltro += 	'CT2_SBLOTE >= "' + mv_par05+'" .And. '
cFiltro += 	'CT2_SBLOTE <= "' + mv_par06+'" .And. '
cFiltro +=  'CT2_DOC >= "' + mv_par07+'" .And. '
cFiltro += 	'CT2_DOC <= "' + mv_par08+'" .And. '

If mv_par09 == '01'
	cFiltro +=  'CT2_MOEDLC = "01" ' 
Else
	cFiltro +=  '((CT2_DC <> "4" .And. CT2_MOEDLC = "' + mv_par09 +'") .Or. ' 
	cFiltro +=  '(CT2_DC = "4" .And. CT2_MOEDLC = "01"))'
EndIf

If !lAllSL					// mv_par11 = * -> Todos os tipos de lancamento
	cFiltro += ' .And. CT2_TPSALD = '		+'"'+mv_par11+'"'  
Else
	cFiltro += ' '								
EndIf

If cPaisLoc == "CHI"
	cFiltro += 	'.And. CT2_SEGOFI >= "'+ mv_par16+'"'
	cFiltro += 	'.And. CT2_SEGOFI <= "'+ mv_par17+'"'
EndIf
				
IndRegua( "CT2", cIndex, cChave,, cFiltro, OemToAnsi(STR0016))		// "Seleccionando Registros..."

nIndex := RetIndex("CT2")

dbSelectArea("CT2")

#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR080Cabe³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 17.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Header do sublote                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR080Cabec(Titulo,cabec1,cabec2,cSublote,dData,cLote,cDoc, ³±±
±±³          ³lChange,cDocHis)								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Titulo                                             ³±±
±±³          ³ ExpC2 = Cabec1                                             ³±±
±±³          ³ ExpC3 = Cabec2                                             ³±±
±±³          ³ ExpC4 = SubLote                                            ³±±
±±³          ³ ExpD1 = Data                                               ³±±
±±³          ³ ExpC5 = Lote                                               ³±±
±±³          ³ ExpC6 = Documento                                          ³±±
±±³          ³ ExpL1 = Se mudou o SubLote                                 ³±±
±±³          ³ ExpC7 = Historico da Capa de Lote                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTR080Cabec(Titulo,Cabec1,Cabec2,cSubLote,dData,cLote,cDoc,lChange,cDocHis)
Local aSaveArea := GetArea()
Local lUseDocHis := X3USADO("CTC_DOCHIS")

If lChange
	@ li,000 PSAY OemToAnsi(STR0015) + cSubLote			// "SUBLOTE:"
	li++ 
	@ li,000 PSAY "-------------"
	li++
EndIf
li++
@ li,000 PSAY OemToAnsi(STR0012) + DTOC(dData)		// "DATA: "
@ li,019 PSAY OemToAnsi(STR0013) + cLote			// "LOTE: "
If lUseDocHis 
	li++
	@ li,000 PSAY OemToAnsi(STR0051) + ": " + cDocHis // "Historico do Documento Contábil"
EndIf
li+=2

RestArea(aSaveArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CODRED    ³ Autor ³ MICROSIGA             ³ Data ³ 17.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Header do sublote                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CodRed(cConta,cTipo)										  ³±±
±±³          ³          											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = CONTA                                              ³±±
±±³          ³ ExpC2 = TIPOCabec1                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Function CodRed(cConta,cTipo)

Default cConta := ""
Default cTipo  := ""

dbSelectArea("CT1")
IF cTipo == "D"
	dbSeek(xFilial()+CT2->CT2_DEBITO)
	cConta := CT1->CT1_RES
Else 	
	dbSeek(xFilial()+CT2->CT2_CREDIT)
	cConta := CT1->CT1_RES	
Endif	

dbCloseArea()

Return (cConta)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AlterSX1 ºAutor  ³Leandro F. Dourado    º Data ³  07/02/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera perguntas que estão mal traduzidas                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR080                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AlterSX1(cPerg)
Local aArea        := GetArea()

DbSelectArea("SX1")
DbSetOrder(1)

If SX1->(dbSeek(Pad(cPerg,Len(SX1->X1_GRUPO))+Pad("14",Len(SX1->X1_ORDEM)))) .And. "Sucursal" $ (SX1->X1_PERSPA)
                RecLock("SX1",.F.)  
                               SX1->(dbDelete())
                MsUnLock()
EndIf

If SX1->(dbSeek(Pad(cPerg,Len(SX1->X1_GRUPO))+Pad("15",Len(SX1->X1_ORDEM)))) .And. ("Sucursal" $ (SX1->X1_PERSPA)  .OR. Alltrim(SX1->X1_VAR01)=="Yes") .OR. (Alltrim(SX1->X1_DEF01)=="" .OR. Alltrim(SX1->X1_DEFSPA1)=="" .OR. Alltrim(SX1->X1_DEFENG1)=="Nao" .OR. Alltrim(SX1->X1_CNT01)=="0" .OR. Alltrim(SX1->X1_DEF02)=="No" .OR. Alltrim(SX1->X1_DEFSPA2)=="" .OR. Alltrim(SX1->X1_DEFENG2)=="" .OR. Alltrim(SX1->X1_F3)=="" .OR. Alltrim(SX1->X1_GRPSXG)=="Sim") 
                RecLock("SX1",.F.)  
                               SX1->(dbDelete())
                MsUnLock()
EndIf


PutSx1(cPerg, "14","Totaliza Lote?              ","¿Totaliza Lote?              ","Totalize Lot?               ","mv_che","N",1,0,1,"C","","","","S","MV_PAR14","Sim","Si","Yes","","Nao","No","No","","","","","","","","","","","","","")
PutSx1(cPerg, "15","Totaliza Sublote?           ","¿Totaliza Sublote?           ","Totalize Sublot?            ","mv_chf","N",1,0,1,"C","","","","S","MV_PAR15","Sim","Si","Yes","","Nao","No","No","","","","","","","","","","","","","")


RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR080HCL ºAutor  ³Leandro F. Dourado    º Data ³  07/02/12º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posiciona na tabela CTC para trazer o Histórico            º±±
±±º          ³ da Capa de Lote Correto                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR080                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CTBR080HCL()
Local aSaveArea := GetArea()
Local lUseDocHis := X3USADO("CTC_DOCHIS")
Local aSaveCTC	  := CTC->(GetArea())
Local cRet		  := ""

If "ARG" $ cPaisLoc .AND. lUseDocHis
	DbSelectArea("CTC")
	CTC->(DbSetOrder(1)) //CTC_FILIAL+DTOS(CTC_DATA)+CTC_LOTE+CTC_SBLOTE+CTC_DOC+CTC_MOEDA
	
	CTC->(DbSeek(xFilial("CT2")+CT2->(DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_MOEDLC)))
	cRet := CTC->CTC_DOCHIS
EndIf

RestArea(aSaveCTC)
RestArea(aSaveArea)

Return cRet
